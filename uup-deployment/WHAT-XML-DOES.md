# What autounattend.xml Does

---

## What It Replaces

Normally you click through: language, region, keyboard, license, disk, account, privacy settings...

**XML does all this automatically.**

---

## Our Settings

| Setting | Value |
|---------|-------|
| Username | **FMT** (Admin, no password) |
| Computer Name | **FORMATO** |
| Timezone | Kuala Lumpur (UTC+8) |
| Region | Malaysia |
| Target Disk | **Disk 0** — wipes everything |
| OOBE | Fully skipped (no Microsoft account) |
| Language | English (default) |

---

## Safety Checks — Before Every Deployment

**⚠️ The disk wipe is irreversible.**

1. [ ] Verify Disk 0 is the internal drive (check BIOS/Disk Management)
2. [ ] Unplug all external drives
3. [ ] Confirm all data on target disk can be destroyed
4. [ ] If machine has multiple disks, verify which is Disk 0

---

## What Changes Per Client

| Change | Where in XML |
|--------|--------------|
| Computer name | `<ComputerName>` |
| Password | `<Password>` (or set manually post-install) |
| Target disk | `<DiskID>` (default: 0) |
| Timezone | `<TimeZone>` |

---

## Troubleshooting

| Problem | Fix |
|---------|-----|
| Wrong disk wiped | STOP immediately, verify disk layout, fix XML |
| Manual setup runs | XML not linked, re-run VentoyPlugson |
| No auto-login | Check `<AutoLogon>` and username in XML |
| Computer name wrong | Check `<ComputerName>` in XML |
