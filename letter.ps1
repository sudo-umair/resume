#!/usr/bin/env pwsh
#Requires -Version 7
<#
.SYNOPSIS
  Build a cover letter tailored by applications/<Name>.tex.

.DESCRIPTION
  Joins the same sources as the general letter in Tectonic.toml, with the
  application file read before the template so its values win, then builds it
  with the bundle pinned in Tectonic.toml. Fails if the letter runs past one page.

.EXAMPLE
  ./letter.ps1 acme -Open
  # -> build/letters/muhammad-umair-cover-letter-acme.pdf
#>
param(
  [Parameter(Mandatory, Position = 0)]
  [ValidatePattern('^[a-z0-9][a-z0-9-]*$')]
  [string] $Name,

  # Open the PDF once it is built.
  [switch] $Open
)

$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest

$root = $PSScriptRoot
$application = Join-Path $root "applications/$Name.tex"
if (-not (Test-Path $application)) {
  throw "No applications/$Name.tex. Copy applications/example.tex to start one."
}

# Use the same pinned package bundle as the résumé, for identical output.
$bundle = (Select-String -Path (Join-Path $root 'Tectonic.toml') -Pattern '^bundle\s*=\s*"([^"]+)"').Matches[0].Groups[1].Value

$doc = "muhammad-umair-cover-letter-$Name"
$outDir = Join-Path $root 'build/letters'
New-Item -ItemType Directory -Force $outDir | Out-Null

$source = Join-Path $outDir "$doc.tex"
$inputs = @(
  (Join-Path $root 'src/_preamble.tex'),
  $application,
  (Join-Path $root 'src/cover-letter.tex'),
  (Join-Path $root 'src/_postamble.tex')
)
($inputs | ForEach-Object { Get-Content -Raw -Encoding utf8 $_ }) -join "`n" |
  Set-Content -NoNewline -Encoding utf8NoBOM $source

tectonic -X compile $source --outdir $outDir --keep-logs --bundle $bundle
if ($LASTEXITCODE -ne 0) { throw "Tectonic failed; see the errors above." }

$log = Get-Content -Raw (Join-Path $outDir "$doc.log")
$pages = [int]([regex]::Match($log, '\((\d+) pages?').Groups[1].Value)
if ($pages -ne 1) { throw "The letter is $pages pages; it must fit on one. Shorten \whyus." }

$pdf = Join-Path $outDir "$doc.pdf"
Write-Host "Built $pdf"
if ($Open) { Invoke-Item $pdf }
