param(
  [int]$Port = 5173
)

$ErrorActionPreference = "Stop"
$site = $PSScriptRoot
$nodeDir = Join-Path $site ".tools\node-v24.16.0-win-x64"
$node = Join-Path $nodeDir "node.exe"
$vite = Join-Path $site "node_modules\vite\bin\vite.js"

if (-not (Test-Path -LiteralPath $node)) {
  throw "Project-local Node was not found at $node"
}

if (-not (Test-Path -LiteralPath $vite)) {
  throw "Vite was not found. Run npm install first."
}

$env:Path = "$nodeDir;$env:Path"
& $node $vite --host 127.0.0.1 --port $Port
