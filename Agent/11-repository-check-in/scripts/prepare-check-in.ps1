# Agent 11 — pre-check-in inspection (does NOT commit or push)
# Usage: Agent/11-repository-check-in/scripts/prepare-check-in.ps1

param(
    [string]$RepoRoot = $null
)

$ErrorActionPreference = "Continue"

function Get-RepoRoot {
    if ($RepoRoot) { return $RepoRoot }
    $dir = $PSScriptRoot
    while ($dir) {
        if (Test-Path (Join-Path $dir "pubspec.yaml")) { return $dir }
        $parent = Split-Path $dir -Parent
        if (-not $parent -or $parent -eq $dir) { break }
        $dir = $parent
    }
    throw "Could not find repo root (pubspec.yaml)"
}

$denyPatterns = @(
    "build/",
    ".dart_tool/",
    "local.properties",
    ".jks",
    ".keystore",
    ".env",
    "app-debug.apk",
    "app-release.apk"
)

function Write-Section($title) {
    Write-Output ""
    Write-Output "========== $title =========="
}

$RepoRoot = Get-RepoRoot
Push-Location -LiteralPath $RepoRoot
try {
    if (-not (Test-Path -LiteralPath ".git")) {
        Write-Output "NOT_A_GIT_REPO=1"
        exit 0
    }

    Write-Section "REPO_ROOT"
    Write-Output (Get-Location).Path

    Write-Section "BRANCH"
    git rev-parse --abbrev-ref HEAD 2>&1
    git status -sb 2>&1

    Write-Section "UPSTREAM"
    git rev-parse --abbrev-ref '@{u}' 2>&1
    if ($LASTEXITCODE -ne 0) { Write-Output "UPSTREAM=none" }

    Write-Section "DIFF_STAT"
    git diff --stat 2>&1
    git diff --cached --stat 2>&1

    Write-Section "UNTRACKED"
    $untracked = git ls-files --others --exclude-standard 2>&1
    $untracked | ForEach-Object { Write-Output $_ }

    Write-Section "DENYLIST_WARNINGS"
    foreach ($line in $untracked) {
        if ([string]::IsNullOrWhiteSpace($line)) { continue }
        foreach ($pat in $denyPatterns) {
            if ($line -match [regex]::Escape($pat) -or $line -like "*$pat*") {
                Write-Output "WARN_DO_NOT_STAGE: $line"
            }
        }
    }

    $modified = git diff --name-only 2>&1
    foreach ($line in $modified) {
        if ($line -match '<<<<<<<|=======|>>>>>>>') {
            Write-Output "WARN_CONFLICT_MARKER_IN: $line"
        }
    }

    Write-Section "RECENT_COMMITS"
    git log -5 --oneline --decorate 2>&1
}
finally {
    Pop-Location
}
