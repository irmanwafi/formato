02-PC-SETUP - FULL PC SETUP, ONE FILE  (run AFTER Windows is installed,
                                       see 01-usb-windows-install first)
=======================================

Work top to bottom. Every block pastes as-is.
This playbook lives at C:\02-pc-setup.
(Copy this whole 02-pc-setup folder to C:\ before starting.)

This folder = 3 things:
  02-pc-setup.md                  <- this file, the whole setup
  adobe-office\                   <- installer payloads, do not
                                     delete anything inside
  images\terminal-bg.jpg          <- terminal background

MANUAL FILES - place before [4/5], not in git, download/backup separately:
  Place manually before running: C:\02-pc-setup\adobe-office\adobe.zip
  Place manually before running: C:\02-pc-setup\adobe-office\02-office-install.rar

Window tags:
  [GUI]      you click, no typing
  [PS]       PowerShell (normal)
  [PS ADMIN] PowerShell as Administrator
  [TERMINAL] the new Windows Terminal
  [UBUNTU]   the Ubuntu WSL window


################################################################
#  [1/5]  PREREQUISITES                                        #
################################################################

[GUI]  Settings -> Windows Update -> install everything ->
       reboot -> check again. Repeat until "You're up to date".

[PS]   paste - winget ready:
```
winget --version; winget source update
```
(no version? Microsoft Store -> install "App Installer" ->
 close + reopen PowerShell -> paste again)


################################################################
#  [2/5]  TERMINAL                                             #
################################################################

[PS]   paste - install the 4 tools:
```
winget install --id Microsoft.WindowsTerminal --exact --source winget
winget install --id DEVCOM.JetBrainsMonoNerdFont --exact --source winget
winget install --id Microsoft.PowerShell --exact --source winget
winget install --id JanDeDobbeleer.OhMyPosh --exact --source winget
```

[GUI]  open Terminal once from Start -> close it.
       (creates settings.json for the next block)

[PS]   paste - THE TERMINAL SETUP, one shot.
       backup -> theme -> SynthPink -> defaults -> PowerShell 7
       profile -> execution policy. All local, no download needed.
       Do not stop halfway.
```
# ============================================================
# Windows Terminal + PowerShell 7 + Oh My Posh
# SynthPink theme + JetBrainsMono Nerd Font + background
# ============================================================

$ErrorActionPreference = "Stop"

Write-Host "`n=== Windows Terminal Setup ===" -ForegroundColor Cyan

# ------------------------------------------------------------
# 0. Locate this repo (theme + background image live here)
# ------------------------------------------------------------

$root = $null

foreach ($c in @("C:\02-pc-setup", "C:\formato\02-pc-setup")) {
    if (Test-Path "$c\images\terminal-bg.jpg") { $root = $c; break }
}

if (!$root) {
    Write-Host "Repo folder not found (looked for images\terminal-bg.jpg)." -ForegroundColor Red
    Write-Host "Expected the repo at C:\02-pc-setup or C:\formato\02-pc-setup"
    exit 1
}

Write-Host "Repo root: $root"

# ------------------------------------------------------------
# 1. Windows Terminal settings
# ------------------------------------------------------------

$p = "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json"

if (!(Test-Path $p)) {
    Write-Host "Windows Terminal settings.json not found:" -ForegroundColor Red
    Write-Host $p
    exit 1
}

# Backup
$backup = "$p.backup-$(Get-Date -Format yyyyMMdd-HHmmss)"
Copy-Item $p $backup -Force

Write-Host "Backup created:" -ForegroundColor Green
Write-Host $backup

# Load JSON
$j = Get-Content $p -Raw | ConvertFrom-Json

# ------------------------------------------------------------
# 2. Oh My Posh theme
# ------------------------------------------------------------

$o = "$HOME\.config\oh-my-posh"

New-Item -ItemType Directory $o -Force | Out-Null

$theme = "$o\synthwave.omp.json"

# vendored in this repo - the theme was removed from the
# oh-my-posh upstream repo, so do NOT download it.
Copy-Item "$root\files\synthwave.omp.json" $theme -Force

Write-Host "Oh My Posh theme installed." -ForegroundColor Green

# ------------------------------------------------------------
# 3. Create SynthPink color scheme
# ------------------------------------------------------------

$s = [ordered]@{
    name = "SynthPink"
    background = "#000000"
    foreground = "#ffd6f2"
    cursorColor = "#ff2d95"
    selectionBackground = "#6e1b47"

    black = "#1a1023"
    red = "#ff4d6d"
    green = "#3dffb5"
    yellow = "#ffb86c"
    blue = "#7a9bff"
    purple = "#b96bff"
    cyan = "#4ff2f8"
    white = "#ffd6f2"

    brightBlack = "#5a3d6e"
    brightRed = "#ff7a94"
    brightGreen = "#7dffc9"
    brightYellow = "#ffd0a3"
    brightBlue = "#a3bdff"
    brightPurple = "#d18fff"
    brightCyan = "#8ef7fa"
    brightWhite = "#ffffff"
}

# Remove old SynthPink if it exists
$j.schemes = @(
    @($j.schemes | Where-Object { $_.name -ne "SynthPink" })
    [pscustomobject]$s
)

# ------------------------------------------------------------
# 4. Create profiles.defaults if missing
# ------------------------------------------------------------

if ($null -eq $j.profiles) {
    $j | Add-Member -MemberType NoteProperty -Name "profiles" -Value ([pscustomobject]@{})
}

if ($null -eq $j.profiles.defaults) {
    $j.profiles | Add-Member `
        -MemberType NoteProperty `
        -Name "defaults" `
        -Value ([pscustomobject]@{})
}

$d = $j.profiles.defaults

# ------------------------------------------------------------
# 5. Terminal defaults
# ------------------------------------------------------------

$d | Add-Member -MemberType NoteProperty -Name "colorScheme" -Value "SynthPink" -Force

$d | Add-Member `
    -MemberType NoteProperty `
    -Name "font" `
    -Value ([pscustomobject]@{
        face = "JetBrainsMono Nerd Font"
        size = 10
    }) `
    -Force

$d | Add-Member -MemberType NoteProperty -Name "opacity" -Value 75 -Force

$d | Add-Member -MemberType NoteProperty -Name "useAcrylic" -Value $true -Force

$d | Add-Member -MemberType NoteProperty -Name "cursorShape" -Value "bar" -Force

$d | Add-Member -MemberType NoteProperty -Name "padding" -Value "12" -Force

$d | Add-Member `
    -MemberType NoteProperty `
    -Name "backgroundImage" `
    -Value "$root\images\terminal-bg.jpg" `
    -Force

$d | Add-Member `
    -MemberType NoteProperty `
    -Name "backgroundImageOpacity" `
    -Value 0.15 `
    -Force

$d | Add-Member `
    -MemberType NoteProperty `
    -Name "backgroundImageStretchMode" `
    -Value "uniformToFill" `
    -Force

$d | Add-Member `
    -MemberType NoteProperty `
    -Name "backgroundImageAlignment" `
    -Value "right" `
    -Force

# ------------------------------------------------------------
# 6. Set PowerShell 7 as default profile
# ------------------------------------------------------------

$j | Add-Member `
    -MemberType NoteProperty `
    -Name "defaultProfile" `
    -Value "{574e775e-4f2a-5b96-ac1e-a2962a402336}" `
    -Force

# ------------------------------------------------------------
# 7. Write settings.json
# ------------------------------------------------------------

$json = $j | ConvertTo-Json -Depth 32

[IO.File]::WriteAllText(
    $p,
    $json,
    (New-Object Text.UTF8Encoding($false))
)

Write-Host "Windows Terminal settings updated." -ForegroundColor Green

# ------------------------------------------------------------
# 8. PowerShell 7 profile + Oh My Posh
# ------------------------------------------------------------

# winget installs pwsh machine-wide OR per-user - check both.
$pwsh = "$env:ProgramFiles\PowerShell\7\pwsh.exe"

if (!(Test-Path $pwsh)) {
    $pwsh = "$env:LOCALAPPDATA\Microsoft\WindowsApps\pwsh.exe"
}

if (Test-Path $pwsh) {

    & $pwsh -NoProfile -Command {

        if (!(Test-Path $PROFILE)) {
            New-Item -ItemType File -Path $PROFILE -Force | Out-Null
        }

        $line = 'oh-my-posh init pwsh --config "$HOME\.config\oh-my-posh\synthwave.omp.json" | Invoke-Expression'

        if (!(Select-String $PROFILE -Pattern "oh-my-posh init pwsh" -Quiet)) {
            Add-Content $PROFILE $line
        }

    }

    Write-Host "PowerShell 7 profile configured." -ForegroundColor Green

} else {

    Write-Host "PowerShell 7 not found." -ForegroundColor Yellow
}

# ------------------------------------------------------------
# 9. Execution Policy
# ------------------------------------------------------------

Set-ExecutionPolicy `
    -Scope CurrentUser `
    RemoteSigned `
    -Force

# ------------------------------------------------------------
# 10. Finish
# ------------------------------------------------------------

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host " SETUP COMPLETE" -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Restart Windows Terminal."
Write-Host ""

wsl --list --verbose
```
(the last line may print an error - WSL installs in [5/5]. normal.)

[GUI]  close ALL Terminal windows -> reopen Terminal.

[TERMINAL]  check - pink prompt + version:
```
pwsh --version
```


################################################################
#  [3/5]  APPS                                                 #
################################################################

[PS]   paste - core apps (already-installed ones are skipped,
       safe to re-run; WinRAR here is required for [4/5]):
```
winget install --id Google.Chrome --exact --source winget --silent --accept-package-agreements --accept-source-agreements
winget install --id Brave.Brave --exact --source winget --silent --accept-package-agreements --accept-source-agreements
winget install --id TGRMNSoftware.BulkRenameUtility --exact --source winget --silent --accept-package-agreements --accept-source-agreements
winget install --id Microsoft.VisualStudioCode --exact --source winget --silent --accept-package-agreements --accept-source-agreements
winget install --id Bitwarden.Bitwarden --exact --source winget --silent --accept-package-agreements --accept-source-agreements
winget install --id Obsidian.Obsidian --exact --source winget --silent --accept-package-agreements --accept-source-agreements
winget install --id 7zip.7zip --exact --source winget --silent --accept-package-agreements --accept-source-agreements
winget install --id RARLab.WinRAR --exact --source winget --silent --accept-package-agreements --accept-source-agreements
winget install --id Piriform.Speccy --exact --source winget --silent --accept-package-agreements --accept-source-agreements
winget install --id Google.GoogleDrive --exact --source winget --silent --accept-package-agreements --accept-source-agreements
winget install --id Tonec.InternetDownloadManager --exact --source winget --silent --accept-package-agreements --accept-source-agreements
winget install --id TradingView.TradingViewDesktop --exact --source winget --silent --accept-package-agreements --accept-source-agreements
winget install --id Microsoft.Teams --exact --source winget --silent --accept-package-agreements --accept-source-agreements
winget install --id VideoLAN.VLC --exact --source winget --silent --accept-package-agreements --accept-source-agreements
winget install --id DEVCOM.JetBrainsMonoNerdFont --exact --source winget --silent --accept-package-agreements --accept-source-agreements
winget install --id DuongDieuPhap.ImageGlass --exact --source winget --silent --accept-package-agreements --accept-source-agreements

```
(last line: already installed in [2/5] - winget skips it instantly)

[PS]   paste - gaming apps (optional, skip if not a gaming PC):
```
winget install --id Discord.Discord --exact --source winget --silent --accept-package-agreements --accept-source-agreements
winget install --id EpicGames.EpicGamesLauncher --exact --source winget --silent --accept-package-agreements --accept-source-agreements
winget install --id Valve.Steam --exact --source winget --silent --accept-package-agreements --accept-source-agreements
winget install --id Ubisoft.Connect --exact --source winget --silent --accept-package-agreements --accept-source-agreements
winget install --id Blizzard.BattleNet --exact --source winget --silent --accept-package-agreements --accept-source-agreements
winget install --id RiotGames.Valorant.AP --exact --source winget --silent --accept-package-agreements --accept-source-agreements
winget install --id ElectronicArts.EADesktop --exact --source winget --silent --accept-package-agreements --accept-source-agreements
```

[PS]   check:
```
winget list
```


################################################################
#  [4/5]  ADOBE + OFFICE                                       #
################################################################

[GUI]  Windows Security -> Virus & threat protection ->
       Manage settings -> Real-time protection: OFF

[GUI]  double-click C:\02-pc-setup\adobe-office\install-adobe.bat
       (needs adobe.zip placed next to it - see MANUAL FILES at top)
       -> accept UAC -> follow the stages:
         Setup.exe    -> Install -> wait -> Finish -> type Y
         crack.exe    -> OK -> type Y
         Blocker.bat  -> select 0 -> wait -> any key -> type 00
                         -> type Y
         winget list  -> type the Adobe Id shown (Enter = skip)

[GUI]  right-click C:\02-pc-setup\adobe-office\02-office-install.rar
       (not in git - see MANUAL FILES at top)
       -> Extract Here -> open extracted folder -> run the Office
       installer -> wait

[PS ADMIN]  paste - activate Office (internet needed):
```
irm https://get.activated.win | iex
```

[GUI]  Real-time protection back ON.

[PS]   check - firewall count + Adobe pin:
```
(Get-NetFirewallRule -DisplayName '*Adobe-block').Count; winget pin list
```
(pin missing? -> winget pin add --id Adobe.Acrobat.Pro --exact)

[PS ADMIN]  paste - fix Windows Lock (the Adobe stage can disable
            it, Win + L dead. This re-enables it):
```
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon" /v DisableLockWorkstation /t REG_DWORD /d 0 /f
shutdown /r /t 0
```
(reboots immediately - close your work first. after reboot ->
 Win + L locks the screen again)


################################################################
#  [5/5]  WSL                                                  #
################################################################

[PS ADMIN]  paste - install Ubuntu:
```
wsl --install -d Ubuntu-26.04
wsl --set-default-version 2
wsl --update
```
reboot if prompted -> Start -> Ubuntu-26.04 ->
create your UNIX username + password.
EVERY BLOCK BELOW PASTES INTO THE UBUNTU WINDOW.

[UBUNTU]  paste - base system:
```
sudo apt update && sudo apt -y full-upgrade
sudo apt -y install curl wget git unzip zip build-essential ca-certificates gnupg ripgrep fd-find jq htop
```

[UBUNTU]  paste - GitHub CLI (whole block as one):
```
sudo mkdir -p -m 755 /etc/apt/keyrings
curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo tee /etc/apt/keyrings/githubcli-archive-keyring.gpg > /dev/null
sudo chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
sudo apt update && sudo apt -y install gh
```

[UBUNTU]  paste - git identity + login
       (browser flow: GitHub.com -> HTTPS -> login with browser):
```
git config --global user.name  "irmanwafi"
git config --global user.email "irmandecode@gmail.com"
git config --global init.defaultBranch main
git config --global pull.rebase true
git config --global fetch.prune true
git config --global rebase.autoStash true
gh auth login
gh auth setup-git
```

[UBUNTU]  paste - GitLab CLI (glab) (whole block as one):
```
sudo apt update && sudo apt -y install glab
```

[UBUNTU]  paste - GitLab login
       (browser flow: GitLab.com -> HTTPS -> login with browser):
```
glab auth login
glab auth setup-git
```
(gh owns github.com, glab owns gitlab.com - each sets its own
 per-host credential helper, so HTTPS clone + push works on
 both, no SSH keys)

[UBUNTU]  paste - Node + pnpm:
```
curl -fsSL https://fnm.vercel.app/install | bash
export PATH="$HOME/.local/share/fnm:$PATH"
eval "$(fnm env)"
fnm install --lts
fnm default lts-latest
fnm use lts-latest
corepack enable
corepack prepare pnpm@latest --activate
```

[UBUNTU]  paste - Python via uv:
```
curl -LsSf https://astral.sh/uv/install.sh | sh
export PATH="$HOME/.local/bin:$PATH"
uv python install 3.12
```

[UBUNTU]  paste - AI CLIs:
```
curl -fsSL https://claude.ai/install.sh | bash
curl -fsSL https://opencode.ai/install | bash
```

[UBUNTU]  paste - aliases + env (whole block as one):
```
cat > ~/.bashrc <<'EOF'
# ============================================================
# Environment
# ============================================================

export PATH="$HOME/.local/bin:$HOME/.local/share/fnm:$HOME/.opencode/bin:$PATH"
eval "$(fnm env --use-on-cd)"


# ============================================================
# Git
# ============================================================

alias gs='git status -sb'
alias ga='git add -A'
alias gc='git commit -m'
alias gpl='git pull --rebase --autostash'
alias gl='git log --oneline --graph --decorate -20'
alias gd='git diff'
alias gco='git checkout'
alias gcb='git checkout -b'


# ============================================================
# GitHub + GitLab authentication
# ============================================================

ghglab() {
    echo "== GitHub =="
    gh auth status

    echo
    echo "== GitLab =="
    glab auth status
}


# ============================================================
# Ultimate Git workflow
# ============================================================

gp() {
    local msg="${1:-wip}"

    echo "== GitHub / GitLab Auth =="
    ghglab || return 1

    echo
    echo "== Status =="
    git status -sb || return 1

    echo
    echo "== Stage =="
    git add -A || return 1

    if git diff --cached --quiet; then
        echo "No changes to commit."
    else
        echo
        echo "== Commit: $msg =="
        git commit -m "$msg" || return 1
    fi

    echo
    echo "== Pull =="
    git pull --rebase --autostash || return 1

    echo
    echo "== Push =="
    git push origin || return 1

    echo
    echo "== Final Status =="
    git status -sb
}


# ============================================================
# pnpm
# ============================================================

alias ni='pnpm install'
alias nr='pnpm run'
alias nrd='pnpm run dev'
alias nrb='pnpm run build'
alias nt='pnpm test'


# ============================================================
# Python / uv
# ============================================================

alias py='uv run python'
alias pi='uv add'
alias ps='uv sync'


# ============================================================
# Claude Code
# ============================================================

cc() {
    claude "$@"
}

ccc() {
    claude --continue "$@"
}

ccr() {
    claude --resume "$@"
}

ccp() {
    claude --print "$@"
}


# ============================================================
# OpenCode
# ============================================================

oc() {
    opencode "$@"
}
EOF

source ~/.bashrc
```

[UBUNTU]  paste - verify everything:
```
echo "── git/gh/glab ──"; git --version && gh auth status && glab auth status
echo "── node ────"; node -v && pnpm -v && corepack --version
echo "── python ──"; uv --version && uv python list | head -3
echo "── ai clis ─"; claude --version; opencode --version
```


################################################################
#  DONE                                                        #
################################################################

Updated Windows, pink terminal, all apps, Adobe + Office
activated, Ubuntu dev box ready.

Daily:   ni   nrd   gs   gp "msg"   cc   oc
