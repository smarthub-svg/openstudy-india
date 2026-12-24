# Dependency policy

The manifest records the foundation dependencies below. Version ranges were checked against the package publishers on 2026-12-24. Resolve and commit `pubspec.lock` only after the Flutter stable SDK is available and dependency resolution succeeds.

| Package | Purpose | Constraint |
| --- | --- | --- |
| `flutter_riverpod` | State management | `^3.5.0` |
| `go_router` | Declarative routing | `^18.2.1` |
| `sqflite` | Local SQLite database | `^2.4.8` |
| `path` | Cross-platform path handling | `^1.9.1` |
| `flutter_localizations` | Flutter localization support | Flutter SDK |
| `intl` | Locale formatting support | Flutter SDK compatible resolution |
| `flutter_lints` | Recommended Flutter lint rules | `^6.0.0` |

Sources: [Riverpod](https://pub.dev/packages/flutter_riverpod), [GoRouter](https://pub.dev/packages/go_router), [sqflite](https://pub.dev/packages/sqflite), [path](https://pub.dev/packages/path), and [flutter_lints](https://pub.dev/packages/flutter_lints).

Prefer Flutter SDK packages or maintained dependencies with compatible platform support. Add a dependency only when a concrete feature needs it. Review licence, maintenance activity, permissions, transitive dependencies, and platform constraints before adoption. Dependabot is configured for Pub and GitHub Actions updates.
