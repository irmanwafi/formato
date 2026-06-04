# FORMATO Deployment System

Automated Windows deployment. Boot from USB, walk away, done.

---

## Quick Checklist

1. [Download ISO](https://uupdump.net) → Run script → Get ISO file
2. [Install Ventoy](https://ventoy.net) on USB → Copy files
3. Configure plugin → Link XML to ISO
4. Boot target machine → Select ISO → Walk away
5. Run Winget → Windows Update → Done

---

## Tools

| Tool | Purpose |
|------|---------|
| [UUP Dump](https://uupdump.net) | Download Windows ISO |
| autounattend.xml | Auto-setup Windows (no clicking) |
| [Ventoy](https://ventoy.net) | Boot ISO from USB (multi-use) |
| VentoyPlugson | Link XML to ISO |
| Winget | Install apps automatically |

---

## What Never Changes

- USB folder structure
- Ventoy setup
- XML template
- FMT username
- Malaysia region/timezone
- Standard Winget apps

---

## What Changes Per Client

- Computer name (if requested)
- Client password (if needed)
- Extra apps (beyond standard)

---

## Files

- [STEP-BY-STEP.md](STEP-BY-STEP.md) — Full walkthrough
- [TOOLS-EXPLAINED.md](TOOLS-EXPLAINED.md) — Tool details
- [USB-STRUCTURE.md](USB-STRUCTURE.md) — USB layout
- [WHAT-XML-DOES.md](WHAT-XML-DOES.md) — XML settings
