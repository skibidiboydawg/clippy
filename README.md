# Clippy

Lightweight native desktop game clip recorder for Windows and Linux. Keeps a rolling GPU replay buffer in the background, saves the last 5–300 seconds with one key, and uploads clips to Catbox in one click.

Built natively in Rust (`eframe`/`egui`) with a custom C++ capture/encode engine on Windows and native FFmpeg on Linux — no Electron, Node, or WebView2.

## Install

### Windows
- **Installer:** Run `Clippy-Setup.exe` from [Releases](https://github.com/skibidiboydawg/clippy/releases/latest) *(installs Clippy, FFmpeg, and shortcuts)*.
- **Portable:** Run `clippy.exe` from [Releases](https://github.com/skibidiboydawg/clippy/releases/latest).

### Linux (Arch / Linux Mint / Ubuntu / Debian)
```bash
curl -fsSL https://raw.githubusercontent.com/skibidiboydawg/clippy/main/linux/install.sh | bash
```

Or install manually from [Releases](https://github.com/skibidiboydawg/clippy/releases/latest):
- **Debian / Ubuntu / Mint:** `sudo apt install ./clippy-linux-x86_64.deb`
- **Archive (all distros):** Extract `clippy-linux-x86_64.tar.gz` and run `bash linux/install-clippy.sh`

## Features

- **Rolling Replay Buffer:** Always-ready background capture in the system tray with custom keybind rebinding (default `F9` / click the keycap next to Save Clip).
- **Exclusive Fullscreen Game Capture:** Native OpenGL game-capture hook (`wglSwapBuffers` + async 3-PBO) on Windows for true Exclusive Fullscreen games like Minecraft, plus WGC / D3D11 GPU capture for DirectX/Vulkan titles.
- **Hardware Encoding:** Automatic GPU encoder selection (NVIDIA NVENC, AMD AMF, Intel QSV, VAAPI on Linux, with x264 fallback) and quality presets from 720p30 to custom 1–240 FPS.
- **Pulse Auto-Clip:** Audio hype radar + automatic Minecraft PvP kill/win detection across servers (PvPHQ, MetaMC, Hypixel, Duels, etc.) and installed-game trigger presets.
- **Audio Mixer:** Game/system loopback audio, microphone input via dedicated WASAPI pipe, and per-app volume sliders.
- **In-App Clips Library:** Instant playback with locked audio-video sync, lossless clip trimming, Catbox upload with auto-copy link, and automatic in-app updates.
- **Performance Mode:** Smooth native 60/120Hz+ VSync UI animations with `Auto | Off | On` Performance Mode that disables animations automatically on lower-spec PCs.

## Data & Files

- **Windows:** `%LOCALAPPDATA%\clippy` (clips in `%LOCALAPPDATA%\clippy\clips`)
- **Linux:** `~/.local/share/clippy` (clips in `~/.local/share/clippy/clips`)

## Licenses

- Bundled JetBrains Mono font is licensed under the SIL Open Font License (`assets/fonts/OFL.txt`).
- Windows OpenGL hook uses MinHook (BSD-2-Clause).
