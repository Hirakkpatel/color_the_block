# Agent 10 — workspace sync (git fetch/status; optional ff-only pull)
# Usage: Agent/10-workspace-sync/scripts/sync-workspace.ps1 [-Pull]

param(
    [switch]$Pull
)

$ErrorActionPreference = "Continue"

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

    Write-Section "REMOTES"
    git remote -v 2>&1

    Write-Section "FETCH"
    git fetch --all --prune 2>&1
    Write-Output "FETCH_EXIT=$LASTEXITCODE"

    Write-Section "UPSTREAM"
    $upstream = git rev-parse --abbrev-ref '@{u}' 2>$null
    if ($LASTEXITCODE -eq 0) {
        Write-Output "UPSTREAM=$upstream"
        Write-Section "COMMITS_BEHIND"
        git log --oneline "HEAD..@{u}" 2>&1
        Write-Section "COMMITS_AHEAD"
        git log --oneline "@{u}..HEAD" 2>&1
    } else {
        Write-Output "UPSTREAM=none"
    }

    Write-Section "UNCOMMITTED"
    git diff --stat 2>&1
    git diff --cached --stat 2>&1
    Write-Section "UNTRACKED"
    git ls-files --others --exclude-standard 2>&1

    if ($Pull) {
        Write-Section "PULL_FF_ONLY"
        git pull --ff-only 2>&1
        Write-Output "PULL_EXIT=$LASTEXITCODE"
    }

    Write-Section "RECENT_COMMITS"
    git log -8 --oneline --decorate 2>&1
}
finally {
    Pop-Location
}
