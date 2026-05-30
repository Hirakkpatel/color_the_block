# Agent 07 — Flutter Android release build
# Usage: .\build-release.ps1 [-Variant Apk|AppBundle|DebugApk] [-SkipTests]

param(
    [ValidateSet("Apk", "AppBundle", "DebugApk")]
    [string]$Variant = "AppBundle",
    [switch]$SkipTests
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
    if (-not $SkipTests) {
        Write-Host "=== flutter test (agent 06 gate) ===" -ForegroundColor Cyan
        flutter test
        if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
    }

    switch ($Variant) {
        "DebugApk" {
            Write-Host "=== flutter build apk --debug ===" -ForegroundColor Cyan
            flutter build apk --debug
            $out = Join-Path $repoRoot "build\app\outputs\flutter-apk\app-debug.apk"
        }
        "Apk" {
            Write-Host "=== flutter build apk --release ===" -ForegroundColor Cyan
            flutter build apk --release
            $out = Join-Path $repoRoot "build\app\outputs\flutter-apk\app-release.apk"
        }
        "AppBundle" {
            Write-Host "=== flutter build appbundle --release ===" -ForegroundColor Cyan
            flutter build appbundle --release
            $out = Join-Path $repoRoot "build\app\outputs\bundle\release\app-release.aab"
        }
    }

    if ($LASTEXITCODE -eq 0 -and (Test-Path $out)) {
        Write-Host "Artifact: $out" -ForegroundColor Green
    }
    exit $LASTEXITCODE
}
finally {
    Pop-Location
}
