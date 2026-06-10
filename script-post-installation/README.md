# Post-Installation Automation Scripts

Automated installation scripts for Adobe Acrobat Pro and Microsoft Office.

## How to Use

### Adobe Acrobat Pro

**Before running:**
1. Plug in your USB drive
2. Copy `adobe.zip` to `C:\pc-install\`
3. Copy `WinMasterBlocker.bat` to `C:\pc-install\`

**To run:**
- Double-click `adobe-automation.bat`
- Right-click → **Run as administrator**

**What happens:**
1. Windows Defender is disabled
2. Adobe.zip is extracted to `C:\pc-install\adobe\`
3. Adobe Setup.exe runs automatically (clicks Install → Finish)
4. Crack.exe runs automatically (clicks OK)
5. WinMasterBlocker.bat runs automatically (inputs "0", waits, presses Enter)
6. Done!

**Requirements:**
- Administrator privileges
- Files copied to `C:\pc-install\` before running
- 2-3 minutes for completion

## File Structure

```
script-post-installation/
├── adobe-automation.ps1      # PowerShell automation script
├── adobe-automation.bat      # Launcher (run this as admin)
└── README.md                 # This file
```

## Notes

- **DO NOT** interfere with the installation windows while script is running
- The script uses SendKeys to automate GUI clicks
- Timing may need adjustment based on your system speed
- Windows Defender must be disabled for crack to work

## Troubleshooting

**Script fails at extraction:**
- Ensure `adobe.zip` is at `C:\pc-install\adobe.zip`

**Setup.exe window not detected:**
- Wait time may need adjustment (line 150: `$Timeout = 60`)

**Installation takes longer than expected:**
- Increase wait time (line 169: `Start-Sleep -Seconds 90`)

**Crack doesn't apply:**
- Ensure `Crack.exe` exists in extracted folder
- Check crack window title matches (line 179)

## Coming Soon

- Microsoft Office automation
