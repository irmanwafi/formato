# Post-Installation Scripts

Semi-automated Adobe Acrobat Pro & MS Office activation.

---

## Adobe Acrobat Pro

**Prep:** Copy `adobe.zip` → `C:\pc-install\` | Disable Windows Defender Real-time manually

**Run:** `adobe-automation.bat` → Right-click **Run as administrator**

**Flow (manual clicks required):**
1. Auto-extracts adobe.zip → `C:\pc-install\adobe\`
2. Setup.exe opens → **Click Install → Finish → Type Y**
3. crack.exe opens → **Click OK → Type Y**
4. WinMasterBlocker.bat opens → **Run manually → Type Y → Done**

**Requirements:** Admin | adobe.zip at C:\pc-install\ | Defender disabled | Manual button clicks

---

## MS Office Activation

**Use AFTER installing Office**

**Run (PowerShell as Admin):**
```powershell
irm https://get.activated.win | iex
```
Follow on-screen menu. Requires internet.

---

## Structure

```
C:\pc-install\
├── adobe.zip                          # Source: Setup.exe, crack.exe, WinMasterBlocker.bat
└── script-post-installation/
    ├── adobe-automation.bat           # Launcher (run this)
    └── office-activate.txt            # Cmd reference
```
