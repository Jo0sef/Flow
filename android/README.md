# Flow for Android

Android build of Flow (package `com.jo0sef.flow2`, current 1.5.26, code 32).

## Important: how this project was made

The original Android source was lost. This project was reconstructed from the published
1.5.21 APK, decompiled with apktool (smali and resources) and patched. So:

- `app/` is an apktool project: manifest, resources, assets, native libs and **smali**
  (compiled-code assembly). It is the real source of everything except the player screen.
- `java/` holds ordinary Java source that replaces or adds classes: `PlayerView.java`
  (rewritten player screen) and `OldNotice.java` (one-time "delete the old app" dialog).
  Edit these like normal source.
- `reference/decompiled-java-1.5.21/` is jadx output of the original app, for reading only.
  It does not compile as is. Use it to understand the code, then change the smali in `app/`,
  or write a Java replacement class under `java/` and delete the matching smali files.
- The build (up to 1.5.23) reproduced the published 1.5.23 APK with identical contents for every file except the
  signature block (checked: all entries identical, including both dex files).

The smali tree also has a `com/jo0sef/netscope` package. It was already in the shipped APK.

## Build

Needs JDK 11+, curl, unzip, zip. The script downloads apktool 2.10.0, Android build-tools 34,
platform 33, ecj and dex2jar into `.tools/`.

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
(rotation and full screen); everything else was verified by inspection only.
