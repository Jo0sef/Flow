# Flow iOS (source)

Flow for iPhone, version 1.0.38 (build 45). Single file Objective-C app (`main.m`), no storyboards, no dependencies. Bundle id com.jo0sef.flow.

Rebuilt from the GitHub source 1.0.26 plus the published 1.0.37 ipa. The 1.0.37 features were re-implemented and checked against the published binary by comparing the Objective-C method list and string literals. It is a faithful rebuild, not byte-identical.

## Added after 1.0.26
- App update check against GitHub releases (Settings > About), notify switch, check on app open
- Support prompt (InstaPay / Etisalat Cash), support page with QR (`assets/instapay_qr.jpg`)
- Silent keep-alive audio while downloads run in the background
- Play next file automatically in audio/video player (same folder order as Files tab)
- Tap on the big circle on the Add tab: pastes from the clipboard and starts the download in one tap
- Per-folder sort order (key `sortmap`); folders without their own choice use the default from Settings
- Slimmer player controls; Cloud storage row removed from Settings

## Build
See `build.sh` (unsigned ipa, needs clang, lld and an iPhoneOS SDK). `assets/` is copied into the app bundle (icons, `extractors.js`, QR image).

## Status
Compiles and links. Method list matches the published 1.0.37 binary. Never run on a device. Per-folder sort and slim player added after first device test.

No keys or secrets belong in this repo.
