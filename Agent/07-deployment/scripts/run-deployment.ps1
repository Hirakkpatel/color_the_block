# Agent 07 - full deployment orchestrator
# Builds and deploys Android + Firebase; Apple is opt-in (-IncludeApple or -Scope AppleOnly).
#
# Usage:
#   .\run-deployment.ps1
#   .\run-deployment.ps1 -Scope AndroidOnly
#   .\run-deployment.ps1 -AppleTarget ipa -WaitForAppleCi
#   .\run-deployment.ps1 -SkipTests -DeviceId RZ8N92P1CRM

param(
    [ValidateSet("Full", "AndroidOnly", "AppleOnly", "FirestoreOnly")]
    [string]$Scope = "Full",
    [ValidateSet("DebugApk", "Apk", "AppBundle")]
    [string]$AndroidVariant = "DebugApk",
    [ValidateSet("Ipa", "IosNoCodesign", "MacosDmg", "All")]
    [string]$AppleTarget = "All",
    [switch]$SkipTests,
    [switch]$SkipFirebase,
    [switch]$SkipAndroidInstall,
    [string]$DeviceId = "",
    [switch]$WaitForAppleCi,
    [int]$AppleCiWaitMinutes = 45,
    [string]$FirebaseProject = "",
    [switch]$ForceFirestoreRulesDeploy,
    [switch]$IncludeApple
)

$ErrorActionPreference = "Stop"
$scriptDir = $PSScriptRoot
$isMac = ($IsMacOS -or $env:OS -eq "Darwin")
. (Join-Path $scriptDir "firestore-rules-state.ps1")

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

function Write-Step([string]$Message) {
    Write-Host ""
    Write-Host "=== $Message ===" -ForegroundColor Cyan
}

function Get-FirebaseProjectId([string]$Root, [string]$Override) {
    if ($Override) { return $Override }
    if ($env:FIREBASE_PROJECT) { return $env:FIREBASE_PROJECT }
    $deployMd = Join-Path $Root "Document\07-deployment\DEPLOYMENT.md"
    if (Test-Path $deployMd) {
        $lines = Get-Content $deployMd
        foreach ($line in $lines) {
            if ($line -match 'Firebase project\s*\|\s*`([^`]+)`') { return $Matches[1].Trim() }
            if ($line -match 'Firebase project\s*\|\s*([^\s|]+)') { return $Matches[1].Trim() }
        }
    }
    $rc = Join-Path $Root ".firebaserc"
    if (Test-Path $rc) {
        $json = Get-Content $rc -Raw | ConvertFrom-Json
        if ($json.projects.default) { return $json.projects.default }
    }
    return $null
}

$repoRoot = Get-RepoRoot
$deploymentDoc = Join-Path $repoRoot "Document\07-deployment\DEPLOYMENT.md"
$results = [ordered]@{
    Tests = "skipped"
    AndroidBuild = "skipped"
    AndroidInstall = "skipped"
    Firebase = "skipped"
    Apple = "skipped"
}

Push-Location $repoRoot
try {
    Write-Step "Agent 07 - run-deployment (scope: $Scope)"

    if (-not $SkipTests -and $Scope -ne "FirestoreOnly") {
        Write-Step "Pre-flight: flutter test"
        flutter test
        if ($LASTEXITCODE -ne 0) { throw "flutter test failed - run agent 06" }
        $results.Tests = "pass"
    }

    if ($Scope -in @("Full", "AndroidOnly")) {
        Write-Step "Android build ($AndroidVariant)"
        & (Join-Path $scriptDir "build-release.ps1") -Variant $AndroidVariant -SkipTests
        if ($LASTEXITCODE -ne 0) { throw "Android build failed" }
        $results.AndroidBuild = "pass"

        if (-not $SkipAndroidInstall -and $AndroidVariant -eq "DebugApk") {
            Write-Step "Android install (debug)"
            $installArgs = @("install", "--debug")
            if ($DeviceId) { $installArgs += @("-d", $DeviceId) }
            flutter @installArgs
            if ($LASTEXITCODE -ne 0) {
                Write-Host "flutter install failed - APK built but not installed" -ForegroundColor Yellow
                $results.AndroidInstall = "fail"
            } else {
                $results.AndroidInstall = "pass"
            }
        }
    }

    if ($Scope -in @("Full", "FirestoreOnly") -and -not $SkipFirebase) {
        $firebaseJson = Join-Path $repoRoot "firebase.json"
        if (-not (Test-Path $firebaseJson)) {
            Write-Host "firebase.json not found - skipping Firestore deploy" -ForegroundColor Yellow
            $results.Firebase = "skipped (no firebase.json)"
        } else {
            $projectId = Get-FirebaseProjectId $repoRoot $FirebaseProject
            if (-not $projectId) {
                throw "Firebase project ID not set. Add to Document/07-deployment/DEPLOYMENT.md, .firebaserc, FIREBASE_PROJECT, or -FirebaseProject"
            }
            $decision = Get-FirestoreRulesDeployDecision -RepoRoot $repoRoot -Force:$ForceFirestoreRulesDeploy
            if (-not $decision.ShouldDeploy) {
                Write-Host "Firestore rules unchanged — skipping deploy ($($decision.Reason))." -ForegroundColor Yellow
                Write-Host "  Use -ForceFirestoreRulesDeploy to publish anyway." -ForegroundColor DarkGray
                $results.Firebase = "skipped ($($decision.Reason))"
            } else {
                Write-Step "Firebase - Firestore rules ($projectId) — $($decision.Reason)"
                firebase deploy --only firestore:rules --project $projectId
                if ($LASTEXITCODE -ne 0) { throw "Firestore deploy failed" }
                Complete-FirestoreRulesDeploy -RepoRoot $repoRoot -ProjectId $projectId -DeployedHash $decision.CurrentHash
                $results.Firebase = "pass ($($decision.Reason))"
            }
        }
    }

    $runApple = ($Scope -eq "AppleOnly") -or ($Scope -eq "Full" -and $IncludeApple)
    if ($Scope -eq "Full" -and -not $IncludeApple) {
        $results.Apple = "skipped (opt-in: run 07 apple or -IncludeApple)"
    }
    if ($runApple) {
        Write-Step "Apple build"
        if ($isMac) {
            switch ($AppleTarget) {
                "Ipa" {
                    & (Join-Path $scriptDir "build-apple.ps1") -Target Ipa -SkipTests
                }
                "IosNoCodesign" {
                    & (Join-Path $scriptDir "build-apple.ps1") -Target Ios -NoCodesign -SkipTests
                }
                "MacosDmg" {
                    & (Join-Path $scriptDir "build-apple.ps1") -Target MacosDmg -SkipTests
                }
                "All" {
                    & (Join-Path $scriptDir "build-apple.ps1") -Target Ios -NoCodesign -SkipTests
                    if ($LASTEXITCODE -ne 0) { throw "iOS build failed" }
                    & (Join-Path $scriptDir "build-apple.ps1") -Target MacosDmg -SkipTests
                }
            }
            if ($LASTEXITCODE -ne 0) { throw "Apple build failed" }
            $results.Apple = "pass (local macOS)"
        } else {
            $ciTarget = switch ($AppleTarget) {
                "Ipa" { "ipa" }
                "IosNoCodesign" { "ios-no-codesign" }
                "MacosDmg" { "macos-dmg" }
                "All" { "all" }
            }
            $ciArgs = @(
                "-ExecutionPolicy", "Bypass",
                "-File", (Join-Path $scriptDir "trigger-apple-ci.ps1"),
                "-Target", $ciTarget
            )
            if ($WaitForAppleCi) {
                $ciArgs += @("-Wait", "-WaitMinutes", $AppleCiWaitMinutes)
            }
            & powershell @ciArgs
            if ($LASTEXITCODE -ne 0) {
                Write-Host "Apple CI skipped or failed (install gh CLI: https://cli.github.com/)" -ForegroundColor Yellow
                $results.Apple = "skipped (gh CLI or workflow)"
            } else {
                $results.Apple = if ($WaitForAppleCi) { "pass (GitHub Actions)" } else { "triggered (GitHub Actions - check gh run list)" }
            }
        }
    }

    Write-Host ""
    Write-Host "=== Agent 07 summary ===" -ForegroundColor Green
    foreach ($key in $results.Keys) {
        Write-Host ("  {0,-16} {1}" -f ($key + ":"), $results[$key])
    }
    Write-Host ""
    Write-Host "Update Document/07-deployment/DEPLOYMENT.md section 9 (Run ID DEP-YYYYMMDD-nn)" -ForegroundColor DarkGray
    if (-not (Test-Path $deploymentDoc)) {
        Write-Host "Create DEPLOYMENT.md from Agent/07-deployment/deployment-template.md if missing." -ForegroundColor DarkGray
    }
    exit 0
}
catch {
    Write-Host ""
    Write-Host "Agent 07 failed: $_" -ForegroundColor Red
    Write-Host "Partial results:" -ForegroundColor Yellow
    foreach ($key in $results.Keys) {
        Write-Host ("  {0,-16} {1}" -f ($key + ":"), $results[$key])
    }
    exit 1
}
finally {
    Pop-Location
}
