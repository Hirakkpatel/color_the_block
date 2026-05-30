# Install debug APK on connected Android device/emulator (agent 07)
# Usage: .\deploy-local-debug.ps1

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
$apk = Join-Path $repoRoot "build\app\outputs\flutter-apk\app-debug.apk"

if (-not (Test-Path $apk)) {
    Write-Host "Debug APK not found. Building..."
    & (Join-Path $PSScriptRoot "build-release.ps1") -Variant DebugApk
}

Write-Host "Installing via flutter install --debug ..."
Push-Location $repoRoot
try {
    flutter install --debug
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Deploy to device: OK" -ForegroundColor Green
    } else {
        Write-Host "flutter install failed. Try: adb install -r `"$apk`"" -ForegroundColor Yellow
        exit $LASTEXITCODE
    }
}
finally {
    Pop-Location
}
