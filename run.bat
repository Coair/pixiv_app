@echo off
title Pixiv Downloader - Flask Web UI
cd /d "%~dp0"

set "PY=C:\Users\Administrator\.workbuddy\binaries\python\versions\3.14.3\python.exe"
if not exist "%PY%" set "PY=python"

echo Working dir : %CD%
echo Python      : %PY%
echo Starting app.py ... (press Ctrl+C to stop)
echo.

"%PY%" -u app.py %*

if errorlevel 1 (
  echo.
  echo [ERROR] app.py stopped with an error. Check the traceback above.
  pause
)
