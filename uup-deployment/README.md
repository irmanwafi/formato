# uupdump.net Blueprint

## Tools

**Flow:** `UUP Dump → Ventoy → VentoyPlugson → XML → Winget` (saves 25-45 min/deployment)

---

## USB Structure

```
USB Drive (Ventoy)
├── ISO/
│   └── Windows/
│       └── windows11.iso
├── Templates/
│   └── autounattend.xml
└── (Ventoy system files)
```

**Critical:** ISO in `/ISO/Windows/` | XML in `/Templates/` | Filename exactly `autounattend.xml`

---

## Deployment Steps

### Phase 1: Get ISO
1. [uupdump.net](https://uupdump.net) → Windows 11 → Language → **Latest Release Preview**
2. Select **Download and convert to ISO**
3. **Deselect** "ESD only", tick everything else
4. **Create Download Package** → Extract zip → Run `uup_download_windows.cmd`
5. Wait 30-60 min, ISO appears when done

### Phase 2: Prepare USB
1. Download [Ventoy](https://ventoy.net) → Run `Ventoy2Disk.exe` → Select USB → Install
2. On USB: Create `/ISO/Windows/` and `/Templates/` folders
3. Copy ISO → `/ISO/Windows/` | Copy `autounattend.xml` → `/Templates/`

### Phase 3: Configure Plugin
1. Run `VentoyPlugson.exe` (opens browser)
2. **Auto Install Plugin** → **Add**
3. Parent: `/ISO/Windows/` (e.g., `F:\ISO\Windows`)
4. Template: `/Templates/autounattend.xml`
5. **OK** → Close

### Phase 4: Deploy
1. Plug USB → Boot (F2/F12) → Set USB first boot
2. If fails: Disable Secure Boot → Save & Exit
3. Ventoy menu → Select Windows ISO → Select `autounattend.xml`

### Phase 5: Post Install
1. Boots as **FMT** user (Admin, no password)
2. Run Winget script → Windows Update → Rename PC (if needed) → Done

---

## XML Settings

| Setting | Value |
|---------|-------|
| Username | **FMT** (Admin, no password) |
| Computer Name | **FORMATO** |
| Timezone | Kuala Lumpur (UTC+8) |
| Region | Malaysia |
| Target Disk | **Disk 0** — wipes everything |
| OOBE | Fully skipped (no Microsoft account) |
| Language | English (US) |

**⚠️ Safety Checks (before every deployment):**
- [ ] Verify Disk 0 = internal drive (BIOS/Disk Management)
- [ ] Unplug all external drives
- [ ] Confirm data on Disk 0 can be destroyed
- [ ] For multi-disk systems: verify which is Disk 0

**Per-Client Changes (in XML):** `<ComputerName>` | `<Password>` | `<DiskID>` | `<TimeZone>`