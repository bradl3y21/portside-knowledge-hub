#requires -Version 5.1
<#
.SYNOPSIS
  Build the curated starter documentation packs locally.

.DESCRIPTION
  Runs the DevDocs importer for the core set (JavaScript, TypeScript, Node,
  CSS, HTML, Python, Go, C, SQLite, Bash, Git, Ruby and PostgreSQL). Packs are
  written under %LOCALAPPDATA%\llm-client\docs by default and are never
  published. Restricted packs are not imported by this script.

.EXAMPLE
  .\tools\build-starter-packs.ps1
  .\tools\build-starter-packs.ps1 -Out "D:\portside-docs"
#>
param(
    [string]$Out = ""
)

$ErrorActionPreference = "Stop"
$here = Split-Path $PSScriptRoot -Parent
$python = Get-Command python -ErrorAction SilentlyContinue
if (-not $python) {
    throw "Python 3.10+ is required to build the starter packs."
}

$importer = Join-Path $here "tools\import_devdocs.py"
if (-not (Test-Path $importer)) {
    throw "missing importer: $importer"
}

$importerArgs = @($importer, "--core")
if ($Out) {
    $importerArgs += @("--out", $Out)
}

Write-Host ""
Write-Host "==> Building the DevDocs core set" -ForegroundColor Cyan
& $python.Source @importerArgs
if ($LASTEXITCODE -ne 0) {
    throw "the DevDocs importer failed"
}

$target = if ($Out) { $Out } else { Join-Path $env:LOCALAPPDATA "llm-client\docs" }
Write-Host ""
Write-Host "Starter packs written to $target" -ForegroundColor Green
Write-Host "Restricted packs are not imported. See docs/PACK-LICENSES.md."
