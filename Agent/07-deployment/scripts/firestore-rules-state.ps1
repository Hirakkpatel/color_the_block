# Shared Firestore rules deploy state (agents 04 + 07)
# State file: Document/07-deployment/firestore-rules-state.json

function Get-FirestoreRulesStatePath([string]$RepoRoot) {
    Join-Path $RepoRoot "Document\07-deployment\firestore-rules-state.json"
}

function Get-FirestoreRulesFilePath([string]$RepoRoot) {
    $firebaseJson = Join-Path $RepoRoot "firebase.json"
    if (-not (Test-Path $firebaseJson)) { return $null }
    $rulesRel = "firestore.rules"
    try {
        $config = Get-Content $firebaseJson -Raw | ConvertFrom-Json
        if ($config.firestore.rules) { $rulesRel = $config.firestore.rules }
    } catch { }
    $rulesRel = $rulesRel -replace '/', [IO.Path]::DirectorySeparatorChar
    $path = Join-Path $RepoRoot $rulesRel
    if (Test-Path $path) { return $path }
    $fallback = Join-Path $RepoRoot "firestore.rules"
    if (Test-Path $fallback) { return $fallback }
    return $null
}

function Get-FileSha256Hex([string]$Path) {
    $hash = Get-FileHash -Path $Path -Algorithm SHA256
    return $hash.Hash.ToLowerInvariant()
}

function Get-FirestoreRulesState([string]$RepoRoot) {
    $statePath = Get-FirestoreRulesStatePath $RepoRoot
    if (Test-Path $statePath) {
        return Get-Content $statePath -Raw | ConvertFrom-Json
    }
    return [PSCustomObject]@{
        version          = 1
        pendingDeploy    = $false
        lastDeployedHash = ""
        lastDeployedAt   = $null
        lastDeployedProjectId = $null
        markedByAgent04At = $null
        markedByAgent04Task = $null
    }
}

function Save-FirestoreRulesState([string]$RepoRoot, $State) {
    $dir = Join-Path $RepoRoot "Document\07-deployment"
    if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir -Force | Out-Null }
    $statePath = Get-FirestoreRulesStatePath $RepoRoot
    $State | ConvertTo-Json -Depth 5 | Set-Content -Path $statePath -Encoding UTF8
}

function Set-FirestoreRulesPendingDeploy([string]$RepoRoot, [string]$TaskId = "") {
    $rulesPath = Get-FirestoreRulesFilePath $RepoRoot
    if (-not $rulesPath) {
        throw "No firestore.rules found (need firebase.json and rules file)."
    }
    $state = Get-FirestoreRulesState $RepoRoot
    $state.pendingDeploy = $true
    $state.sourceRulesHash = Get-FileSha256Hex $rulesPath
    $state.markedByAgent04At = (Get-Date).ToString("yyyy-MM-ddTHH:mm:ss")
    if ($TaskId) { $state.markedByAgent04Task = $TaskId }
    Save-FirestoreRulesState $RepoRoot $state
    Write-Host "Firestore rules marked pending deploy (hash $($state.sourceRulesHash.Substring(0,12))...)" -ForegroundColor Green
}

function Get-FirestoreRulesDeployDecision {
    param(
        [string]$RepoRoot,
        [switch]$Force
    )
    $rulesPath = Get-FirestoreRulesFilePath $RepoRoot
    if (-not $rulesPath) {
        return [PSCustomObject]@{
            ShouldDeploy = $false
            Reason       = "no rules file"
            RulesPath    = $null
            CurrentHash  = $null
        }
    }
    $currentHash = Get-FileSha256Hex $rulesPath
    $state = Get-FirestoreRulesState $RepoRoot
    if ($Force) {
        return [PSCustomObject]@{
            ShouldDeploy = $true
            Reason       = "forced"
            RulesPath    = $rulesPath
            CurrentHash  = $currentHash
            State        = $state
        }
    }
    if ($state.pendingDeploy -eq $true) {
        return [PSCustomObject]@{
            ShouldDeploy = $true
            Reason       = "pending from agent 04"
            RulesPath    = $rulesPath
            CurrentHash  = $currentHash
            State        = $state
        }
    }
    if ([string]::IsNullOrWhiteSpace($state.lastDeployedHash)) {
        return [PSCustomObject]@{
            ShouldDeploy = $true
            Reason       = "never deployed"
            RulesPath    = $rulesPath
            CurrentHash  = $currentHash
            State        = $state
        }
    }
    if ($currentHash -ne $state.lastDeployedHash) {
        return [PSCustomObject]@{
            ShouldDeploy = $true
            Reason       = "rules file changed"
            RulesPath    = $rulesPath
            CurrentHash  = $currentHash
            State        = $state
        }
    }
    return [PSCustomObject]@{
        ShouldDeploy = $false
        Reason       = "unchanged since last deploy"
        RulesPath    = $rulesPath
        CurrentHash  = $currentHash
        State        = $state
    }
}

function Complete-FirestoreRulesDeploy {
    param(
        [string]$RepoRoot,
        [string]$ProjectId,
        [string]$DeployedHash
    )
    $state = Get-FirestoreRulesState $RepoRoot
    $state.pendingDeploy = $false
    $state.lastDeployedHash = $DeployedHash
    $state.lastDeployedAt = (Get-Date).ToString("yyyy-MM-ddTHH:mm:ss")
    $state.lastDeployedProjectId = $ProjectId
    Save-FirestoreRulesState $RepoRoot $state
}
