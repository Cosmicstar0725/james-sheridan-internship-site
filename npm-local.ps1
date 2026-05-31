param(
  [Parameter(ValueFromRemainingArguments = $true)]
  [string[]]$NpmArgs
)

$ErrorActionPreference = "Stop"
$site = $PSScriptRoot
$nodeDir = Join-Path $site ".tools\node-v24.16.0-win-x64"
$node = Join-Path $nodeDir "node.exe"
$npm = Join-Path $nodeDir "node_modules\npm\bin\npm-cli.js"

if (-not (Test-Path -LiteralPath $node)) {
  throw "Project-local Node was not found at $node"
}

if (-not (Test-Path -LiteralPath $npm)) {
  throw "Project-local npm was not found at $npm"
}

$env:Path = "$nodeDir;$env:Path"
& $node $npm @NpmArgs
