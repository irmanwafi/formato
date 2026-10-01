# 01 — USB + Windows Install (zero-interaction)

Build the boot USB on any working PC → boot target PC → walk away →
Windows installs itself. Then continue with `02-pc-setup`.

**Flow:** `UUP Dump (ISO) → Ventoy → VentoyPlugson → Boot → auto-install`

---

## 0. Files in this folder

| File | What it is |
| :--- | :--- |
| `01-usb-windows-install.md` | this checklist |
| `autounattend.xml` | the answer file — copy to USB in step 2.3 |

---

## 1. Get the ISO (30-60 min)

1. [uupdump.net](https://uupdump.net) → Windows 11 → Language → **Latest Release Preview**
2. Select **Download and convert to ISO**
3. **Deselect** "ESD only", tick everything else
4. **Create Download Package** → Extract zip → Run `uup_download_windows.cmd`
5. Wait → ISO appears when done (e.g. `windows11.iso`)

Place manually before running: USB `\ISO\Windows\windows11.iso`
(not in git — download via the steps above / backup separately)

## 2. Prepare the USB

1. Download [Ventoy](https://ventoy.net) → Run `Ventoy2Disk.exe` → Select USB → Install
2. On USB, create exactly this structure:

   ```
   USB Drive (Ventoy)
   ├── ISO\
   │   └── Windows\
   │       └── windows11.iso
   ├── Templates\
   │   └── autounattend.xml      <- copy from THIS folder
   └── (Ventoy system files)
   ```

3. **Critical:** ISO in `\ISO\Windows\` | XML in `\Templates\` |
   filename exactly `autounattend.xml`

## 3. Configure the Ventoy plugin

1. Run `VentoyPlugson.exe` (opens browser)
2. **Auto Install Plugin** → **Add**
3. Parent: `/ISO/Windows/` (e.g. `F:\ISO\Windows`)
4. Template: `/Templates/autounattend.xml`
5. **OK** → Close

## 4. Deploy

1. Plug USB → Boot (F2/F12) → Set USB first boot
2. If fails: Disable Secure Boot → Save & Exit
3. Ventoy menu → Select Windows ISO → Select `autounattend.xml`
4. Walk away — no clicks, no prompts. Desktop loads on its own.

⚠️ **Safety checks (before every deployment):**
- [ ] Verify Disk 0 = internal drive (BIOS/Disk Management)
- [ ] Unplug all external drives
- [ ] Confirm data on Disk 0 can be destroyed — **Disk 0 is wiped**
- [ ] Multi-disk system? Verify which one is Disk 0

## 5. Windows settings baked into `autounattend.xml`

| Setting | Value |
| :--- | :--- |
| Username | **lit** (Admin, no password) |
| AutoLogon | enabled |
| Computer Name | **FORMATO** |
| Timezone | Singapore Standard Time (UTC+8) |
| Region | Malaysia (`en-MY`) |
| Language | English (US) |
| Target Disk | **Disk 0** — wipes everything |
| OOBE | fully skipped (local account, no Microsoft account) |
| Debloat | Winhance scripts embedded (bloat/Edge/OneDrive removal) |

**Per-client changes (edit `autounattend.xml`):**
`<ComputerName>` | `<Name>`/`<Username>` | `<DiskID>` | `<TimeZone>`

---

Next → `../02-pc-setup/02-pc-setup.md`
