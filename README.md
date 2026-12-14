<p align="center">
  <img src="assets/icon.png" width="128" alt="PahladTech TeleDisco logo">
</p>

<h1 align="center">PahladTech TeleDisco</h1>

<p align="center">
  <b>Turn Telegram into an unlimited HD on Windows.</b><br>
  A drive letter in File Explorer (e.g.: <code>T:</code>), with everything stored in a private channel of your own Telegram account.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/version-0.10.0%20beta-22E1FF?style=for-the-badge" alt="Version 0.10.0 beta">
  <img src="https://img.shields.io/badge/status-in%20testing-FF4D7D?style=for-the-badge" alt="In testing">
  <img src="https://img.shields.io/badge/Windows-10%20%7C%2011-2B2B2B?style=for-the-badge&logo=windows" alt="Windows 10 and 11">
  <img src="https://img.shields.io/badge/language-en-3DFF9A?style=for-the-badge" alt="English">
  <img src="https://img.shields.io/badge/price-free-FFD34D?style=for-the-badge" alt="Free">
</p>

<p align="center">
  <a href="../../releases/latest/download/PahladTech-TeleDisco-Instalador.exe"><b>⬇ Download the installer</b></a> &nbsp;·&nbsp;
  <a href="../../releases/latest/download/PahladTech-TeleDisco-Portatil.exe"><b>⬇ Download the portable version</b></a>
</p>

> [!WARNING]
> ### ⚠️ Beta version: test with files you can afford to lose
> TeleDisco is still taking its first steps. This is one of the **first versions** and it is **still in testing**, so it may have bugs nobody has found yet.
>
> **Golden rule: only put here what you would be brave enough to lose.** No family photos, personal documents, work or the only backup of something. Test with copies and unimportant files, and keep what matters somewhere else too.
>
> Use it, test it, tell us what you think and help make it ready for everyday use. When it leaves beta, this notice goes away.

![PahladTech TeleDisco: Telegram becomes an unlimited HD on your PC](docs/imagens/00-capa.png)

---

## Table of contents
- [What it is](#what-it-is)
- [Download and installation](#download-and-installation)
- [Features](#features)
- [Screenshot tour](#screenshot-tour)
- [How it works inside](#how-it-works-inside)
- [Official Telegram key (API)](#official-telegram-key-api)
- [FAQ](#faq)
- [Building from source](#building-from-source)
- [Project structure](#project-structure)
- [Security and privacy](#security-and-privacy)
- [License and credits](#license-and-credits)

---

## What it is

**PahladTech TeleDisco** mounts Telegram as a **disk drive** on Windows. After logging in, the **TeleDisco (T:)** drive appears in File Explorer, just like a USB stick: you copy, open, rename and delete files normally. Behind the scenes, each file becomes a message in the private channel **PahladTech TeleDisco**, created automatically in your account.

Telegram does not limit the total space you store, only the size of each file (2 GB). TeleDisco splits larger files into parts automatically, so for you it is **unlimited space, no size limit**.

![Main screen with the T: drive mounted, 7,085 files, 45 folders and transfers in progress](docs/imagens/01-unidade-montada.png)

## Download and installation

| File | For whom |
|---|---|
| [**PahladTech-TeleDisco-Instalador.exe**](../../releases/latest/download/PahladTech-TeleDisco-Instalador.exe) | Installs with a shortcut, starts with Windows and also installs WinFsp |
| [**PahladTech-TeleDisco-Portatil.exe**](../../releases/latest/download/PahladTech-TeleDisco-Portatil.exe) | Runs without installing; keeps the data in the `TeleDisco-dados` folder next to the .exe |

1. Download one of the files above (or see all versions in [Releases](../../releases)).
2. If "Windows protected your PC" appears, click **More info › Run anyway** (the program has no paid digital signature).
3. If Windows asks for permission to install **WinFsp** (the driver that creates the drive letter), click **Yes**.
4. Scan the QR Code with Telegram on your phone. Done: the drive appears by itself.

**Requirements:** Windows 10 or 11 (64 bits) and a Telegram account.

## Features

- **Easy login:** QR Code (default) or phone number, with support for two-step verification. No sign-up or key to configure.
- **Saved login:** signs in by itself on startup and after restarting the PC; without internet, it keeps trying without losing the login.
- **Drive in Explorer:** letter of your choice, mounted automatically.
- **Direct upload, without filling the C: disk (new):** when copying to the drive, the file goes straight to Telegram, with no temporary copy or cache on your disk. It may take longer, but it uses no space. If you prefer, you can turn on **With disk cache** mode (fast copy and direct file editing) and choose the cache size and folder, even on another disk.
- **Optional encryption (new):** when turned on in Options, each file is encrypted on your PC (AES-256) before going to Telegram. There only a scrambled file with a random name remains: nobody can open it, not even Telegram itself. It only opens through TeleDisco, with your account and your password.
- **Sync schedule (new):** sync every 5 minutes up to once a day, or every day at the time you choose.
- **Files of any size:** split into parts of up to 2 GB without you noticing.
- **Move, rename and copy without re-uploading anything:** only the index changes.
- **Sync what is already on Telegram:** brings files from Saved Messages, groups and channels, organized into Photos, Videos, Music, Documents, Programs, Archives and Others, without using extra space.
- **Folders = private channels:** each folder created in the drive becomes a private channel, and each private channel created on the phone becomes a folder. It works both ways, including renaming.
- **Multiple computers:** sign in with the same account on another PC and the drive shows up the same; changes are merged, without one PC deleting the other's work.
- **Fast icons and thumbnails:** loading cache (you choose the size, from off to 10 GB) and background preloading of thumbnails for photos, videos, PDFs, documents and program icons.
- **System tray:** closing the window does not unmount; the app keeps running quietly.
- **File log** (`registro.log`) for diagnostics.

## Screenshot tour

| | |
|---|---|
| ![QR Code login](docs/imagens/02-login-qr-code.png) | ![Phone login](docs/imagens/03-login-telefone.png) |
| **QR Code login:** Telegram › Settings › Devices › Link Desktop Device. | **Phone login:** code via the Telegram app or SMS. |
| ![Signing in with the saved login](docs/imagens/04-login-salvo.png) | ![Chats to sync](docs/imagens/05-sincronizar-conversas.png) |
| **Saved login:** next time it signs in by itself. | **Sync:** choose where to bring your files from. |
| ![Folders that become private channels](docs/imagens/06-pastas-canais.png) | ![Cache and thumbnail options](docs/imagens/07-opcoes-miniaturas.png) |
| **Folders = private channels**, with "Bring back". | **Options:** cache size, cache folder and thumbnails. |
| ![Direct upload or with cache](docs/imagens/10-opcoes-envio-direto.png) | ![Optional encryption](docs/imagens/11-opcoes-criptografia.png) |
| **Direct upload:** the copy goes straight to Telegram, without cache on C:. | **Optional encryption:** only opens with your password. |
| ![Sync schedule](docs/imagens/12-sincronizar-agenda.png) | ![Log of what the program is doing](docs/imagens/08-registro.png) |
| **Schedule:** at an interval or every day at the chosen time. | **Log:** everything the program is doing. |

> The images use sample data.

## How it works inside

![Diagram: Explorer, local drive with rclone and WinFsp, TeleDisco engine and private channel on Telegram](docs/imagens/09-como-funciona.png)

```
Windows Explorer ──► T: (WinFsp + rclone; direct upload, no disk cache)
                        │ WebDAV on 127.0.0.1 (random port + token)
                        ▼
                own server (src/webdav.js)
                  │ index: folders/files → messages   (src/index-store.js)
                  ▼
                Telegram — private channel "PahladTech TeleDisco"   (src/telegram.js, GramJS/MTProto)
```

- Each file becomes a message (document) in the private channel; above 1.9 GB it is split into parts.
- **Streaming upload:** the bytes Windows copies are sent to Telegram in 512 KB chunks, several at the same time, with no temporary file. The file only enters the index after Telegram confirms it.
- **Encryption (optional):** AES-256-CTR per file, with a random master key. The index only holds the key "wrapped" by your password (scrypt + AES-256-GCM); on the PC, it is protected by Windows (DPAPI). CTR mode allows opening any chunk (video, thumbnail) without downloading the whole file.
- The **index** lives in `dados\indice.json` and also in the channel (pinned message). On a new PC, the app finds the channel and restores the index; with two PCs, the indexes are merged 3-way.
- Reading on demand: opening a video does not download the whole file. For icons and thumbnails, only the beginning of the file is read (and the icon chunk in `.exe` files).
- The local server only accepts connections from `127.0.0.1` with a random token for each mount.

## Official Telegram key (API)

PahladTech TeleDisco is built on the **official Telegram API**, the same one Telegram itself makes publicly available for developers to create applications (that is how alternative clients, bots and backup tools exist).

To use this API, Telegram requires each application to be **registered** in the official developer portal, [my.telegram.org](https://my.telegram.org) (*API development tools*). During registration, Telegram gives the application its own key, made of two values:

| Value | What it is |
|---|---|
| `api_id` | number that identifies the application to Telegram |
| `api_hash` | secret code that goes with the `api_id` |

PahladTech TeleDisco has **its own official key**, registered on my.telegram.org in the name of the "PahladTech TeleDisco" application. In practice, this means that:

- **The connection is direct and official:** the program talks to Telegram's servers through the official protocol (MTProto, via the [GramJS](https://github.com/gram-js/gramjs) library), with no intermediary server.
- **It does not impersonate another application:** it does not use keys from official Telegram apps (Android, iPhone, Desktop), which is forbidden by the terms and can lead to account bans.
- **The key identifies the program, not you:** it gives access to no account. Each person signs in with their own account (QR Code or Telegram code), and the created session stays only on their computer. On the phone, under **Settings › Devices**, the login shows up as a connected device and can be terminated at any time.
- **It is embedded in the `.exe` files on the Releases page**, which is why anyone who downloads the program only needs to log in, without configuring anything.

**Why is the key not in this repository?** The API terms require each developer to keep their application's `api_hash` secret. If the key were public, anyone could use it in other programs, and abusive use could make Telegram block it, leaving everyone's TeleDisco broken. That is why the `src/chave-api.dat` file stays out of git: anyone compiling from the source registers their own application on my.telegram.org and writes their key (see [Building from source](#building-from-source)).

> PahladTech TeleDisco uses the official API, but it is not an application made by Telegram nor affiliated with it.

## FAQ

**Is it official? Is it safe for my account?** The program uses the official Telegram API with its own key, registered in Telegram's developer portal (see [Official Telegram key](#official-telegram-key-api)). It is not a Telegram app, but it connects the way Telegram allows and documents.

**Is it free?** Yes. The space comes from your Telegram account, which is free too. No Premium needed.

**Does anyone besides me see my files?** No. They stay in private channels of your account, with no public link. The program has no server of its own.

**If I uninstall it, do I lose the files?** No. Everything stays in your Telegram; install it again, sign in with the same account and the drive comes back the same.

**What is it not for?** For files that change all the time (databases, an installed game). Use it to store and look things up: photos, videos, documents, installers, courses and backups.

**Why did copying to the drive get slower?** Since version 0.10 the copy goes **directly** to Telegram, without passing through a cache on the C: disk. The Windows copy bar shows the real upload speed. If you prefer the fast copy (with disk cache), choose **Options › With disk cache**.

**What if I forget the encryption password?** The encrypted files cannot be recovered by anyone, not even by PahladTech. That is why it is optional and comes turned off. Write the password down somewhere safe.

**Does it need WinFsp?** It comes bundled. Without it the app uses the Windows native mode, limited to 50 MB per file.

## Building from source

You need **Node.js 20+** and Windows.

```powershell
git clone https://github.com/PahladTech-code/pahladtech-teledisco.git
cd pahladtech-teledisco
npm install
```

1. **App key on Telegram:** create an app at [my.telegram.org](https://my.telegram.org) → *API development tools* and write your `api_id`/`api_hash` (stored encrypted in `src/chave-api.dat`, which is not in the repository):
   ```powershell
   node build/definir-chave.js <api_id> <api_hash>
   ```
   Do not use keys from official Telegram apps (it is against the terms and can get accounts blocked).
2. **Support programs** in `vendor/` (not in the repository because they are binaries):
   - `vendor/rclone.exe` — [rclone for Windows 64 bits](https://rclone.org/downloads/) (MIT)
   - `vendor/winfsp.msi` — [WinFsp 2.x](https://github.com/winfsp/winfsp/releases) (GPLv3 with FLOSS exception)
3. Run and build:
   - `rodar.bat` — opens in development mode
   - `npm test` — tests (the real drive test needs WinFsp)
   - `build.bat` — generates the installer and the portable version in `dist\`

## Project structure

| Folder / file | What it is |
|---|---|
| `main.js`, `preload.js` | Electron main process, tray and secure bridge with the screen |
| `renderer/` | interface (HTML, CSS, JS) |
| `src/engine.js` | wires everything: login, index, server, mounting, sync |
| `src/telegram.js` | Telegram connection (GramJS), upload and read in chunks, preview cache |
| `src/webdav.js` | local WebDAV server that the drive uses |
| `src/index-store.js` | index of folders and files |
| `src/mount.js` | mounting with rclone + WinFsp (or `net use`) |
| `src/sync.js`, `src/pastas.js` | chat synchronization and folders = private channels |
| `src/previas.js`, `src/miniaturas.js` | loading cache and icon/thumbnail preloader |
| `src/cifra.js` | optional file encryption (password-protected key vault, AES-256) |
| `test/` | automated tests (`npm test`) |
| `build/` | icon, installer script (WinFsp) and key writer |
| `docs/imagens/` | images of this README |

Important code rule: never use `fs.*Sync` on drive letters in the main process. It serves the drive's files itself and a synchronous call locks everything. Use `fs.promises`.

## Security and privacy

- **Each person uses their own account.** Channel, index and session stay only on the computer and account of whoever uses it.
- **Session encrypted by Windows** (DPAPI, via Electron's `safeStorage`), with a backup copy of the configuration file. Lost the PC? Terminate the session on the phone under Settings › Devices.
- **Optional file encryption** with your own password: not even Telegram can open the content.
- **The program never asks for your account password**, only the Telegram code or the two-step password, if you have one.
- **No telemetry** and no PahladTech server in the middle: the PC talks directly to Telegram.
- **Beta version:** TeleDisco is still in testing. Do not use it as the only place for your important files. Telegram was not created as a backup service either: keep a copy of what is irreplaceable in more than one place.

## License and credits

Free for personal and work use; see [LICENCA.txt](LICENCA.txt). Not affiliated with Telegram.

Uses: [Electron](https://www.electronjs.org/), [GramJS](https://github.com/gram-js/gramjs) (MIT), [rclone](https://rclone.org/) (MIT) and [WinFsp](https://winfsp.dev/) (GPLv3 with FLOSS exception; license in `vendor/LICENSE-winfsp.txt`).

Created by **PahladTech**
