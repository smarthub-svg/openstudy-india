# Build guide

## Requirements

Use the current Flutter stable channel and a compatible Dart SDK. Android development requires Android Studio or the Android SDK/command-line tools and an accepted local Android SDK licence. This repository does not yet include generated Android/iOS platform directories.

## Setup

1. Install Flutter using the official guide: https://docs.flutter.dev/get-started/install
2. Run `flutter doctor` and resolve Android toolchain issues.
3. Clone the repository and run `flutter pub get` after the Flutter app scaffold and `pubspec.yaml` are committed.
4. Use `flutter run` with an Android device or emulator.

## Current repository status

The Flutter source and platform scaffold are not yet present. Do not expect `flutter run` or an APK build to work until Phase 2 adds them. CI will be extended to build the app after that scaffold is available.

## Android release safety

Debug builds need no signing secret. Release signing keys must remain outside Git, use CI secrets only when release automation is explicitly configured, and must never be committed.
