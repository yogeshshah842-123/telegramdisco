# PahladTech TeleDisco — development notes (v0.10.0 beta)

Overview, download, screenshots and how to build: see [README.md](README.md).

## Important code rules

- Never use `fs.*Sync` on drive letters in the main process: it serves the drive's files itself
  and a synchronous call locks everything (deadlock). Use `fs.promises`.
- The app key (`src/chave-api.dat`) is per build and **does not go into the repository**. Write it with
  `node build/definir-chave.js <api_id> <api_hash>`. Never use keys from official Telegram apps.
- No personal data in the published app: phone examples always `+55 00 00000-0000`.
- `vendor/rclone.exe` and `vendor/winfsp.msi` are embedded in the .exe, but do not stay in git.
- App data: installed → `%APPDATA%\pahladtech-teledisco\dados`; portable → `TeleDisco-dados` next to the .exe
  (`registro.log` there helps with diagnostics).

## Commands

- `rodar.bat` — development mode
- `npm test` — tests (sync, folders, login/cache, icons and real drive with fake storage; the last one needs WinFsp)
- `build.bat` — generates `dist\PahladTech-TeleDisco-<version>-instalador.exe` and `-portatil.exe`
- `publicar-github.ps1` — pushes the code + Release with both .exe files (fixed names for the "latest" link)

## History

- **0.10.0 beta** (06/12/2026) — **direct upload**: rclone with `--vfs-cache-mode=off` (tested: Explorer, copy, robocopy, Copy-Item and CopyFileEx work; "minimal" writes everything to disk because Windows opens for read+write) and the server streams the PUT to Telegram (`novoEnvio` in `telegram.js`: SaveFilePart/SaveBigFilePart of 512 KB, 6 in parallel, no temporary file; without Content-Length it uses `-1` until the last chunk). "With disk cache" option (old mode, full) with choosable size and **cache folder**; loading cache with choosable size (0 to 10 GB). **Optional encryption** (`src/cifra.js`): AES-256-CTR per file, master key wrapped by the password (scrypt + GCM) in `meta.cifra` of the index, key stored on the PC via DPAPI (`chaveCifra`); random `.tdc` name on Telegram and `🔒` caption. **Sync schedule**: interval (5 min to 24 h) or fixed daily time. More robust saved login: a secret that fails to decrypt is preserved in the file, `config.json.bak`, and local AES-GCM encryption if DPAPI is missing. Test-version notice in the app, README and release. New test `test-envio-cifra.js`.
- **0.9.3** (04/12/2026) — the "Folders = private channels" list with name and status aligned (`.conv` CSS on `div`). GitHub publication: README with screenshots, LICENCA.txt, rclone license in `vendor/`.
- **0.2.4** (27/11/2026) — reads the key in the new my.telegram.org layout; if the app already exists it does not try to create it again (only 1 per account); the window reads the page text and closes by itself; saves dadosmytg-pagina.txt if it cannot find the key (diagnostics).
- **0.3.0** (28/11/2026) — app key embedded in src/chave-api.dat (not in the repository): the app opens straight at the QR Code/phone login, with no activation screen; the /apps page reader also reads data-value.
- **0.4.0** (28/11/2026) — **Sync**: brings the files of selected Saved Messages, groups and channels to `\Telegram\<chat>\<Photos|Videos|Music|Documents|Programs|Archives|Others>` without re-uploading anything (the part stores `chat` + `msgId`; deleting from the drive never deletes the original message). Incremental by `lastId` per chat, automatic every 15 min. **Multiple computers**: the channel index is merged (3-way, base in `dados\indice-base.json`) every 1 min and before each backup; the chat selection travels in the index (`meta.sync`). Tests: `test/test-sync.js`.
- **0.5.0** (28/11/2026) — version to publish: only QR Code or phone login (no activation screen; my-telegram.js and the official-page window removed). Generic phone examples (+55 00 00000-0000), number preview on phone login, no personal data in the app. Each person uses their own account: channel, index and session stay only on their computer/account.
- **0.6.0** (28/11/2026) — WinFsp 2.2 embedded (`vendor/winfsp.msi`, signed by Navimatics; license in `vendor/LICENSE-winfsp.txt`). The installer installs WinFsp if missing (`build/installer.nsh`); the app (including the portable one) installs it by itself on the first mount and has the "Install WinFsp" button, remounting in full mode.
- **0.7.0** (28/11/2026) — **Folders = private channels** (`src/pastas.js`, `meta.pastas` in the index): each root folder (except \Telegram) gets a private channel and its files go there (subfolders too; part with `chat` + `dono: true`). Your private channels (broadcast, creator, no @) become folders, including the ones created from the phone; uploads in the channel show up in the folder (caption "📁 /path" = sent by the drive: it is only imported after 10 min, at the original path), deletions in the channel leave the folder, renaming folder <-> renaming channel, moving a file into the folder forwards it to its channel (without re-uploading). Deleting the whole folder only turns it off (channel stays); "Bring back" in the Sync tab. Folders that already existed get a channel the 1st time (`meta.pastasMigradas`). Cycle every 2 min; deleted-file check on full sync (15 min). Test: `test/test-pastas.js`.
- **0.8.0** (28/11/2026) — **Saved login for real**: the app opens in "reconnecting" (new status) and the screen does not start the QR in the meantime (before, the QR brought the reconnection down); QR/phone use a client with an empty session without deleting the saved one; without internet at startup, it retries by itself (5s, 10s… up to 30s); it only asks for login if Telegram says the session ended (`sessaoValida`). "Sign in with another account" button. **Loading cache** (`src/previas.js`, `dados\previas`, max 1 GB, deletes the oldest): keeps the 1st 1 MB chunk of each file and the last one of videos; when listing a folder (PROPFIND) it fetches the message data in batches and downloads in the background the previews of photos/videos/music/PDF/Office/exe (3 at a time, open folder first). "Clear loading cache" button in Options. Test: `test/test-login-cache.js`.
- **0.9.0** (28/11/2026) — **Fast icons and thumbnails**. Cause of the slowness: Windows reads ~64 KB of each file to draw the icon, but rclone requested 16 MB ahead (`--buffer-size`) and the server downloaded 4 chunks in parallel per file — in a folder with 30 files, ~120 Telegram requests at the same time. Now `--buffer-size=1M` and `readRange` starts with 1 chunk and only speeds up to 4 when the read is continuous (copy/video). `.exe/.dll`: reads the PE header and also stores the chunk with the icons (resource section, which in a big exe is at the end). PDF/Office/EPUB/ZIP store the end. **Preloader** (`src/miniaturas.js`): separate PowerShell process, low priority, asks Windows (IShellItemImageFactory) for the thumbnails/icons of the whole drive, 1 at a time; they stay in the Windows thumbcache/iconcache. Open folder goes first; progress in `dados\miniaturas.json`. Option to turn it off in Options. Test: `test/test-icones.js`.
- **0.9.1** (28/11/2026) — Downloads of the loading cache and of the thumbnail preloader stay hidden on screen (only downloads above 8 MB appear, that is, real copy/opened file). `Engine._atividadeVisivel`.
- **0.9.2** (28/11/2026) — On sign-in, `me()` and `ensureChannel()` have a timeout (30 s / 60 s): if Telegram does not respond, it reconnects and tries again instead of staying stuck on "Signing in...".

- **0.2.3** (27/11/2026) — app creation on my.telegram.org like a browser (referer /apps, names without "Tele"), logs the response in the Log and, if Telegram refuses, opens the official page inside the app already logged in and filled out (1 click on Create application); the code does not need to be typed again.

- **0.2.2** (26/11/2026) — removes the 0 before the area code (+55 0 92...), shows a number preview before sending, validates an incomplete number without spending an attempt on Telegram.

- **0.2.1** (26/11/2026) — phone accepted in any format (without country code assumes +55), error appears on the screen itself and in the Log.

- **0.2.0** (26/11/2026) — QR Code login (default) or phone, app key embedded,
  automatic mounting right after login, automatic choice of a free letter.

- **0.1.0** (26/11/2026) — first version: login, private channel, mounted drive, parts > 2 GB,
  index backup in the channel, tray, installer + portable.
