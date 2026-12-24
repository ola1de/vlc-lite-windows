# VLC Lite for Windows — lightweight VLC for small-storage PCs


![VLC Lite for Windows](docs/cover.png)
**The normal VLC player, stripped to the essentials: about 72 MB installed instead of
about 192 MB.** Built for machines like a Dell Chromebook 3100 running Windows 11 on
16 GB of storage, where full VLC simply does not fit.

This is an **unofficial** stripped build of [VLC media player](https://www.videolan.org/vlc/)
3.0.24 by VideoLAN. It is not affiliated with or endorsed by VideoLAN.

---

## ⬇️ Download

### [⬇️ Download VLC-Lite-OneClick.exe](https://github.com/ola1de/vlc-lite-windows/raw/main/release/VLC-Lite-OneClick.exe)

- **Size:** 23 MB download, about **72 MB installed** (full VLC: about 192 MB)
- **SHA-256:** `635757b4e59727d47ae072e92e0cfec2aa35c08aca40511ae4010a7a01a05176`
- **Release notes:** https://github.com/ola1de/vlc-lite-windows/releases/tag/v3.0.24-lite
- **Requires:** 64-bit Windows 10 / 11, administrator rights for install

Verify the download in PowerShell (optional):

```powershell
Get-FileHash .\VLC-Lite-OneClick.exe -Algorithm SHA256
```

---

## How to use

1. Copy `VLC-Lite-OneClick.exe` to the PC and double-click it. Click **Yes**, then **Install**.
2. First, a black window **frees space safely** and reports how many MB it freed:
   the hibernation file, temp files, Recycle Bin contents and the Windows Update
   download cache. Your Documents, Downloads, Desktop and programs are not touched.
3. VLC Lite then installs to `C:\Program Files\VLC Lite`, with Desktop and Start-menu
   shortcuts. It registers in **"Open with"** for common video/audio files without
   stealing your default player.

Uninstall any time: **Settings → Apps → VLC Lite**. Your VLC settings in AppData are
left alone.

---

## What was removed (and what stayed)

**Removed to save space:**

- 100+ language packs (English kept)
- Developer SDK, ActiveX plugin, skins, Lua extensions
- Converting, recording and streaming-out, Chromecast
- Blu-ray, VNC, SRT/RIST broadcast access, webcam capture
- Visualisations, video effects
- x264 / x265 / AOM encoders
- HLS/DASH adaptive streaming

**Kept — everything normal playback needs:**

- The normal VLC window and interface
- Hardware decoding (D3D11VA / DXVA2 / QuickSync)
- MP4, MKV, AVI, MOV, WebM, WMV, TS and friends
- MP3, FLAC, OGG, Opus, AAC, WAV
- AV1 (dav1d), subtitles (ASS / SRT / WebVTT), equalizer
- DVD playback, HTTP/HTTPS streams

If you ever need converting, recording, Chromecast or adaptive streaming, install
full VLC from [videolan.org](https://www.videolan.org/vlc/) when you have the space.

## Why this exists

A Dell Chromebook 3100 running Windows 11 has **16 GB** of internal storage. After
Windows itself, there was not enough room left to install VLC. This build is roughly
a third of the size, and the installer first reclaims the space Windows can recreate
on its own — on that machine the hibernation file alone is often 1–2 GB.

Companion tools for the same machine:

- [Dell Chromebook 3100 Audio Fix](https://github.com/ola1de/dell-chromebook-3100-audio-fix) — free one-click sound driver fix
- [Win11 Featherweight](https://github.com/ola1de/win11-featherweight) — shrink a small-storage Windows 11 in place

---

## Repository layout

```
├── README.md                 ← you are here
├── COPYING.txt               ← GNU GPL v2 (VLC's licence)
├── src/
│   ├── VLC-Lite.nsi          ← NSIS installer script
│   ├── Free-Space.ps1        ← safe space-freeing step that runs before install
│   └── README-LITE.txt       ← notes installed alongside the player
└── release/
    ├── VLC-Lite-OneClick.exe ← the download
    └── SHA256SUMS.txt
```

## Licence and source

VLC is free software under the **GNU General Public License v2** — see
[COPYING.txt](COPYING.txt). The player binaries here are the official VideoLAN
VLC 3.0.24 win64 build with the components listed above removed; no VLC source code
was changed. The corresponding VLC source is available from VideoLAN:
https://download.videolan.org/pub/videolan/vlc/3.0.24/ and
https://code.videolan.org/videolan/vlc. The exact removals and packaging are
documented above and in `src/`.

## Credits

- Player: **VLC media player by VideoLAN** — https://www.videolan.org/vlc/
- **Lite pack built by Omotoso Omotayo Olawande — [github.com/ola1de](https://github.com/ola1de)**

If this saved you space or money, a coffee is appreciated ☕

- **BTC:** `bc1qylg5s8eta989ltn6ggyvrqfk0ptjztv3h5q3ty`
- **ETH / BNB:** `0x158Fe4B4e1d0F456586fcFE4D2F1a7e64aF50185`
