@echo off
setlocal
set "SITE=%~dp0"
set "NODE_DIR=%SITE%.tools\node-v24.16.0-win-x64"
set "PORT=5173"
if not "%~1"=="" set "PORT=%~1"
set "PATH=%NODE_DIR%;%PATH%"
"%NODE_DIR%\node.exe" "%SITE%node_modules\vite\bin\vite.js" --host 127.0.0.1 --port %PORT%
