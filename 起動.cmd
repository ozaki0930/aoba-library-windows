@echo off
setlocal
cd /d "%~dp0" || goto :failed
set "PORT=4282"
node -e "const [major, minor] = process.versions.node.split('.').map(Number); if (major < 22 || major === 22 && minor < 13) process.exit(1); require('node:sqlite')" >nul 2>&1
if errorlevel 1 (
  echo Install Node.js LTS 22.13 or newer from https://nodejs.org/ja/download
  goto :failed
)
echo Open http://127.0.0.1:4282/ in your browser when the server starts.
echo Leave this window open. Press Ctrl+C to stop.
node "server\index.mjs"
if errorlevel 1 goto :failed
exit /b 0
:failed
echo Aoba Library could not start. Check Node.js and port 4282.
pause
exit /b 1
