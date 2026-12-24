# Database design

## Principles

- Use SQLite through a repository/data layer; UI widgets never issue SQL.
- Enable foreign keys and use transactions for multi-row writes and imports.
- Increment the schema version for every migration and test upgrades from each supported version.
- Keep content identity separate from a user's state so pack updates do not erase bookmarks, notes, or history.
- Store timestamps in UTC ISO-8601 form or integer UTC epoch values consistently; document whichever representation is selected in implementation.

## Planned entities

| Area | Tables |
| --- | --- |
| Preferences | `user_preferences` |
| Curriculum | `examinations`, `subjects`, `chapters`, `study_notes` |
| Questions | `questions`, `question_options`, `practice_sessions`, `question_attempts` |
| Assessment | `mock_tests`, `mock_test_questions`, `mock_test_results`, `mock_test_answers` |
| Revision | `flashcard_decks`, `flashcards`, `review_history` |
| User data | `bookmarks`, `personal_notes`, `study_progress`, `imported_documents` |
| Content distribution | `content_packs` |

## Integrity and indexing

Use stable text IDs from content packs. Add unique indexes for pack ID plus content ID, question option position, and bookmark target. Add indexes for subject/chapter filters, due flashcard reviews, session history, and attempt timestamps after query patterns are implemented. Use cascading deletion only for dependent content rows; user data removal must be explicit and tested.

## Migrations and recovery

Use `sqflite`'s versioned `onCreate`/`onUpgrade` callbacks. Migrations must be ordered, transactional where supported, and safe to rerun through version gating. Interrupted mock tests store answers and timer metadata locally; reopening a session must validate the persisted state before resuming.

## Export and backup

Export a versioned JSON envelope with schema version and content provenance. Validate imports before opening a transaction; reject malformed or unsupported versions without partial writes. Backup/restore behavior must be tested on each supported platform and documented before release.
