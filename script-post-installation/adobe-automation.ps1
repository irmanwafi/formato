<#
.SYNOPSIS
    Adobe Acrobat Pro Semi-Automated Installation
.DESCRIPTION
    Automates Adobe Acrobat Pro installation with manual confirmation steps.
    Run this script after copying adobe.zip to C:\pc-install\
.NOTES
    Author: FORMATO Project
    Requires: Administrator privileges
    IMPORTANT: Disable Windows Defender Real-time protection before running
#>

# ============================================================================
# CONFIGURATION
# ============================================================================

$ScriptPath = $PSScriptRoot
$InstallPath = "C:\pc-install"
$AdobeZip = "$InstallPath\adobe.zip"
$AdobeFolder = "$InstallPath\adobe"
$SetupExe = "$AdobeFolder\Setup.exe"
$CrackExe = "$AdobeFolder\crack.exe"
$BatchFile = "$AdobeFolder\WinMasterBlocker.bat"

# ============================================================================
# HELPER FUNCTIONS
# ============================================================================

function Write-Log {
    param([string]$Message, [string]$Level = "INFO")
    $Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $Color = switch ($Level) {
        "INFO" { "Cyan" }
        "SUCCESS" { "Green" }
        "WARNING" { "Yellow" }
        "ERROR" { "Red" }
        default { "White" }
    }
    Write-Host "[$Timestamp] [$Level] $Message" -ForegroundColor $Color
}

function Test-Admin {
    $currentUser = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = New-Object Security.Principal.WindowsPrincipal($currentUser)
    return $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

function Wait-UserConfirmation {
    param([string]$Step)
    Write-Host ""
    Write-Host "=================================================================" -ForegroundColor Yellow
    Write-Host "  COMPLETE STEP: $step" -ForegroundColor Yellow
    Write-Host "=================================================================" -ForegroundColor Yellow
    Write-Host ""
    $response = Read-Host "Type 'Y' when done to continue"
    if ($response -ne "Y" -and $response -ne "y") {
        Write-Log "Skipping remaining steps..." "WARNING"
        return $false
    }
    return $true
}

# ============================================================================
# MAIN INSTALLATION
# ============================================================================

function Install-AdobeAcrobat {
    Write-Log "=== Adobe Acrobat Pro Semi-Automated Installation ===" "INFO"
    Write-Host ""

    # Check prerequisites
    Write-Log "Checking prerequisites..." "INFO"
    if (-not (Test-Path $AdobeZip)) {
        Write-Log "ERROR: adobe.zip not found at $AdobeZip" "ERROR"
        Write-Log "Please copy adobe.zip to C:\pc-install\ and try again." "WARNING"
        return
    }

    # Create installation folder
    if (-not (Test-Path $InstallPath)) {
        New-Item -Path $InstallPath -ItemType Directory -Force | Out-Null
        Write-Log "Created folder: $InstallPath" "SUCCESS"
    }

    # Extract zip
    Write-Log "Extracting adobe.zip..." "INFO"
    try {
        Expand-Archive -Path $AdobeZip -DestinationPath $InstallPath -Force
        Write-Log "Extraction complete" "SUCCESS"
    }
    catch {
        Write-Log "Extraction failed: $_" "ERROR"
        return
    }

    # Check Setup.exe
    if (-not (Test-Path $SetupExe)) {
        Write-Log "ERROR: Setup.exe not found at $SetupExe" "ERROR"
        return
    }

    Write-Host ""
    Write-Host "=================================================================" -ForegroundColor Cyan
    Write-Host "  STEP 1/3: Install Adobe Acrobat" -ForegroundColor Cyan
    Write-Host "=================================================================" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "Opening Adobe Setup.exe..." -ForegroundColor Green
    Write-Host "Please:" -ForegroundColor Yellow
    Write-Host "  1. Click 'Install'" -ForegroundColor White
    Write-Host "  2. Wait for installation to complete" -ForegroundColor White
    Write-Host "  3. Click 'Finish'" -ForegroundColor White
    Write-Host ""

    Start-Process -FilePath $SetupExe -Verb RunAs

    if (-not (Wait-UserConfirmation "Adobe Installation")) { return }

    Write-Host ""
    Write-Host "=================================================================" -ForegroundColor Cyan
    Write-Host "  STEP 2/3: Apply Crack" -ForegroundColor Cyan
    Write-Host "=================================================================" -ForegroundColor Cyan
    Write-Host ""

    if (Test-Path $CrackExe) {
        Write-Host "Opening crack.exe..." -ForegroundColor Green
        Write-Host "Please click 'OK' when prompted." -ForegroundColor Yellow
        Write-Host ""

        Start-Process -FilePath $CrackExe -Verb RunAs

        if (-not (Wait-UserConfirmation "Crack Application")) { return }
    } else {
        Write-Log "WARNING: crack.exe not found at $CrackExe" "WARNING"
    }

    Write-Host ""
    Write-Host "=================================================================" -ForegroundColor Cyan
    Write-Host "  STEP 3/3: Configure Firewall (WinMasterBlocker)" -ForegroundColor Cyan
    Write-Host "=================================================================" -ForegroundColor Cyan
    Write-Host ""

    if (Test-Path $BatchFile) {
        Write-Host "Opening WinMasterBlocker.bat..." -ForegroundColor Green
        Write-Host "Please:" -ForegroundColor Yellow
        Write-Host "  1. Select option '0' (Install firewall rules)" -ForegroundColor White
        Write-Host "  2. Wait for completion" -ForegroundColor White
        Write-Host "  3. Press any key to finish" -ForegroundColor White
        Write-Host ""
        Write-Host "IMPORTANT: Verify firewall rules are actually applied!" -ForegroundColor Red
        Write-Host ""

        Start-Process -FilePath $BatchFile -Verb RunAs

        if (-not (Wait-UserConfirmation "WinMasterBlocker")) { return }
    } else {
        Write-Log "WARNING: WinMasterBlocker.bat not found at $BatchFile" "WARNING"
    }

    Write-Host ""
    Write-Log "=== Adobe Acrobat Pro Installation Complete ===" "SUCCESS"
    Write-Log "You can now use Adobe Acrobat Pro." "INFO"
    Write-Host ""
}

# ============================================================================
# SCRIPT ENTRY POINT
# ============================================================================

# Check admin privileges
if (-not (Test-Admin)) {
    Write-Log "ERROR: This script requires Administrator privileges." "ERROR"
    Write-Log "Please right-click and select 'Run as Administrator'." "WARNING"
    Read-Host "Press Enter to exit"
    exit 1
}

# Run installation
# Note: Windows Defender should be disabled manually before running
Install-AdobeAcrobat

Write-Host ""
Read-Host "Press Enter to exit"
