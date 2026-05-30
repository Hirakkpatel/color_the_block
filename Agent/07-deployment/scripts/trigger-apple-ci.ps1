# Agent 07 — trigger Apple build via GitHub Actions
# Use on Windows/Linux when macOS + Xcode is unavailable.
#
# Usage:
#   .\trigger-apple-ci.ps1
#   .\trigger-apple-ci.ps1 -Target all -Wait
#   .\trigger-apple-ci.ps1 -Target ipa -Wait -WaitMinutes 45

param(
    [ValidateSet("ipa", "ios-no-codesign", "macos-dmg", "macos", "all")]
    [string]$Target = "all",
    [switch]$Wait,
    [int]$WaitMinutes = 45
)

$ErrorActionPreference = "Stop"

function Get-RepoRoot {
    $dir = $PSScriptRoot
    while ($dir) {
        if (Test-Path (Join-Path $dir "pubspec.yaml")) { return $dir }
        $parent = Split-Path $dir -Parent
        if (-not $parent -or $parent -eq $dir) { break }
        $dir = $parent
    }
    throw "Could not find repo root (pubspec.yaml)"
}

$repoRoot = Get-RepoRoot
Push-Location $repoRoot
try {
    if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
        Write-Error @"
GitHub CLI (gh) is required to build Apple artifacts from Windows.
Install: https://cli.github.com/
Then: gh auth login
Alternative: run agent 07 on a Mac with build-apple.ps1
"@
    }

    $authStatus = gh auth status 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-Error "gh not authenticated. Run: gh auth login"
    }

    Write-Host "=== Trigger Apple Release CI (target: $Target) ===" -ForegroundColor Cyan

    $runOutput = gh workflow run apple-release.yml -f "target=$Target" 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Failed to trigger workflow: $runOutput"
    }

    Start-Sleep -Seconds 5
    $run = gh run list --workflow=apple-release.yml --limit 1 --json databaseId,url,status,conclusion,displayTitle | ConvertFrom-Json
    if (-not $run) {
        Write-Host "Workflow triggered. Check: gh run list --workflow=apple-release.yml" -ForegroundColor Yellow
        exit 0
    }

    $runUrl = $run[0].url
    Write-Host "Workflow run: $runUrl" -ForegroundColor Green

    if (-not $Wait) {
        Write-Host ""
        Write-Host "Download artifacts when complete:" -ForegroundColor Cyan
        Write-Host "  gh run download $($run[0].databaseId) --dir build/ci-apple"
        exit 0
    }

    Write-Host "Waiting for workflow (up to $WaitMinutes min)..." -ForegroundColor Cyan
    $deadline = (Get-Date).AddMinutes($WaitMinutes)
    $final = $null

    while ((Get-Date) -lt $deadline) {
        Start-Sleep -Seconds 20
        $current = gh run list --workflow=apple-release.yml --limit 1 --json databaseId,url,status,conclusion | ConvertFrom-Json
        $row = $current[0]
        Write-Host "  status=$($row.status) conclusion=$($row.conclusion)" -ForegroundColor DarkGray

        if ($row.status -eq "completed") {
            $final = $row
            break
        }
    }

    if (-not $final) {
        Write-Host "Timed out waiting for CI. Check: $runUrl" -ForegroundColor Yellow
        exit 3
    }

    if ($final.conclusion -ne "success") {
        Write-Error "Apple CI failed (conclusion: $($final.conclusion)). Logs: $runUrl"
    }

    $outDir = Join-Path $repoRoot "build\ci-apple"
    New-Item -ItemType Directory -Force -Path $outDir | Out-Null
    gh run download $final.databaseId --dir $outDir
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Build succeeded but artifact download failed. Download manually:" -ForegroundColor Yellow
        Write-Host "  gh run download $($final.databaseId) --dir build/ci-apple"
        exit 4
    }

    Write-Host ""
    Write-Host "Apple CI artifacts downloaded to: $outDir" -ForegroundColor Green
    Get-ChildItem -Path $outDir -Recurse -File | ForEach-Object { Write-Host "  $($_.FullName)" }
    exit 0
}
finally {
    Pop-Location
}
