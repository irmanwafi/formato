# FORMATO

Zero-interaction Windows 11 install: build USB → walk away → desktop → run PC setup.

## Steps (in order)

| Step | File | What |
| :--- | :--- | :--- |
| 1 | [01-usb-windows-install/01-usb-windows-install.md](01-usb-windows-install/01-usb-windows-install.md) | Build USB (ISO + `autounattend.xml`) → boot → Windows installs itself |
| 2 | [02-pc-setup/02-pc-setup.md](02-pc-setup/02-pc-setup.md) | Copy folder to `C:\` → terminal, apps, Adobe + Office, WSL |
| 3 | [03-daily-commands.md](03-daily-commands.md) | Daily / weekly / monthly maintenance |

`misc/` = reference only (base XMLs from memstechtips, prompt archive, Ventoy screenshots). Not a step.

## Manual files (not in git — download/backup separately)

| File | Place at (exact path) | Get it |
| :--- | :--- | :--- |
| `windows11.iso` | USB: `\ISO\Windows\windows11.iso` | Build from [uupdump.net](https://uupdump.net) — step 1.1 |
| `adobe.zip` (~1 GB) | `C:\02-pc-setup\adobe-office\adobe.zip` | Your own backup |
| `02-office-install.rar` (~5.1 GB) | `C:\02-pc-setup\adobe-office\02-office-install.rar` | Your own backup |

## Links

| Resource | Link |
|----------|------|
| UUP Dump (ISO download) | https://uupdump.net |
| Ventoy (USB boot) | https://ventoy.net |
| Office Activation | https://github.com/massgravel/microsoft-activation-scripts |
| WinMasterBlocker (Firewall) | https://github.com/ph33nx/WinMasterBlocker |
| Base XML | [memstechtips/UnattendedWinstall](https://github.com/memstechtips/UnattendedWinstall) |
