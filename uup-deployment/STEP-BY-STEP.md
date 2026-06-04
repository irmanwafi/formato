# Full Deployment Steps

---

## Phase 1: Get ISO

1. Go to [uupdump.net](https://uupdump.net)
2. Select: Windows 11 → Your language → **Latest Release Preview**
3. Choose **Download and convert to ISO**
4. **Deselect** "ESD only", tick everything else
5. Click **Create Download Package**
6. Extract zip, run `uup_download_windows.cmd`
7. Wait 30-60 min, ISO appears when done

---

## Phase 2: Prepare USB

1. Download [Ventoy](https://ventoy.net)
2. Run `Ventoy2Disk.exe` → Select USB → Install
3. On USB, create folders: `/ISO/Windows/` and `/Templates/`
4. Copy ISO to `/ISO/Windows/`
5. Copy `autounattend.xml` to `/Templates/`

---

## Phase 3: Configure Plugin

1. Run `VentoyPlugson.exe` (opens browser)
2. Click **Auto Install Plugin** → **Add**
3. Parent: Select `/ISO/Windows/` folder (e.g., `F:\ISO\Windows`)
4. Template: Select `/Templates/autounattend.xml`
5. Click **OK** → Close

---

## Phase 4: Deploy

1. Plug USB into target laptop
2. Boot → Press F2/F12 → Enter BIOS
3. Set USB as first boot
4. If fails: Disable Secure Boot → Save & Exit
5. Select Windows ISO in Ventoy menu
6. Select `autounattend.xml`
7. Walk away (20-40 min)

---

## Phase 5: Post Install

1. Machine boots as **FMT** user
2. Run Winget script (install apps)
3. Windows Update → Install all
4. Rename PC (if client needs)
5. Set password (if client needs)
6. Done

---

## Troubleshooting

| Problem | Fix |
|---------|-----|
| Ventoy won't boot | Disable Secure Boot, try different USB port |
| Asks for product key | XML not linked — re-run Phase 3 |
| Wrong disk wiped | Stop immediately, verify Disk 0, check XML |
| Manual setup runs | XML path wrong in VentoyPlugson, reconfigure |
