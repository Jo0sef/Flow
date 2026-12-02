#!/bin/bash
# Builds an UNSIGNED Flow-unsigned.ipa on Linux (or macOS) with clang+lld and an iPhoneOS SDK.
# SDK: git clone --depth 1 --filter=blob:none --sparse https://github.com/theos/sdks && (cd sdks && git sparse-checkout set iPhoneOS16.5.sdk)
# clang (>=15) + lld: micromamba create -p env -c conda-forge clang=17 lld llvmdev
set -e
SDK=${SDK:?set SDK to the iPhoneOS16.5.sdk path}; CC=${CC:-clang}
$CC -target arm64-apple-ios15.0 -isysroot "$SDK" -fobjc-arc -O2 -Wno-deprecated-declarations -Wno-unguarded-availability-new -c main.m -o main.o
$CC -target arm64-apple-ios15.0 -isysroot "$SDK" -fuse-ld=lld main.o -o Flow \
  -framework UIKit -framework Foundation -framework CoreFoundation -framework QuartzCore -framework CoreGraphics -framework QuickLook \
  -framework UniformTypeIdentifiers -framework WebKit -framework PhotosUI -framework Photos -framework AVFoundation -framework AVFAudio -framework AVKit \
  -framework JavaScriptCore -framework LocalAuthentication -framework Network -framework Vision -framework CoreImage -framework CoreMedia \
  -framework CoreVideo -framework ImageIO -framework AudioToolbox -framework MediaPlayer liblame.a -lz -lsqlite3
rm -rf Payload && mkdir -p Payload/Flow.app && cp Flow Info.plist Payload/Flow.app/ && cp assets/* Payload/Flow.app/
zip -qr Flow-unsigned.ipa Payload && rm -rf Payload
echo "built Flow-unsigned.ipa (unsigned, sideload tool signs it)"
