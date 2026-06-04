# USB Folder Structure

---

## Layout

```
USB Drive (Ventoy)
├── ISO/
│   └── Windows/
│       └── windows11.iso
├── Templates/
│   └── autounattend.xml
└── (Ventoy system files — do not touch)
```

---

## What Each Does

| Folder | Purpose |
|--------|---------|
| `/ISO/Windows/` | Stores ISO file |
| `/Templates/` | Stores XML file |

---

## Setup

1. Install Ventoy on USB
2. Create `/ISO/Windows/` folder
3. Create `/Templates/` folder
4. Copy ISO → `/ISO/Windows/`
5. Copy XML → `/Templates/`
6. Run VentoyPlugson → link paths
7. Done

---

## What Breaks If Wrong

| Mistake | Result |
|---------|--------|
| ISO in root (not in `/ISO/Windows/`) | Ventoy won't find it |
| XML in wrong folder | Won't load during setup |
| Typo in folder names | Paths don't match, automation fails |

---

## Verification

Before deploying:

- [ ] ISO in `/ISO/Windows/`
- [ ] XML in `/Templates/`
- [ ] Filename is exactly `autounattend.xml`
- [ ] VentoyPlugson shows correct paths
