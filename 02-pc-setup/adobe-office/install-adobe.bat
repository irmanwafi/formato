@echo off
TITLE Adobe Acrobat Pro - Automated Installation
COLOR 0A

echo ============================================================
echo   Adobe Acrobat Pro - Automated Installation
echo ============================================================
echo.

REM Check for admin privileges - self-elevate for one-click run
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [INFO]  Requesting Administrator privileges...
    powershell.exe -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

REM Run PowerShell script
powershell.exe -ExecutionPolicy Bypass -NoProfile -File "%~dp0install-adobe.ps1"

pause
