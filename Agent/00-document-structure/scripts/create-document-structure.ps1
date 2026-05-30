# Creates Document/ folder tree per document-structure-manifest.md
# Usage: .\create-document-structure.ps1 [-ProjectRoot <path>]

param(
    [string]$ProjectRoot = (Join-Path $PSScriptRoot "..\..\..")
)

$ErrorActionPreference = "Stop"
$ProjectRoot = (Resolve-Path -LiteralPath $ProjectRoot).Path

$relativeDirs = @(
    "Document",
    "Document\Requirements",
    "Document\Feedback",
    "Document\00-document-structure",
    "Document\01-requirements-to-prd",
    "Document\02-prd-to-architecture",
    "Document\03-task-breakdown",
    "Document\04-code-generation",
    "Document\05-validation",
    "Document\06-automated-testing",
    "Document\07-deployment",
    "Document\08-feedback-iteration",
    "Document\09a-behavioral-flow-modeling",
    "Document\09b-behavioral-flow-testing",
    "Document\10-workspace-sync",
    "Document\11-repository-check-in",
    "Document\12-doc-consolidation-health"
)

$results = @()
foreach ($rel in $relativeDirs) {
    $full = Join-Path $ProjectRoot $rel
    $status = if (Test-Path -LiteralPath $full) { "already existed" } else { "created" }
    if ($status -eq "created") {
        New-Item -ItemType Directory -Path $full -Force | Out-Null
    }
    $results += [PSCustomObject]@{ Path = $rel -replace '\\', '/'; Status = $status }
}

$results | Format-Table -AutoSize
Write-Output ""
Write-Output "ProjectRoot: $ProjectRoot"
