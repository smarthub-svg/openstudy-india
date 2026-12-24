# Testing strategy

## Planned coverage

- Unit tests: scoring, negative marking, progress aggregation, duplicate detection, and flashcard scheduling.
- Database tests: schema creation, every migration path, foreign keys, transactions, export/import, and interrupted sessions.
- Widget tests: navigation, answer feedback, large text, language changes, and empty/error states.
- Integration tests: offline study flow and local PDF error handling on supported devices.
- Content tests: JSON schema, IDs, references, licences, duplicate questions, and explicit PYQ verification metadata.

## Commands

Once Flutter source is available, run:

```sh
dart format .
flutter analyze
flutter test
```

For content changes, run:

```sh
python scripts/validate_content.py
```

Do not report checks as passing unless the commands completed successfully. Platform-specific PDF behavior needs device/integration coverage; a unit test alone is not sufficient.
