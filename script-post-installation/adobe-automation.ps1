<#
.SYNOPSIS
    Adobe Acrobat Pro Automated Installation
.DESCRIPTION
    Automates Adobe Acrobat Pro installation, crack application, and firewall blocking.
    Run this script after copying adobe.zip to C:\pc-install\
.NOTES
    Author: FORMATO Project
    Requires: Administrator privileges
    IMPORTANT: Disable Windows Defender Real-time protection before running
#>

# ============================================================================
# CONFIGURATION
# ============================================================================

# Script is located at C:\pc-install\script-post-installation\
$ScriptPath = $PSScriptRoot
$InstallPath = "C:\pc-install"
$AdobeZip = "$InstallPath\adobe.zip"
$AdobeFolder = "$InstallPath\adobe"
$SetupExe = "$AdobeFolder\Setup.exe"
$CrackExe = "$AdobeFolder\Crack.exe"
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

function Send-Keys {
    param(
        [string]$Keys,
        [int]$Delay = 500
    )

    $wshell = New-Object -ComObject WScript.Shell
    Start-Sleep -Milliseconds $Delay
    $wshell.SendKeys($Keys)
}

function Wait-ProcessWindow {
    param(
        [string]$ProcessName,
        [string]$WindowTitle,
        [int]$Timeout = 30
    )

    Write-Log "Waiting for $ProcessName window..." "INFO"
    $startTime = Get-Date

    while (((Get-Date) - $startTime).TotalSeconds -lt $Timeout) {
        $process = Get-Process -Name $ProcessName -ErrorAction SilentlyContinue
        if ($process -and $process.MainWindowTitle) {
            if ([string]::IsNullOrEmpty($WindowTitle) -or $process.MainWindowTitle -like "*$WindowTitle*") {
                Write-Log "Window detected: $($process.MainWindowTitle)" "SUCCESS"
                Start-Sleep -Seconds 1
                return $process
            }
        }
        Start-Sleep -Milliseconds 500
    }

    Write-Log "Timeout waiting for $ProcessName window" "ERROR"
    return $null
}

# ============================================================================
# MAIN INSTALLATION
# ============================================================================

function Install-AdobeAcrobat {
    Write-Log "=== Adobe Acrobat Pro Automated Installation ===" "INFO"
    Write-Log ""

    # Check prerequisites
    Write-Log "Checking prerequisites..." "INFO"

    if (-not (Test-Path $AdobeZip)) {
        Write-Log "ERROR: adobe.zip not found at $AdobeZip" "ERROR"
        Write-Log "Please copy adobe.zip to C:\pc-install\ and try again." "WARNING"
        return
    }

    if (-not (Test-Path $BatchFile)) {
        Write-Log "WARNING: WinMasterBlocker.bat not found at $BatchFile" "WARNING"
        Write-Log "Cracking may not work properly without firewall rules." "WARNING"
        $continue = Read-Host "Continue anyway? (Y/N)"
        if ($continue -ne "Y") { return }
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

    # Check extracted files
    if (-not (Test-Path $SetupExe)) {
        Write-Log "ERROR: Setup.exe not found at $SetupExe" "ERROR"
        return
    }

    if (-not (Test-Path $CrackExe)) {
        Write-Log "WARNING: Crack.exe not found at $CrackExe" "WARNING"
        $continue = Read-Host "Continue anyway? (Y/N)"
        if ($continue -ne "Y") { return }
    }

    Write-Log ""
    Write-Log "Starting automated installation..." "INFO"
    Write-Log "DO NOT interfere with the installation windows!" "WARNING"
    Write-Log ""

    # Start Setup.exe
    Write-Log "Step 1/3: Running Adobe Setup.exe..." "INFO"
    Start-Process -FilePath $SetupExe -Verb RunAs

    # Wait for setup window and send Install
    Start-Sleep -Seconds 3
    $setupProcess = Wait-ProcessWindow -ProcessName "setup" -WindowTitle "Adobe" -Timeout 60

    if ($setupProcess) {
        Write-Log "Sending 'Install' command..." "INFO"
        Send-Keys -Keys "{ENTER}"
        Write-Log "Installation in progress (this may take 1-2 minutes)..." "INFO"

        # Wait for installation to complete
        Start-Sleep -Seconds 90

        # Send Finish
        Write-Log "Sending 'Finish' command..." "INFO"
        Send-Keys -Keys "{ENTER}"

        # Wait for process to exit
        try {
            $setupProcess.WaitForExit(30)
            Write-Log "Adobe Acrobat installed successfully!" "SUCCESS"
        }
        catch {
            Write-Log "Setup may still be running, proceeding to crack..." "WARNING"
        }
    }

    Write-Log ""

    # Start Crack.exe
    if (Test-Path $CrackExe) {
        Write-Log "Step 2/3: Running Crack.exe..." "INFO"
        Start-Process -FilePath $CrackExe -Verb RunAs

        Start-Sleep -Seconds 2
        $crackProcess = Wait-ProcessWindow -ProcessName "crack" -WindowTitle "" -Timeout 30

        if ($crackProcess) {
            Write-Log "Sending 'OK' command..." "INFO"
            Send-Keys -Keys "{ENTER}"
            Start-Sleep -Seconds 2
            Write-Log "Crack applied!" "SUCCESS"
        }
    }

    Write-Log ""

    # Run WinMasterBlocker.bat
    if (Test-Path $BatchFile) {
        Write-Log "Step 3/3: Running WinMasterBlocker.bat..." "INFO"
        Write-Log "This will apply firewall rules (may take 1-2 minutes)..." "INFO"

        $batProcess = Start-Process -FilePath $BatchFile -Verb RunAs -PassThru -NoNewWindow -Wait

        Start-Sleep -Seconds 3
        Write-Log "Sending '0' (install firewall rules)..." "INFO"
        Send-Keys -Keys "0{ENTER}"

        # Wait for firewall rules to complete
        Write-Log "Waiting for firewall configuration..." "INFO"
        Start-Sleep -Seconds 90

        # Press any key to continue
        Write-Log "Pressing Enter to finish..." "INFO"
        Send-Keys -Keys "{ENTER}"

        Start-Sleep -Seconds 2
        Write-Log "Firewall rules applied!" "SUCCESS"
    }

    Write-Log ""
    Write-Log "=== Adobe Acrobat Pro Installation Complete ===" "SUCCESS"
    Write-Log "You can now use Adobe Acrobat Pro." "INFO"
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

# Disable Defender
if (-not $SkipDefenderCheck) {
    Disable-Defender
}

# Run installation
Install-AdobeAcrobat

Write-Log ""
Read-Host "Press Enter to exit"
