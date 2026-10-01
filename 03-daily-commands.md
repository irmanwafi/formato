# 03 — Daily Commands

One command = one block = one click to copy.
Where: **[U]** = Ubuntu (WSL) · **[P]** = PowerShell · **[PA]** = PowerShell Admin

---

## DAILY — dev flow [U]

Just type — all aliased in `~/.bashrc`. Works inside any repo folder.

**sync before start**
```bash
gpl
```

**status + branch**
```bash
gs
```

**last 20 commits**
```bash
gl
```

**what changed**
```bash
gd
```

**stage everything**
```bash
ga
```

**commit**
```bash
gc "msg"
```

**stage + commit + push (the ship button)**
```bash
gp "msg"
```

**install deps (fresh clone)**
```bash
ni
```

**dev server**
```bash
nrd
```

**build**
```bash
nrb
```

**test**
```bash
nt
```

**AI — claude / opencode**
```bash
cc
```
```bash
oc
```

---

## DAILY — GitHub + GitLab [U]

**auth check — both at once**
```bash
gh auth status; glab auth status
```

**clone**
```bash
gh repo clone irmanwafi/REPO
```
```bash
glab repo clone irmanwafi/REPO
```

> Plain HTTPS works on both hosts — `gh` owns github.com, `glab` owns gitlab.com. No SSH keys.

**re-login — GitHub (browser flow)**
```bash
gh auth login && gh auth setup-git
```

**re-login — GitLab (browser flow)**
```bash
glab auth login && glab auth setup-git
```

### GitHub — `gh` (inside a repo)

**create PR**
```bash
gh pr create
```

**list PRs**
```bash
gh pr list
```

**checkout a PR branch**
```bash
gh pr checkout 12
```

**merge PR #12**
```bash
gh pr merge 12
```

**issues**
```bash
gh issue list
```
```bash
gh issue create
```

**CI checks on this branch**
```bash
gh pr checks
```

**open repo in browser**
```bash
gh browse
```

### GitLab — `glab` (inside a repo)

Same as `gh` with `pr` renamed to `mr`.

**create MR**
```bash
glab mr create
```

**list MRs**
```bash
glab mr list
```

**checkout MR branch**
```bash
glab mr checkout 12
```

**merge MR #12**
```bash
glab mr merge 12
```

**issues**
```bash
glab issue list
```
```bash
glab issue create
```

**pipeline for current branch**
```bash
glab ci status
```

**open repo in browser**
```bash
glab browse
```

---

## WEEKLY — Windows [P]

**update every app — the big one**
```powershell
winget source update; winget upgrade --all --silent --accept-package-agreements --accept-source-agreements
```

**or one at a time**
```powershell
winget source update
```
```powershell
winget upgrade --all --silent --accept-package-agreements --accept-source-agreements
```

> Hangs on an app? Close it, re-run. Stragglers: `winget upgrade`, then paste the shown line by hand.

**Defender health**
```powershell
Get-MpComputerStatus | select RealTimeProtectionEnabled,AntivirusSignatureLastUpdated
```

**quick scan**
```powershell
Start-MpScan -ScanType QuickScan
```

**OS updates** → Settings → Windows Update → install everything → reboot if asked. (winget only covers apps.)

---

## WEEKLY — WSL

**patch the box [U]**
```bash
sudo apt update && sudo apt -y upgrade && sudo apt -y autoremove && sudo apt -y autoclean
```

**tools to latest [U]**
```bash
fnm install --lts; fnm default lts-latest; fnm use lts-latest; corepack prepare pnpm@latest --activate; uv self update; claude update; opencode upgrade
```

> A red line here is fine — run that one alone, read, move on.

**auth still alive [U]**
```bash
gh auth status; glab auth status
```

**WSL itself [P]**
```powershell
wsl --update
```

**done for the day — always run last [P]**
```powershell
wsl --shutdown
```

> Kills every Ubuntu window.

---

## MONTHLY — deep clean

**system file health, 15-30 min [PA]**
```powershell
Dism /Online /Cleanup-Image /StartComponentCleanup
```
```powershell
sfc /scannow
```

**purge temp [P]**
```powershell
Remove-Item "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue
```

**disk free [P]**
```powershell
Get-PSDrive C | % { "{0:N0} GB free" -f ($_.Free/1GB) }
```

**trim the WSL virtual disk [U]**
```bash
sudo fstrim /
```
```bash
df -h /
```

**delete merged branches (inside a repo) [U]**
```bash
git branch --merged | grep -v '\*' | xargs -r git branch -d
```

---

## FIX — triage

**internet weird [P]**
```powershell
ipconfig /flushdns
```

**PC acting up [PA]**
```powershell
sfc /scannow
```

**WSL frozen [P]**
```powershell
wsl --shutdown
```

**disk full [P]**
```powershell
Get-PSDrive C | % { "{0:N0} GB free" -f ($_.Free/1GB) }
```

**disk full [U]**
```bash
df -h /
```

**virus worry [P] — overnight**
```powershell
Start-MpScan -ScanType FullScan
```

**still broken** → reboot → re-run the weekly blocks.

---

## Golden rules

1. Patch Friday.
2. Reboot after updates.
3. `wsl --shutdown` when done.
4. Trim monthly.
5. If it scares you, it goes in git first.
