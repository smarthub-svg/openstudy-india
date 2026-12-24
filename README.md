# OpenStudy India

**Free Education. Open Knowledge. Equal Opportunity.**

[![Flutter checks](https://github.com/smarthub-svg/openstudy-india/actions/workflows/flutter.yml/badge.svg)](https://github.com/smarthub-svg/openstudy-india/actions/workflows/flutter.yml)
[![Content validation](https://github.com/smarthub-svg/openstudy-india/actions/workflows/content-validation.yml/badge.svg)](https://github.com/smarthub-svg/openstudy-india/actions/workflows/content-validation.yml)

OpenStudy India is a planned bilingual, offline-first learning platform for students preparing for SSC, RRB, HSSC, UPSC, banking, police, state PSC and other competitive examinations.

The repository is at an early foundation stage. A bilingual Flutter shell, local starter notes, and a small original MCQ practice flow are now in source. The database, persistent progress, spaced-repetition scheduling, and the other planned features are not implemented yet. Work is tracked in [DEVELOPMENT_STATUS.md](DEVELOPMENT_STATUS.md) and [ROADMAP.md](ROADMAP.md).

## Mission

Make practical, high-quality exam preparation more accessible to Indian students through free study tools, original educational content, and a welcoming community contribution process.

## Planned features

- English and Hindi interface, with an architecture for additional regional languages
- Offline-first notes, practice questions, flashcards, and progress tracking
- Subject and chapter learning paths
- MCQ practice with explanations, bookmarks, history, and reporting
- Mock tests with local recovery and performance analysis
- Spaced-repetition flashcards
- Searchable mathematics formula library
- Local PDF reading, supported text extraction, and personal notes
- Community content packs with source, licence, validation, and review metadata
- Privacy-friendly local data export and deletion

## Technology

- Flutter and Dart, with Material 3
- Riverpod state management and GoRouter navigation
- SQLite through `sqflite` for Android-first local storage
- Flutter ARB localization and JSON content packs
- GitHub Actions for content checks and, once the app scaffold is present, Flutter checks

## Repository layout

```text
assets/content/     Bundled content consumed by the app
content/            Community-authored source content packs
docs/               Architecture, data, build, and contributor guides
schemas/            JSON schemas for content packs
scripts/            Local validation tools
test/               Dart unit and widget tests (introduced with app code)
integration_test/   End-to-end application tests (introduced with app code)
```

## Getting started

Install the current Flutter stable SDK and Android toolchain, then follow [docs/BUILD_GUIDE.md](docs/BUILD_GUIDE.md). The source tree includes the app shell, but a generated Android platform scaffold and dependency lockfile are still pending. A debug APK is not available yet.

## Current status

The current app has English/Hindi navigation, light/dark/system themes, adjustable text size, 18 subject categories, three original bilingual revision notes, three original bilingual practice questions, and a small flashcard review screen. Preferences and study state currently live only for the running session. The features listed above that are not described here remain planned. See [DEVELOPMENT_STATUS.md](DEVELOPMENT_STATUS.md) for verification results and next tasks.

## Contributing

Read [CONTRIBUTING.md](CONTRIBUTING.md) and [docs/CONTENT_GUIDELINES.md](docs/CONTENT_GUIDELINES.md) before opening a pull request. Content must be original, public domain, or properly licensed, and must include verifiable references. Do not submit copyrighted coaching material or question-bank content without permission.

## Privacy and safety

The intended product is local-first and will not require an account for core study features. See [PRIVACY.md](PRIVACY.md). Imported documents should stay on the user's device by default.

## License

Application source is planned under the MIT License; see [LICENSE](LICENSE). Educational content can have different licences and must declare its own source and reuse terms in its content metadata.
