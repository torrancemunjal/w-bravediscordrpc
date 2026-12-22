@echo off
cd /d "%~dp0"
if not exist "%~dp0installer.ps1" (
  echo Extract the whole zip first, then run install.bat again.
  pause
  exit /b 1
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0installer.ps1"
pause
