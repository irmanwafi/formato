@echo off
TITLE Adobe Acrobat Pro - Automated Installation
COLOR 0A

echo ============================================================
echo   Adobe Acrobat Pro - Automated Installation
echo ============================================================
echo.

REM Check for admin privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] This script requires Administrator privileges.
    echo [INFO]  Right-click this file and select "Run as administrator"
    echo.
    pause
    exit /b 1
)

REM Run PowerShell script
powershell.exe -ExecutionPolicy Bypass -NoProfile -File "%~dp0adobe-automation.ps1"

pause
