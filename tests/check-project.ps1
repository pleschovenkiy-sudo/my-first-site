param(
  [string]$ProjectRoot = (Split-Path -Parent $PSScriptRoot)
)

$ErrorActionPreference = "Stop"

function Assert-FileExists {
  param([string]$Path)

  if (-not (Test-Path -Path $Path -PathType Leaf)) {
    throw "Missing file: $Path"
  }
}

function Assert-Contains {
  param(
    [string]$Path,
    [string]$Text
  )

  $content = Get-Content -Path $Path -Raw
  if (-not $content.Contains($Text)) {
    throw "Expected '$Path' to contain '$Text'"
  }
}

$indexPath = Join-Path $ProjectRoot "index.html"
$stylesPath = Join-Path $ProjectRoot "styles.css"
$scriptPath = Join-Path $ProjectRoot "script.js"

Assert-FileExists $indexPath
Assert-FileExists $stylesPath
Assert-FileExists $scriptPath

Assert-Contains $indexPath "Личная панель запуска"
Assert-Contains $indexPath "Моя цель на AI Цех"
Assert-Contains $indexPath "3 следующих шага"
Assert-Contains $indexPath "Статус проекта"
Assert-Contains $indexPath "id=`"statusToggle`""
Assert-Contains $scriptPath "statusToggle"

Write-Host "Project smoke check passed."
