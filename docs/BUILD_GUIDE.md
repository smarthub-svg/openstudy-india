# Build guide

## Requirements

Use the current Flutter stable channel and a compatible Dart SDK. Android development requires Android Studio or the Android SDK/command-line tools and an accepted local Android SDK licence. App source is present, but generated Android/iOS platform directories are not yet included.

## Setup

1. Install Flutter using the official guide: https://docs.flutter.dev/get-started/install
2. Run `flutter doctor` and resolve Android toolchain issues.
3. Clone the repository, run `flutter pub get`, then run `flutter gen-l10n` to generate localization files.
4. Use `flutter run` with an Android device or emulator.

## Current repository status

The first Flutter shell and learning sample are present. The Flutter/Dart SDK, generated Android platform directory, and `pubspec.lock` are not yet present in this checkout. Do not expect `flutter run` or an APK build to work until the SDK is installed and the platform scaffold is generated.

## Android release safety

Debug builds need no signing secret. Release signing keys must remain outside Git, use CI secrets only when release automation is explicitly configured, and must never be committed.
