# Agent 09B — behavioral flow pre-flight (09A model + device + flutter test)
# Usage: Agent/09b-behavioral-flow-testing/scripts/run-behavioral-flow-preflight.ps1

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
$pubspec = Join-Path $repoRoot "pubspec.yaml"
$modelDir = Join-Path $repoRoot "Document\09a-behavioral-flow-modeling"
$stepsFile = Join-Path $modelDir "RUNTIME_STEPS.md"
$journeysFile = Join-Path $modelDir "RUNTIME_JOURNEYS.md"

if (-not (Test-Path $pubspec)) {
    Write-Error "Flutter project not found at repo root (missing pubspec.yaml): $repoRoot"
}

foreach ($f in @($stepsFile, $journeysFile)) {
    if (-not (Test-Path $f)) {
        Write-Error "Missing runtime model file (bootstrap once with run 09a): $f"
    }
}

Write-Host "=== Journey model (09A) ===" -ForegroundColor Cyan
Write-Host "  RUNTIME_STEPS.md   OK"
Write-Host "  RUNTIME_JOURNEYS.md OK"
Write-Host "  Tip: run 09a weekly (independent of run 09b) to refresh the journey model." -ForegroundColor DarkGray

Push-Location $repoRoot
try {
    Write-Host "`n=== Flutter devices ===" -ForegroundColor Cyan
    flutter devices

    Write-Host "`n=== flutter test (agent 06 gate) ===" -ForegroundColor Cyan
    flutter test
    if ($LASTEXITCODE -ne 0) {
        Write-Error "flutter test failed — run agent 06 before agent 09B"
    }

    $integrationDir = Join-Path $repoRoot "integration_test"
    if (Test-Path $integrationDir) {
        Write-Host "`n=== integration_test (optional Tier A) ===" -ForegroundColor Cyan
        Write-Host 'Run manually: flutter test integration_test -d DEVICE_ID'
    } else {
        Write-Host "`nNo integration_test/ — use Tier B guided manual" -ForegroundColor Yellow
        Write-Host "  Resolve S-xxx from Document/09a-behavioral-flow-modeling/RUNTIME_STEPS.md" -ForegroundColor Yellow
    }

    Write-Host "`nPre-flight OK. Next: flutter run -d DEVICE_ID and execute journeys (09b)." -ForegroundColor Green
}
finally {
    Pop-Location
}
