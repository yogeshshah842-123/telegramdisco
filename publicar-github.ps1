# Publishes PahladTech TeleDisco to GitHub: code + README and, on the Releases page, the installer and the
# portable version with FIXED NAMES (PahladTech-TeleDisco-Instalador.exe / PahladTech-TeleDisco-Portatil.exe). That way the link
#   https://github.com/<account>/pahladtech-teledisco/releases/latest/download/PahladTech-TeleDisco-Instalador.exe
# always points to the newest version.
# Usage: run build.bat first, then:  .\publicar-github.ps1
param([string]$Repo = "pahladtech-teledisco")
$ErrorActionPreference = "Continue"   # gh writes warnings to stderr; PowerShell 5.1 would treat them as errors
Set-Location $PSScriptRoot

$Versao = (Get-Content package.json -Raw -Encoding UTF8 | ConvertFrom-Json).version
$inst = "dist\PahladTech-TeleDisco-$Versao-instalador.exe"
$port = "dist\PahladTech-TeleDisco-$Versao-portatil.exe"
if (-not (Test-Path $inst) -or -not (Test-Path $port)) { "Missing the .exe files for version $Versao in dist\ (run build.bat)"; exit 1 }

# safety: the app key and login data never go into the repository
$proibidos = git ls-files 2>$null | Select-String -Pattern 'chave-api\.dat$|TeleDisco-dados|config\.json$|registro\.log$'
if ($proibidos) { "STOPPED: sensitive file in git: $proibidos"; exit 1 }

gh auth status | Out-Null
$login = gh api user --jq .login
$id = gh api user --jq .id
"Account: $login  |  version $Versao"

if (-not (Test-Path ".git")) { git init -b main | Out-Null }
git config user.name "PahladTech"
git config user.email "$id+$login@users.noreply.github.com"   # private GitHub e-mail
git add -A
$proibidos = git diff --cached --name-only | Select-String -Pattern 'chave-api\.dat$|TeleDisco-dados|config\.json$|registro\.log$'
if ($proibidos) { "STOPPED: sensitive file in the commit: $proibidos"; exit 1 }
git diff --cached --quiet
if ($LASTEXITCODE -ne 0) { git commit -q -m "PahladTech TeleDisco $Versao" -m "Direct upload without cache on the C: disk, old cache cleanup, optional file encryption, sync schedule, choosable cache size and folder, more robust saved login and beta version notice." }

$desc = "Turn Telegram into an unlimited HD on Windows: drive in Explorer, QR Code login, folders that become private channels, sync and multiple PCs. Free and in English. Created by PahladTech."
$existe = gh repo view "$login/$Repo" --json name 2>$null
if (-not $existe) {
    gh repo create "$login/$Repo" --public --source . --remote origin --description $desc
} elseif (-not (git remote 2>$null | Select-String origin)) {
    git remote add origin "https://github.com/$login/$Repo.git"
}
git push -u origin main

gh repo edit "$login/$Repo" --add-topic telegram --add-topic windows --add-topic cloud-storage --add-topic virtual-drive --add-topic electron --add-topic rclone --add-topic winfsp --add-topic backup --add-topic pt-br

# copies with fixed names for the Release
$tmp = Join-Path $env:TEMP "teledisco-release"
New-Item -ItemType Directory -Force $tmp | Out-Null
$a1 = Join-Path $tmp "PahladTech-TeleDisco-Instalador.exe"; $a2 = Join-Path $tmp "PahladTech-TeleDisco-Portatil.exe"
Copy-Item $inst $a1 -Force
Copy-Item $port $a2 -Force

$notas = @"
## PahladTech TeleDisco $Versao (beta)

> [!WARNING]
> **Beta version: test with files you can afford to lose.** TeleDisco is still in testing and may have bugs nobody has found yet. **Only put in it what you would be brave enough to lose:** no family photos, personal documents or the only backup of something. Keep what matters somewhere else too.

Turn Telegram into an **unlimited HD** on Windows: a drive letter in File Explorer, with everything stored in a private channel of your own account.

**Downloads:**
- **PahladTech-TeleDisco-Instalador.exe:** installs with a shortcut, starts with Windows and also installs WinFsp.
- **PahladTech-TeleDisco-Portatil.exe:** runs without installing; keeps the data in the TeleDisco-dados folder next to the .exe.

Windows 10 and 11 (64 bits). Login by **QR Code** or phone, and the login stays saved.

**Highlights:** drive in Explorer with no size limit (large files split into parts), synchronization of Saved Messages, groups and channels organized by type, folders that become private channels (and channels created on the phone become folders), multiple computers with the same drive, icons and thumbnails preloaded in the background.

**What's new in ${Versao}:**
- **Direct upload (no more filling the C: disk):** when copying to the drive, the file goes straight to Telegram, with no temporary copy or cache on the disk. The copy moves at the real upload speed (it may take longer). If you prefer the fast copy, choose **Options › With disk cache**, with cache size and folder (even on another disk).
- **Automatic cleanup:** previous versions left forgotten old cache folders on the disk (in one of the tests, more than 40 GB). Now they are deleted automatically when the drive is mounted (except the ones with a pending upload).
- **Optional encryption:** in Options, each file is encrypted on your PC (AES-256) before going to Telegram. There only a scrambled file with a random name remains: nobody opens it, not even Telegram itself. It only opens through TeleDisco, with your account and your password. It comes turned off.
- **Sync schedule:** every 5 minutes up to once a day, or every day at the time you choose.
- **Loading cache with choosable size** (from off to 10 GB).
- **Saved login even more resilient:** backup of the configuration and the login is not lost if Windows fails to open it once.
- Fixes: the thumbnail preloader no longer repeats a stuck file; replacing a file while it is being read no longer breaks the read; each upload logged with size and time.

If Windows shows "Windows protected your PC", click **More info › Run anyway** (the program has no paid digital signature).

Created by **PahladTech**
"@
$tag = "v$Versao"
gh release view $tag --repo "$login/$Repo" 2>$null | Out-Null
if ($LASTEXITCODE -eq 0) { gh release upload $tag $a1 $a2 --repo "$login/$Repo" --clobber; $nf = Join-Path $tmp "notas.md"; [IO.File]::WriteAllText($nf, $notas, (New-Object Text.UTF8Encoding $false)); gh release edit $tag --repo "$login/$Repo" --notes-file $nf }
else { $nf = Join-Path $tmp "notas.md"; [IO.File]::WriteAllText($nf, $notas, (New-Object Text.UTF8Encoding $false)); gh release create $tag $a1 $a2 --repo "$login/$Repo" --title "PahladTech TeleDisco $Versao (beta)" --notes-file $nf --latest }
Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue

"READY: https://github.com/$login/$Repo"
"RELEASE: https://github.com/$login/$Repo/releases/tag/$tag"
"LINK1: https://github.com/$login/$Repo/releases/latest/download/PahladTech-TeleDisco-Instalador.exe"
"LINK2: https://github.com/$login/$Repo/releases/latest/download/PahladTech-TeleDisco-Portatil.exe"
