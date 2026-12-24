# OpenStudy India

**Free Education. Open Knowledge. Equal Opportunity.**

OpenStudy India is a planned bilingual, offline-first learning platform for students preparing for SSC, RRB, HSSC, UPSC, banking, police, state PSC and other competitive examinations.

The repository is at the foundation stage. Feature descriptions below are goals; they do not imply that the application is already implemented. Work is tracked in [DEVELOPMENT_STATUS.md](DEVELOPMENT_STATUS.md) and [ROADMAP.md](ROADMAP.md).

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

## Current status

This repository currently contains project documentation and the first content-validation foundation. The Flutter application, database, and learning modules are not yet implemented. See [DEVELOPMENT_STATUS.md](DEVELOPMENT_STATUS.md) for completed work, blockers, and the next tasks.

## Contributing

Read [CONTRIBUTING.md](CONTRIBUTING.md) and [docs/CONTENT_GUIDELINES.md](docs/CONTENT_GUIDELINES.md) before opening a pull request. Content must be original, public domain, or properly licensed, and must include verifiable references. Do not submit copyrighted coaching material or question-bank content without permission.

## Privacy and safety

The intended product is local-first and will not require an account for core study features. See [PRIVACY.md](PRIVACY.md). Imported documents should stay on the user's device by default.

## License

Application source is planned under the MIT License; see [LICENSE](LICENSE). Educational content can have different licences and must declare its own source and reuse terms in its content metadata.
