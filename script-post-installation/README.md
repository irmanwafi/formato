# Post-Installation Automation Scripts

Semi-automated installation scripts for Adobe Acrobat Pro and Microsoft Office.

## How to Use

### Adobe Acrobat Pro

**Before running:**
1. Plug in your USB drive
2. Copy `adobe.zip` to `C:\pc-install\`
3. **Disable Windows Defender Real-time protection manually**

**To run:**
- Double-click `adobe-automation.bat`
- Right-click → **Run as administrator**

**What happens:**
1. Adobe.zip is extracted to `C:\pc-install\adobe\`
2. Adobe Setup.exe opens → **You click Install → wait → click Finish**
3. Type 'Y' to continue
4. crack.exe opens → **You click OK**
5. Type 'Y' to continue
6. WinMasterBlocker.bat opens → **You run it manually**
7. Type 'Y' to finish
8. Done!

**Requirements:**
- Administrator privileges
- adobe.zip copied to `C:\pc-install\` before running
- Windows Defender disabled manually before running
- Manual clicking for each step (Install, Finish, OK, etc.)

### MS Office Activation

**When to use:**
- Run this AFTER installing MS Office

**To run:**
1. Open PowerShell as Administrator
2. Copy this command: `irm https://get.activated.win | iex`
3. Paste and press Enter
4. Follow the on-screen menu

**Or:** See `office-activate.txt` for instructions

**Requirements:**
- Administrator privileges
- **Internet connection required**
- MS Office already installed

## File Structure

```
C:\pc-install\
├── adobe.zip                 # Contains: Setup.exe, crack.exe, WinMasterBlocker.bat
└── script-post-installation/
    ├── adobe-automation.ps1   # Adobe automation script
    ├── adobe-automation.bat   # Adobe launcher (run as admin)
    ├── office-activate.txt    # Office activation command
    └── README.md             # This file
```

## Notes

### Adobe Acrobat
- The script opens each program automatically
- **You must manually click buttons** (Install, Finish, OK, etc.)
- Type 'Y' after completing each step to continue to the next
- **Windows Defender Real-time protection must be disabled manually before running**
- adobe.zip contains all required files: Setup.exe, crack.exe, WinMasterBlocker.bat
- **Verify WinMasterBlocker actually applied firewall rules** (check Windows Firewall)

### MS Office Activation
- Copy command from `office-activate.txt`
- **Internet connection is required** - downloads activation script online
- Supports Office 2016, 2019, 2021, and 365

## Troubleshooting

### Adobe

**Script fails at extraction:**
- Ensure `adobe.zip` is at `C:\pc-install\adobe.zip`

**Setup.exe doesn't open:**
- Ensure adobe.zip contains Setup.exe in the root
- Check Administrator privileges

**Crack or WinMasterBlocker not found:**
- Ensure adobe.zip contains crack.exe and WinMasterBlocker.bat
- Re-extract adobe.zip manually to verify contents

**WinMasterBlocker says "successful" but firewall rules not applied:**
- Run WinMasterBlocker.bat manually as Administrator
- Verify rules in Windows Firewall with Advanced Security
- Check for error messages in WinMasterBlocker output

### MS Office Activation

**Activation fails:**
- Ensure MS Office is actually installed
- Check internet connection
- Run PowerShell as Administrator
- Try again with stable internet connection
