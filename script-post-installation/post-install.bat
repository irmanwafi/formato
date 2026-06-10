@echo off
setlocal enabledelayedexpansion

:: Adobe Post-Installation Script
:: ============================================

:: Get script directory
set "SCRIPT_DIR=%~dp0"
set "PC_INSTALL=%SCRIPT_DIR:~0,-28%"

:: Paths
set "EXTRACT_DIR=%SCRIPT_DIR%adobe-extracted"
set "ADOBE_SETUP=%PC_INSTALL%adobe\Setup.exe"

echo ============================================
echo   Adobe Post-Installation
echo ============================================
echo.
echo Script Dir: %SCRIPT_DIR%
echo PC Install: %PC_INSTALL%
echo.

:: Step 1: Extract adobe.zip
echo [Step 1/4] Extracting adobe.zip...
if not exist "%SCRIPT_DIR%adobe.zip" (
    echo ERROR: adobe.zip not found!
    echo Expected location: %SCRIPT_DIR%adobe.zip
    pause
    exit /b 1
)

powershell -Command "Expand-Archive -Path '%SCRIPT_DIR%adobe.zip' -DestinationPath '%EXTRACT_DIR%' -Force"
if errorlevel 1 (
    echo ERROR: Failed to extract adobe.zip
    pause
    exit /b 1
)
echo Done - Extracted to: %EXTRACT_DIR%
echo.

:: Step 2: Run WinMasterBlocker.bat
echo [Step 2/4] Running WinMasterBlocker...
if exist "%EXTRACT_DIR%\WinMasterBlocker.bat" (
    start "" /wait "%EXTRACT_DIR%\WinMasterBlocker.bat"
    echo Done - WinMasterBlocker completed
) else (
    echo WARNING: WinMasterBlocker.bat not found in extracted files
)
echo.

:: Step 3: Run Crack
echo [Step 3/4] Applying Crack...
if exist "%EXTRACT_DIR%\crack.bat" (
    start "" /wait "%EXTRACT_DIR%\crack.bat"
    echo Done - Crack applied
) else if exist "%EXTRACT_DIR%\patcher.exe" (
    start "" /wait "%EXTRACT_DIR%\patcher.exe"
    echo Done - Patcher completed
) else (
    echo WARNING: No crack/patcher found in extracted files
    echo Looking for: crack.bat or patcher.exe
)
echo.

:: Step 4: Install Adobe
echo [Step 4/4] Installing Adobe...
if not exist "%ADOBE_SETUP%" (
    echo ERROR: Adobe Setup.exe not found!
    echo Expected location: %ADOBE_SETUP%
    pause
    exit /b 1
)

echo Starting: %ADOBE_SETUP%
start "" /wait "%ADOBE_SETUP%"
echo Done - Adobe installation completed
echo.

:: Cleanup
echo Cleaning up extracted files...
rmdir /s /q "%EXTRACT_DIR%" 2>nul
echo Done
echo.

echo ============================================
echo   All steps completed!
echo ============================================
pause
