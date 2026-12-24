# Flow iOS (source)

Flow for iPhone, version 1.0.58 (build 65). Single file Objective-C app (`main.m`), no storyboards, no dependencies. Bundle id com.jo0sef.flow.

Rebuilt from the GitHub source 1.0.26 plus the published 1.0.37 ipa. The 1.0.37 features were re-implemented and checked against the published binary by comparing the Objective-C method list and string literals. It is a faithful rebuild, not byte-identical.

## Added after 1.0.26
- App update check against GitHub releases (Settings > About), notify switch, check on app open
- Support prompt (InstaPay / Etisalat Cash), support page with QR (`assets/instapay_qr.jpg`)
- Silent keep-alive audio while downloads run in the background
- Play next file automatically in audio/video player (same folder order as Files tab)
- Tap on the big circle on the Add tab: pastes from the clipboard and starts the download in one tap
- Per-folder sort order (key `sortmap`); folders without their own choice use the default from Settings
- Slimmer player controls; Cloud storage row removed from Settings

## Added after 1.0.38 (1.0.39 to 1.0.42)
- YouTube playlists and Mix lists: a picker (`PickerVC`) with Select all, then one by one downloads. Age-restricted videos show a clear message (English or Arabic) and are skipped inside playlists
- Select all in Files and Downloads; deleting from Downloads no longer deletes the files
- Instagram fix (extractors v15), URL cleanup (backslashes, `&amp;`)
- Crash fix when a download finished (the finish block freed itself while running)

## Added after 1.0.42 (1.0.43 to 1.0.45)
- Audio-only songs no longer show about double the real duration with a silent tail: after the download the app re-wraps the m4a to its true length, read from the file's own movie header (iOS over-reads the length of YouTube's audio stream format)
- Downloads validate the server's range responses and clip part writes to their own range, so a server that ignores ranges can no longer corrupt files; merging and audio extraction use each track's real media range
- Arabic: file rows no longer draw left-to-right on first show; the title and subtitle labels are pinned to the right in Arabic
- The support message is always written in Arabic

## Added after 1.0.45 (1.0.46 and 1.0.47)
- Convert is video or audio to MP3 only. The encoder is LAME (LGPL) built from the sources in `lame/` into `liblame.a`; `build.sh` links it
- 1080p merge: the merged duration is clamped to the real track length (not checked against real streams)

## Added after 1.0.47 (1.0.48 to 1.0.50)
- Files: selecting one or more files shows a Move / Copy / Delete bar above the tab bar. Move and Copy open the folder list and apply to the whole selection; the folder the files already sit in is not offered, and a selected folder is never offered as its own destination
- Files: Delete moved into that bar, so the nav bar in select mode carries one button, Deselect all, which clears the selection and leaves select mode. The "Delete (n)" title and Select all are gone from the nav
- Lock screen: the now-playing info is published only once the new item's length is known, so an automatic track change no longer leaves the progress bar and both time labels at --:--. `tick()` republishes when the item changes, and the loop restart and the end of the last track refresh it too

## Added after 1.0.50 (1.0.51)
- Files: in select mode the single top-right button toggles the whole list. It reads "Select all" while nothing is picked and switches to "Deselect all" once something is, and tapping it selects everything or clears the selection. Leaving select mode is the green Select tile

## Added after 1.0.51 (1.0.52)
- Files: the green Select tile turns red while select mode is on and back to green when it is off, so the active mode is visible at a glance

## Added after 1.0.52 (1.0.57)
- Back: in the Arabic (right to left) interface going back is a swipe in from the right edge towards the left, and the left edge does nothing; English keeps the built-in left-edge swipe. Gesture recognisers never fired here in Arabic (a screen-edge one resolves its edges through the layout direction, and pans on the page and on the window were silent too), so the app does not use one: `FlowWindow`, a `UIWindow` subclass, reads the touches in `sendEvent:` without consuming them, takes the points in window coordinates, and pops the selected tab's navigation stack. `FlowNavDelegate` switches UIKit's own pop gesture off in Arabic and re-asserts it on every page shown, since UIKit re-enables it as the stack changes.

## Added after 1.0.57 (1.0.58)
- Player: the mini player follows a track that changes on its own. The title is read from the player in `MiniRefresh` instead of being fixed when the bar was built, so an automatic next track renames the bar without rebuilding it; a track with no cover of its own now falls back to the music or film icon instead of keeping the previous track's cover
- Add: the extractor's machine codes for a login wall, a rate limit, a restricted or deleted post and a blocked request are turned into a sentence in the app language, next to `AGE_RESTRICTED`: `FB_NEEDS_LOGIN`, `IG_NEEDS_LOGIN`, `IG_RATE_LIMIT`, `IG_RESTRICTED`, `IG_MEDIA_BLOCKED`, `IG_NOT_FOUND`, `TT_BLOCKED`, `X_REFUSED`

## Build
See `build.sh` (unsigned ipa, needs clang, lld and an iPhoneOS SDK). `assets/` is copied into the app bundle (icons, `extractors.js`, QR image).

## Status
Compiles and links. Method list matches the published 1.0.37 binary. Tested by the owner on an iPhone up to 1.0.44 (playlists, Mix, select all, downloads, rotation, RTL rows); 1.0.45 to 1.0.52 were checked by the owner on his iPhone as test builds. Unsigned ipa, sideload it.

No keys or secrets belong in this repo.
