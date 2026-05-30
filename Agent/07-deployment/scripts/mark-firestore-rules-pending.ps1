# Agent 04 — mark Firestore rules as needing deploy (agent 07 reads this state)
# Usage:
#   .\mark-firestore-rules-pending.ps1
#   .\mark-firestore-rules-pending.ps1 -TaskId T-042

param([string]$TaskId = "")

$ErrorActionPreference = "Stop"
. (Join-Path $PSScriptRoot "firestore-rules-state.ps1")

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

Set-FirestoreRulesPendingDeploy -RepoRoot (Get-RepoRoot) -TaskId $TaskId
