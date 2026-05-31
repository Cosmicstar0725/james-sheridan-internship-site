@echo off
setlocal
set "SITE=%~dp0"
set "NODE_DIR=%SITE%.tools\node-v24.16.0-win-x64"
set "PATH=%NODE_DIR%;%PATH%"
"%NODE_DIR%\node.exe" "%NODE_DIR%\node_modules\npm\bin\npm-cli.js" %*
