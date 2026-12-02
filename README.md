# Flow

**Flow by Jo0sef.** This project is not affiliated with Flow-Tube, Google Flow, or any other app or product named Flow.

Flow is a free media and file downloader for iPhone (iOS 15+) and Android (4.4+), made for personal use. Paste a link, pick a quality, and the file lands in a built-in file manager with a player.

<p align="center">
  <img src="screenshots/01-add.jpg" width="220" alt="Add tab">
  <img src="screenshots/02-quality-picker.jpg" width="220" alt="Quality picker">
  <img src="screenshots/04-my-files.jpg" width="220" alt="My Files">
</p>

## Features

- YouTube playlists and Mix lists (pick videos, Select all)
- Extractors for public videos from YouTube, TikTok, Facebook, Instagram and X
- Quality picker (up to 1080p MP4, or audio only as M4A)
- Fast multi-connection downloads, plus direct links to any file (video, audio, image, PDF, zip)
- File manager with folders, import, search, sort, and a Trash with restore
- Player with background audio and a mini player
- Cover art fetch for audio files
- Tools: convert (video or audio to MP3), ringtone maker (30 s `.m4r`), background removal for people photos
- Auto-updating extractors, so site fixes arrive without a new app build
- English and Egyptian Arabic, colour themes, pure black mode

## Screenshots

| | | |
|---|---|---|
| <img src="screenshots/01-add.jpg" width="200"><br>Add | <img src="screenshots/02-quality-picker.jpg" width="200"><br>Quality picker | <img src="screenshots/03-downloads.jpg" width="200"><br>Downloads |
| <img src="screenshots/04-my-files.jpg" width="200"><br>My Files | <img src="screenshots/05-music-folder.jpg" width="200"><br>Folder with cover art | <img src="screenshots/06-settings.jpg" width="200"><br>Settings |
| <img src="screenshots/07-player.jpg" width="200"><br>Player | <img src="screenshots/08-tools.jpg" width="200"><br>Tools | |

## Install

**iPhone (iOS 15+)**

1. Download the `.ipa` from the [iPhone release v1.0.47](https://github.com/Jo0sef/Flow/releases/tag/v1.0.47).
2. Sideload it with [3uTools](https://www.3u.com/) or a similar tool (Sideloadly, AltStore) and a free Apple ID.
3. A free Apple ID signs the app for 7 days. After that it stops opening and you need to sign it again with the same tool. Your downloaded files stay on the device.
4. Flow shows a notice when a newer version is out. iOS cannot install updates by itself, so the notice opens the release page.

**Android**

1. Download the `.apk` from the [Android release v1.5.53](https://github.com/Jo0sef/Flow/releases/tag/v1.5.53).
2. Open it and allow "install unknown apps" if Android asks.
3. Later updates: Settings > About > Check for app update.
4. Coming from Flow 1.5.21 or older? 1.5.22 and later use a new app id, so they install next to the old app. Open the new one, then uninstall the old one (the app offers to do it). Your files in the Flow folder stay.

## Updatable extractors

Site-specific logic lives in `extractors.js`. The app checks for a newer copy when it opens and once a day (Settings > Downloads > Extractors), from:

1. `https://raw.githubusercontent.com/Jo0sef/Flow/main/extractors.js`
2. `https://cdn.jsdelivr.net/gh/Jo0sef/Flow@main/extractors.js`
3. `https://jo0sef.github.io/Flow/extractors.js`

A new file is installed only if it parses, defines `flowExtract`, has a higher `FLOW_VERSION`, passes a short self-test, and does not need a newer app. The previous copy is kept and restored if the new one fails.

## Current versions

| Platform | Version | Download |
|---|---|---|
| iPhone | 1.0.47 | [Flow-v1.0.47.ipa](https://github.com/Jo0sef/Flow/releases/tag/v1.0.47) |
| Android | 1.5.53 | [Flow-android-1.5.53.apk](https://github.com/Jo0sef/Flow/releases/tag/v1.5.53) |

## Build from source

Source is in [`ios/`](ios): the iPhone app as of 1.0.47 (single `main.m`, `Info.plist`, `assets/`). Run `build.sh` with clang, lld and an iPhoneOS SDK (see the header of the script) to get an unsigned `.ipa`, then sign it with your Apple ID. The old 1.0.26 split source is kept in `ios/legacy-1.0.26/`. The Android project (version 1.5.53) is in [`android/`](android). It is an apktool project rebuilt from the published APK plus small Java classes, not the original source (see `android/README.md`). `android/reference/` has readable decompiled Java for reading only. The signing key is not in this repo.

### Repo layout

- `ios/`: iPhone source, build script, assets, and `legacy-1.0.26/` (old split source)
- `android/`: Android project, build script, readable reference Java
- `extractors.js`: site extractors the app downloads at runtime (keep at the repo root)
- `screenshots/`: images for this README

## Disclaimer

Flow is for personal use only. You are responsible for following the terms of the sites you use and for respecting copyright. Download only public content that you own or have permission to download. Flow does not bypass logins, paywalls or DRM, and it is not affiliated with YouTube, TikTok, Facebook, Instagram, X or any other site.

## Follow

- [Facebook](https://www.facebook.com/jo0seff)
- [Instagram](https://www.instagram.com/jo0seff)
