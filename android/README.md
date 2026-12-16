# Flow for Android

Android build of Flow (package `com.jo0sef.flow2`, current 1.5.62, code 68).

## Important: how this project was made

The original Android source was lost. This project was reconstructed from the published
1.5.21 APK, decompiled with apktool (smali and resources) and patched. So:

- `app/` is an apktool project: manifest, resources, assets, native libs and **smali**
  (compiled-code assembly). It is the real source of everything except the player screen.
- `java/` holds ordinary Java source that replaces or adds classes: `PlayerView.java`
  (rewritten player screen), `PlayService.java` (media notification and session, replaces the old
  smali `PlayService`), `ExoMP.java` (a `MediaPlayer` subclass backed by Media3 ExoPlayer) and
  `OldNotice.java` (one-time "delete the old app" dialog).
  Edit these like normal source.
- `reference/decompiled-java-1.5.21/` is jadx output of the original app, for reading only.
  It does not compile as is. Use it to understand the code, then change the smali in `app/`,
  or write a Java replacement class under `java/` and delete the matching smali files.
- The build (up to 1.5.23) reproduced the published 1.5.23 APK with identical contents for every file except the
  signature block (checked: all entries identical, including both dex files).

The smali tree also has a `com/jo0sef/netscope` package. It was already in the shipped APK.

## Build

Needs JDK 11+, curl, unzip, zip. The script downloads apktool 2.10.0, Android build-tools 34,
platform 33, ecj and dex2jar into `.tools/`, and the Media3, androidx and guava jars listed in
`libs.txt` into `.tools/libs/`. The Java classes and those libraries are dexed into extra dex files.

    KEYSTORE=/path/to/flow.jks KS_PASS=... KS_ALIAS=flowtest ./build.sh

Output: `build/Flow-android-<versionName>.apk`. Change the version in `app/apktool.yml`
(`versionName`, `versionCode`).

## Signing key

Every release must use the same key, or Android refuses to install it as an update.
The key alias is `flowtest` (CN=Flow Test). It is NOT in this repo. Never commit it.
Keep it in the owner's vault, entries "Flow Android signing keystore" (base64) and
"Flow Android signing password". The earlier original key (com.jo0sef.flow, up to 1.5.21)
is lost, which is why the package id changed.

## Releases and the in-app updater

Releases go to https://github.com/Jo0sef/Flow/releases. The app (`Updater`) asks GitHub for
`/releases?per_page=30`, skips drafts and prereleases, takes the highest tag that has an
`.apk` asset (prefers a name containing "android"), and prompts if the tag is higher than its
own versionName. Rules for a release:
- tag `vX.Y.Z`, higher than the installed version
- attach the APK named like `Flow-android-X.Y.Z.apk`
- the iPhone ipa on another release is ignored (no .apk)
The prompt text only shows the tag. The release body is not shown in the app.

## 1.5.62

Changes since 1.5.59. Package `com.jo0sef.flow2`, code 68, same signing key.

- Back: swipe back follows the reading direction. `BackSwipe.java` is called from a `dispatchTouchEvent` override in `MainActivity` (added in smali) and pops on a swipe that starts at the right edge and moves left in Arabic, or starts at the left edge and moves right in English: 48dp edge zone, 34% of the width to go back mid-drag, 60dp or a fast flick on release, and the movement must be mostly horizontal. Anything that does not qualify is passed through untouched, so lists, the player and the browser keep their own gestures. In Arabic the left edge is also claimed away from the system back gesture with `setSystemGestureExclusionRects`, so going back is the right edge only; English leaves the system gesture alone.

## 1.5.59

Changes since 1.5.58. Package `com.jo0sef.flow2`, code 65, same signing key.

- Files: the green Select tile turns red while select mode is on and back to green when it is off (`SelectTools.paintTile`, which recolours the tile tagged `seltile` in `FilesScreen.build`), so the active mode is visible at a glance.

## 1.5.58

Changes since 1.5.57. Package `com.jo0sef.flow2`, code 64, same signing key.

- Files: the top-right text button is a toggle again, shown whenever select mode is on. It reads "Select all" while nothing is ticked and "Deselect all" once something is, and tapping it ticks everything or clears the selection (`SelectTools.filesToggle`). Leaving select mode is the green Select tile.

## 1.5.57

Changes since 1.5.53. Package `com.jo0sef.flow2`, code 63, same signing key.

- Files: a Move / Copy / Delete bar floats above the tab bar while anything is selected (`java/com/jo0sef/flow/FileActions.java`). Move and Copy open the folder chooser and apply to the whole selection at once; name clashes still get " (2)". The bar lives in the Files screen's own root so it hides with the screen, and `MainActivity.updateContentMargin` already lifts the content clear of the tab bar and the mini player.
- Files: the top-right button no longer deletes. `FilesScreen.barTapped` calls `FileActions.barTapped`, which leaves select mode and clears the selection. "Deselect all" is the only text button and it appears only while something is selected (`SelectTools.filesBar`); Done is gone.
- Files: the title keeps the folder name in select mode instead of turning into a "Delete (n)" label.
- Trash and Tools: `AppBg.paint` puts a `Ui$Aurora` behind the overlay instead of the flat `S.bg()` colour, so they match the rest of the app (and stay solid black in the app's pure black mode, like every other screen).

## 1.5.53

Changes since 1.5.35 (1.5.36 to 1.5.52 were test builds, all included). Package `com.jo0sef.flow2`, code 59, same signing key.

- Convert is MP3 only (video or audio in, MP3 out). Encoder: `Mp3Enc.java` and `Mp3Tool.java` with the LAME port in `java/ru/wowa/jump3r` (LGPL, headers kept).
- Remove background can be started from the picker directly. Alpha handling fixed, and a real error is shown when no transparency results.
- Downloads and tool outputs are saved automatically to the `Flow` folder in internal storage (`/storage/emulated/0/Flow`). Files are copied only when they stop growing, through a temp name and a rename, and each file is saved once.
- Deleting in the app and deleting in the Flow folder stay in sync (through the Trash).
- Manual "Save to device" goes to the root of the Flow folder.
- Ringtone works with any audio: AAC is copied as is, other formats are re-encoded to AAC.
- Not tested on a device by the maintainer tooling; the owner tested the builds on his phone.

## 1.5.35

Changes since 1.5.31 (1.5.32 to 1.5.34 were test builds, all included):

- YouTube playlists: pasting a playlist link opens a picker (`PlaylistFlow.java`, reusing `PickerView`). Pick videos, then they download one by one. Extractor: `youtubePlaylist` (InnerTube browse, paged).
- YouTube Mix: Mix links (`list=RD...`) load up to 50 videos through the "next" API. A watch link that carries a Mix asks "This video only" or "Mix". "My Mix" (`RDMM`) needs a login and shows a message.
- Age-restricted videos: a clear message (English or Arabic, follows the app language). In a playlist they are skipped and counted.
- Select all in Files, and a select mode in Downloads (`SelectTools.java`). Deleting from Downloads no longer deletes the files.
- Instagram: more tolerant parsing, backslashes and `&amp;` stripped from links. Extractors `FLOW_VERSION` 15.
- Same signing key as 1.5.31, so it installs as an update.

## 1.5.31

Changes since 1.5.26 (1.5.27 to 1.5.30 were test builds, all included):

- Player engine: Media3 ExoPlayer 1.3.1 replaces the platform `MediaPlayer` for playback. `ExoMP` extends `MediaPlayer`, so `Player.smali` only changed one `new-instance`. Playback speed now takes effect (the old `MediaPlayer` ignored it on the owner's emulator).
- Notification: previous, play/pause, next and a speed button, with a media session (lock screen and headset controls). `PlayService.java` replaces the smali class.
- Background audio: the player is not paused when the app is minimized (`MainActivity.onStop` only detaches the video surface); `PlayService` runs as a foreground service and ExoPlayer holds a wake lock. Only inspected in code, see "Not verified".
- Root cause of the earlier speed/title/"no media" symptoms: `ecj` inlined the initial values of `Player` static fields (`path`, `title`, `speed`, ...) into the Java classes, so Java code never saw the values set later. Those initial values are removed from `Player.smali` and set in `<clinit>` instead. Rule: a smali static field that Java reads must not have an initial value.
- Build: `build.sh` fetches the jars in `libs.txt` and writes several dex files. APK is about 11.5 MB (was 9.0 MB).

## 1.5.26

- Player speed button: cycles 0.5x, 0.75x, 1x, 1.25x, 1.5x, 2x and wraps. The current speed is kept in `PlayerView.curSpeed`, so the label and the next step no longer depend on `Player.speed` alone.
- The speed is applied to the one `MediaPlayer` (`Player.mp`) with `getPlaybackParams()`/`setPlaybackParams()`, read back, and retried once. A paused player stays paused.
- A `MediaPlayer` error within 3 seconds of a speed change no longer marks the player as not prepared (`Player.lambda$start$4` calls `PlayerView.onPlayerError`), and a toast reports it.
- Known limit: some Android layers on PC (emulators) accept the speed but play at 1x. On those, speed has no effect. Not confirmed on a real phone yet.
- 1.5.24 and 1.5.25 were short-lived test builds; their changes are included.

## 1.5.24

- Player speed button cycles 0.5x, 0.75x, 1x, 1.25x, 1.5x, 2x (`PlayerView.java`); Settings > Default speed has the same six options (`SettingsScreen.smali`, method `player` and its lambda).

## What was changed from 1.5.21

1. Player (`PlayerView.java`): re-lays out on every size change; compact landscape controls
   that auto-hide (tap video to show); immersive full screen in landscape; video scaled to
   cover the screen in landscape unless that would crop more than 30%.
2. Package id `com.jo0sef.flow2` and provider authority `com.jo0sef.flow2.files`
   (manifest, `FileProv.smali`), so it installs next to the old app.
3. `OldNotice.java`: one-time Arabic dialog if `com.jo0sef.flow` is installed; the manifest
   has a `<queries>` entry and `REQUEST_DELETE_PACKAGES` for it. Called from `MainActivity.smali`.

Compile Java with `-encoding UTF-8`, otherwise Arabic strings turn into "?".

## Not verified

Nothing here has an automated test. Behavior was checked by the owner on a phone for 1.5.23
(rotation and full screen) and, for 1.5.31, on an Android 12 emulator (title, next/previous and speed work). The 1.5.32 to 1.5.35 features were checked by the owner on Android; extractors were also run in Node against live YouTube. Background audio with the screen off and the notification on a real phone were not tested; everything else was verified by inspection only.
