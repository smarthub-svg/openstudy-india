# Application architecture

## Goals

The app is Android-first, offline-first, modular by feature, and testable without a service account. Presentation code should not issue SQL directly. Educational content stays data-driven so subject packs can be added without changing feature logic.

## Proposed layers

```text
lib/
  app/                 App bootstrap, router, theme, localization setup
  core/                Database, storage, errors, shared utilities
  features/<feature>/
    data/              SQLite and content-pack adapters
    domain/            Models, repositories, and business rules
    presentation/      Screens, widgets, and Riverpod providers
  l10n/                ARB source files and generated localization output
  shared/              Reusable UI components
assets/content/        Validated bundled JSON content
content/               Reviewable community source packs
schemas/               Versioned JSON schemas
```

## Dependency direction

Presentation depends on domain interfaces and providers. Domain rules do not depend on Flutter widgets or SQLite. Data adapters implement repository interfaces. Shared UI must not depend on a specific feature. Keep modules small; add abstractions only where they improve testing or isolate platform details.

## Startup and navigation

Use `ProviderScope` at the app root, a single `MaterialApp.router`, and GoRouter for the five main destinations: Home, Study Notes, Practice, Flashcards, and Profile. Theme, language, and font-size preferences are local and may be changed without registration.

## Offline and content model

Bundled JSON content is validated before use and imported transactionally. SQLite is the source of truth for user progress, bookmarks, personal notes, flashcard scheduling, and test sessions. Content pack updates must be versioned and must not overwrite user-authored data.

## Errors and accessibility

Repositories return typed failures or throw documented storage exceptions that presentation code converts into actionable retry states. Screens must support large text, keyboard/screen-reader semantics, high contrast, and layouts wider than a phone. Network unavailability is a normal state.

## Platform boundaries

Use platform-specific adapters for PDF picking, rendering, and text extraction. Unsupported platform behavior must be surfaced clearly; private documents must not be sent to a remote OCR service.
