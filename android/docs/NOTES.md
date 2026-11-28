# Notes

- Decompile commands used: `apktool d Flow-android-1.5.21.apk`, `jadx -d out Flow-android-1.5.21.apk`.
- The original 1.5.21 APK is not in this repo. Its source of truth was the GitHub release v1.5.21 (deleted).
- Native lib: TensorFlow Lite (arm64-v8a, armeabi-v7a, x86, x86_64). Assets: extractors.js, deeplab.tflite, ar.json.
- Extractors (site scrapers) update separately from the app; see extractors.js in the iOS/main repo.
