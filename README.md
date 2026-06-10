# FORMATO

> Fully Automated Windows 11 Installation with Zero Interaction

FORMATO creates a completely hands-off Windows 11 installation. Plug in the USB, select the ISO, and walk away. No prompts, no clicks, no waiting.

## What It Does

- ✅ **Zero interaction** - Complete automation from USB to desktop
- ✅ **Disk 0 only** - Safely formats only the boot drive, other drives untouched
- ✅ **Local admin** - Creates `lit` account with no password, auto-login enabled
- ✅ **OOBE bypass** - Skips all setup screens (EULA, network, account, privacy)
- ✅ **Malaysia region** - English (US), UTC+8 Kuala Lumpur timezone
- ✅ **Debloat included** - Powered by memstechtips' UnattendedWinstall

## Quick Start

```bash
# 1. Place autounattend.xml in ISO root or USB boot media
# 2. Boot via Ventoy, select Windows 11 ISO
# 3. Walk away. Come back to desktop.
```

## Safety

| Target | Action |
|--------|--------|
| **Disk 0** | Wiped & Windows installed |
| **Disk 1+** | Left untouched, data safe |

## Structure

```
formato/
├── xml-custom/          # Modified autounattend.xml (working version)
├── prompt-example/      # Prompts for AI-assisted XML generation
│   ├── prompt-1.md      # Original prompt
│   └── prompt-2.md      # Refined prompt with disk fixes
└── README.md            # This file
```

## Requirements

- Windows 11 Pro ISO
- UEFI system with GPT disk
- 2GB+ RAM (bypasses minimum requirements)
- Ventoy or bootable USB

## Credits

- **Base XML** - [memstechtips/UnattendedWinstall](https://github.com/memstechtips/UnattendedWinstall)
- **Debloat & Privacy** - Preserved from original project

---

**Note:** First boot takes 10-15 minutes for optimizations to complete.
