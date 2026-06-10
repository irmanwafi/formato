# Adobe Post-Installation Script
# ============================================

# Error action preference
$ErrorActionPreference = "Stop"

# Get script directory
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$PcInstall = Split-Path -Parent $ScriptDir

# Paths
$ZipFile = Join-Path $ScriptDir "adobe.zip"
$ExtractDir = Join-Path $ScriptDir "adobe-extracted"
$AdobeSetup = Join-Path $PcInstall "adobe\Setup.exe"

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  Adobe Post-Installation" -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Script Dir: $ScriptDir"
Write-Host "PC Install:  $PcInstall"
Write-Host ""

# Step 1: Extract adobe.zip
Write-Host "[Step 1/4] Extracting adobe.zip..." -ForegroundColor Yellow
if (-not (Test-Path $ZipFile)) {
    Write-Host "ERROR: adobe.zip not found!" -ForegroundColor Red
    Write-Host "Expected location: $ZipFile"
    Read-Host "Press Enter to exit"
    exit 1
}

Expand-Archive -Path $ZipFile -DestinationPath $ExtractDir -Force
Write-Host "Done - Extracted to: $ExtractDir" -ForegroundColor Green
Write-Host ""

# Step 2: Run WinMasterBlocker.bat
Write-Host "[Step 2/4] Running WinMasterBlocker..." -ForegroundColor Yellow
$BlockerPath = Join-Path $ExtractDir "WinMasterBlocker.bat"
if (Test-Path $BlockerPath) {
    Start-Process -FilePath $BlockerPath -Wait
    Write-Host "Done - WinMasterBlocker completed" -ForegroundColor Green
} else {
    Write-Host "WARNING: WinMasterBlocker.bat not found" -ForegroundColor Yellow
}
Write-Host ""

# Step 3: Run Crack
Write-Host "[Step 3/4] Applying Crack..." -ForegroundColor Yellow
$CrackBat = Join-Path $ExtractDir "crack.bat"
$PatcherExe = Join-Path $ExtractDir "patcher.exe"
$GenPExe = Join-Path $ExtractDir "genP.exe"

if (Test-Path $CrackBat) {
    Start-Process -FilePath $CrackBat -Wait
    Write-Host "Done - Crack applied" -ForegroundColor Green
} elseif (Test-Path $PatcherExe) {
    Start-Process -FilePath $PatcherExe -Wait
    Write-Host "Done - Patcher completed" -ForegroundColor Green
} elseif (Test-Path $GenPExe) {
    Start-Process -FilePath $GenPExe -Wait
    Write-Host "Done - Adobe Gen P completed" -ForegroundColor Green
} else {
    Write-Host "WARNING: No crack found in extracted files" -ForegroundColor Yellow
    Write-Host "Looking for: crack.bat, patcher.exe, or genP.exe"
}
Write-Host ""

# Step 4: Install Adobe
Write-Host "[Step 4/4] Installing Adobe..." -ForegroundColor Yellow
if (-not (Test-Path $AdobeSetup)) {
    Write-Host "ERROR: Adobe Setup.exe not found!" -ForegroundColor Red
    Write-Host "Expected location: $AdobeSetup"
    Read-Host "Press Enter to exit"
    exit 1
}

Write-Host "Starting: $AdobeSetup"
Start-Process -FilePath $AdobeSetup -Wait
Write-Host "Done - Adobe installation completed" -ForegroundColor Green
Write-Host ""

# Cleanup
Write-Host "Cleaning up extracted files..." -ForegroundColor Yellow
Remove-Item -Path $ExtractDir -Recurse -Force -ErrorAction SilentlyContinue
Write-Host "Done" -ForegroundColor Green
Write-Host ""

Write-Host "============================================" -ForegroundColor Cyan
Write-Host "  All steps completed!" -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Cyan
Read-Host "Press Enter to exit"
