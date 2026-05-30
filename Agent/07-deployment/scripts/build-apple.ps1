# Agent 07 - Apple build script
# iOS IPA + macOS .app / .dmg
# Requires macOS + Xcode for actual builds. On Windows, validates project and prints Mac/CI instructions.
#
# Usage (macOS):
#   .\build-apple.ps1 -Target Ipa
#   .\build-apple.ps1 -Target Macos
#   .\build-apple.ps1 -Target MacosDmg
#   .\build-apple.ps1 -Target Ios -NoCodesign

param(
    [ValidateSet("Ios", "Ipa", "Macos", "MacosDmg", "All")]
    [string]$Target = "Ipa",
    [switch]$SkipTests,
    [switch]$NoCodesign,
    [switch]$CheckOnly,
    [switch]$TriggerCiOnWindows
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
$isMac = ($IsMacOS -or $env:OS -eq "Darwin")

function Write-AppleWindowsGuide {
    Write-Host ""
    Write-Host "Apple installers require macOS + Xcode (cannot build IPA/.app on Windows)." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Options:" -ForegroundColor Cyan
    Write-Host "  1. On a Mac:" -ForegroundColor White
    Write-Host "     pwsh Agent/07-deployment/scripts/build-apple.ps1 -Target Ipa"
    Write-Host "     bash Agent/07-deployment/scripts/build-apple.sh ipa"
    Write-Host "  2. GitHub Actions (macOS runner):" -ForegroundColor White
    Write-Host "     pwsh Agent/07-deployment/scripts/trigger-apple-ci.ps1 -Target all -Wait"
    Write-Host "     pwsh Agent/07-deployment/scripts/build-apple.ps1 -TriggerCiOnWindows -Target All"
    Write-Host "  3. See Document/07-deployment/DEPLOYMENT.md section 3.5 Apple builds" -ForegroundColor White
}

function Get-MacosReleaseApp([string]$Root) {
    $releaseDir = Join-Path $Root "build\macos\Build\Products\Release"
    if (-not (Test-Path $releaseDir)) { return $null }
    $pubspec = Join-Path $Root "pubspec.yaml"
    if (Test-Path $pubspec) {
        $match = Select-String -Path $pubspec -Pattern '^\s*name:\s*(\S+)' | Select-Object -First 1
        if ($match) {
            $named = Join-Path $releaseDir ($match.Matches.Groups[1].Value + ".app")
            if (Test-Path $named) { return $named }
        }
    }
    return Get-ChildItem -Path $releaseDir -Filter "*.app" -Directory -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty FullName
}

foreach ($platformDir in @("ios", "macos")) {
    $p = Join-Path $repoRoot $platformDir
    if (-not (Test-Path $p)) {
        Write-Error "Missing $platformDir/ - run flutter create . in repo root."
    }
}

Push-Location $repoRoot
try {
    Write-Host "=== Flutter doctor (Apple toolchains) ===" -ForegroundColor Cyan
    flutter doctor

    if (-not $SkipTests) {
        Write-Host ""
        Write-Host "=== flutter test (agent 06 gate) ===" -ForegroundColor Cyan
        flutter test
        if ($LASTEXITCODE -ne 0) {
            Write-Error "flutter test failed - run agent 06 before agent 07"
        }
    }

    if (-not $isMac) {
        if ($TriggerCiOnWindows) {
            $ciTarget = switch ($Target) {
                "Ipa" { "ipa" }
                "Ios" { if ($NoCodesign) { "ios-no-codesign" } else { "ipa" } }
                "MacosDmg" { "macos-dmg" }
                "Macos" { "macos" }
                "All" { "all" }
            }
            & powershell -ExecutionPolicy Bypass -File (Join-Path (Split-Path $PSScriptRoot) "trigger-apple-ci.ps1") -Target $ciTarget -Wait
            exit $LASTEXITCODE
        }
        Write-AppleWindowsGuide
        if ($CheckOnly) { exit 0 }
        exit 2
    }

    switch ($Target) {
        "All" {
            $flutterArgs = @("build", "ios", "--release", "--no-codesign")
            Write-Host ""
            Write-Host "=== flutter build ios (no codesign) ===" -ForegroundColor Cyan
            & flutter @flutterArgs
            if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
            Write-Host ""
            Write-Host "=== flutter build macos + DMG ===" -ForegroundColor Cyan
            flutter build macos --release
            if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
            $packager = Join-Path (Split-Path $PSScriptRoot) "package-macos-dmg.sh"
            if (Test-Path $packager) { bash $packager } else { Write-Error "package-macos-dmg.sh not found" }
            break
        }
        "Ios" {
            $flutterArgs = @("build", "ios", "--release")
            if ($NoCodesign) { $flutterArgs += "--no-codesign" }
            Write-Host ""
            Write-Host "=== flutter build ios ===" -ForegroundColor Cyan
            & flutter @flutterArgs
        }
        "Ipa" {
            Write-Host ""
            Write-Host "=== flutter build ipa ===" -ForegroundColor Cyan
            Write-Host "Requires signing in Xcode or apple-signing.env / CI secrets." -ForegroundColor DarkGray
            flutter build ipa --release
            if ($LASTEXITCODE -eq 0) {
                $ipa = Get-ChildItem -Path "build\ios\ipa" -Filter "*.ipa" -ErrorAction SilentlyContinue | Select-Object -First 1
                if ($ipa) { Write-Host "IPA: $($ipa.FullName)" -ForegroundColor Green }
            }
        }
        "Macos" {
            Write-Host ""
            Write-Host "=== flutter build macos ===" -ForegroundColor Cyan
            flutter build macos --release
            if ($LASTEXITCODE -eq 0) {
                $app = Get-MacosReleaseApp $repoRoot
                if ($app) { Write-Host "macOS app: $app" -ForegroundColor Green }
            }
        }
        "MacosDmg" {
            Write-Host ""
            Write-Host "=== flutter build macos + DMG ===" -ForegroundColor Cyan
            flutter build macos --release
            if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
            $packager = Join-Path (Split-Path $PSScriptRoot) "package-macos-dmg.sh"
            if (Test-Path $packager) {
                bash $packager
            } else {
                Write-Error "package-macos-dmg.sh not found"
            }
        }
    }

    exit $LASTEXITCODE
}
finally {
    Pop-Location
}
