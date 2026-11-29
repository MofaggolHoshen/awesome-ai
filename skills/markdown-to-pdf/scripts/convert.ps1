#requires -Version 5.1
<#
.SYNOPSIS  Convert a Markdown file (incl. Mermaid diagrams) to PDF using markdown-it + mermaid + headless Edge/Chrome.
.EXAMPLE   .\convert.ps1 -InputFile .\doc.md            # writes .\doc.pdf
#>
param(
  [Parameter(Mandatory)][string]$InputFile,
  [string]$OutputFile
)
$ErrorActionPreference = 'Stop'

$in = (Resolve-Path $InputFile).Path
if (-not $OutputFile) { $OutputFile = [IO.Path]::ChangeExtension($in, '.pdf') }
$OutputFile = [IO.Path]::GetFullPath($OutputFile)

$browser = @(
  "${env:ProgramFiles(x86)}\Microsoft\Edge\Application\msedge.exe",
  "$env:ProgramFiles\Microsoft\Edge\Application\msedge.exe",
  "$env:ProgramFiles\Google\Chrome\Application\chrome.exe",
  "${env:ProgramFiles(x86)}\Google\Chrome\Application\chrome.exe"
) | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $browser) { throw 'Microsoft Edge or Google Chrome is required.' }

# Work dir under the user profile (short 8.3 temp paths can break cd/npm)
$work = Join-Path $env:USERPROFILE ("mdpdf-" + [guid]::NewGuid().ToString('N').Substring(0, 8))
New-Item -ItemType Directory $work | Out-Null
try {
  Copy-Item (Join-Path $PSScriptRoot 'build.js') $work
  Push-Location $work
  npm i markdown-it mermaid --silent 2>&1 | Out-Null
  node build.js $in (Join-Path $work 'doc.html')
  if ($LASTEXITCODE) { throw 'HTML generation failed.' }
  Pop-Location

  $url = ([Uri](Join-Path $work 'doc.html')).AbsoluteUri
  & $browser --headless --disable-gpu --no-pdf-header-footer --virtual-time-budget=15000 "--print-to-pdf=$OutputFile" $url 2>&1 | Out-Null
  if (-not (Test-Path $OutputFile)) { throw 'PDF was not created.' }
  Write-Output "Created $OutputFile"
}
finally {
  Set-Location $PSScriptRoot
  Remove-Item $work -Recurse -Force -ErrorAction SilentlyContinue
}
