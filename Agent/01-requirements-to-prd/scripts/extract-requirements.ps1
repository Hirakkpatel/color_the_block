# Extracts plain text from one Word file in Document/Requirements/.
# Requires -File (agent 01 always passes the user-named file).
#
# Usage:
#   .\extract-requirements.ps1 -File "brief.docx"
#   .\extract-requirements.ps1 -File "brief.docx" -RequirementDir "..\..\..\Document\Requirements"

param(
    [Parameter(Mandatory = $true)]
    [string]$File,
    [string]$RequirementDir = (Join-Path $PSScriptRoot "..\..\..\Document\Requirements")
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -LiteralPath $RequirementDir)) {
    Write-Error "Requirements folder not found: $RequirementDir"
}

$target = Join-Path $RequirementDir $File
if (-not (Test-Path -LiteralPath $target)) {
    Write-Error "File not found: $target"
}

$ext = [System.IO.Path]::GetExtension($target).ToLowerInvariant()
if ($ext -eq ".doc") {
    Write-Error "Legacy .doc is not supported. Open the file in Word and Save As .docx, then run again."
}
if ($ext -ne ".docx") {
    Write-Error "Expected a Word .docx file. Got: $ext"
}

$docx = Get-Item -LiteralPath $target

Write-Output ""
Write-Output "========== $($docx.Name) =========="
Write-Output ""

$zip = Join-Path $env:TEMP ("req_" + [guid]::NewGuid().ToString() + ".zip")
$temp = Join-Path $env:TEMP ("req_" + [guid]::NewGuid().ToString())

try {
    Copy-Item -LiteralPath $docx.FullName -Destination $zip -Force
    New-Item -ItemType Directory -Path $temp | Out-Null
    Expand-Archive -LiteralPath $zip -DestinationPath $temp -Force

    $documentXml = Join-Path $temp "word\document.xml"
    if (-not (Test-Path -LiteralPath $documentXml)) {
        Write-Error "Could not read document.xml in $($docx.Name). File may be corrupt or not a valid .docx."
    }

    $nodes = Select-Xml -Path $documentXml -XPath '//*[local-name()="t"]'
    $paragraph = ""
    foreach ($node in $nodes) {
        $text = $node.Node.InnerText
        if ([string]::IsNullOrEmpty($text)) { continue }
        $paragraph += $text
        if ($text -match '[\.\?\!]$') {
            Write-Output $paragraph.Trim()
            $paragraph = ""
        }
        else {
            $paragraph += " "
        }
    }
    if ($paragraph.Trim().Length -gt 0) {
        Write-Output $paragraph.Trim()
    }
}
finally {
    if (Test-Path -LiteralPath $zip) { Remove-Item -LiteralPath $zip -Force }
    if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp -Recurse -Force }
}
