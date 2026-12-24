# Development status

Last updated: 2026-12-24

## Current milestone: Phase 1 — repository foundation (documentation and content tooling complete)

### Completed

- [x] Inspected the existing repository and retained its Flutter `.gitignore`.
- [x] Replaced the starter README with an honest project overview and current-status statement.
- [x] Created the development plan and phase tracker.
- [x] Add MIT source licence and maintainer/security/contribution documentation.
- [x] Add architecture, database, content, build, test, translation, dependency, and release guides.
- [x] Add JSON content schema, sample original practice questions, and a local validator with unit tests.
- [x] Add GitHub issue/PR templates, Dependabot configuration, and content validation workflow.
- [x] Add Flutter dependency manifest and analyzer configuration.
- [x] Add the first bilingual Material 3 app shell with five destinations.
- [x] Add original offline notes, a small MCQ flow, subject browsing, and a starter flashcard screen.
- [x] Add initial Dart unit/widget tests and Flutter CI workflow.

### Current limitations

- Flutter and Dart SDKs are not installed in the current environment, so Flutter scaffolding, dependency resolution, analysis, and tests cannot run here.
- The Python launcher is not available in this environment; the content validator and its Python tests have not run locally. GitHub Actions will run them after push.
- No app source or Android platform scaffold exists yet. Do not describe planned features as working until implemented and verified.
- No educational questions are verified previous-year questions. The initial content must be clearly labelled as original practice material.

## Phase tracker

- [x] Phase 1: repository setup, architecture, dependencies, and documentation
- [ ] Phase 2: application shell, navigation, themes, and localization (source added; SDK verification pending)
- [ ] Phase 3: SQLite database and content management
- [ ] Phase 4: study notes and MCQ practice
- [ ] Phase 5: mock tests and flashcards
- [ ] Phase 6: formula library and PDF reader
- [ ] Phase 7: progress tracking and community content system
- [ ] Phase 8: security, accessibility, performance, and testing
- [ ] Phase 9: CI, documentation, and Android debug build
- [ ] Phase 10: public release preparation

## Next tasks

1. Generate the Flutter platform scaffold in an environment with the stable Flutter SDK.
2. Add a small bilingual app shell, localization files, theme, and navigation.
3. Compile and test the shell in CI before adding feature modules.
4. Implement database migrations and test them before storing user data.

## Test results

- Not run: Flutter/Dart tools are unavailable in this environment.
- Python content validation and validator tests: not run locally because Python is unavailable; CI is configured to run both.
- Flutter formatting, analysis, and tests: not run locally because Flutter/Dart are unavailable; CI is configured to run them.
- JSON syntax and ARB key parity: passed with Node.js.
- Content sample structure and correct-option references: passed a local PowerShell check; the Python validator itself remains unrun.
