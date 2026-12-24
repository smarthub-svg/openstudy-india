# Translation guide

English and Hindi are the first supported languages. Keep UI strings in ARB files and educational content in its content pack; do not embed user-visible strings in widgets.

- Preserve meaning, not word-for-word structure.
- Use clear Hindi suitable for learners across regions and define technical terms when needed.
- Keep identifiers, numbers, equations, and references consistent between languages.
- Mark an unfinished translation as missing instead of silently falling back to misleading text.
- Review layout with large font settings and long strings.
- Run localization generation and tests described in `docs/TESTING.md` after changes.
