# Contributing

Thank you for helping make free exam-preparation tools more useful. This project is early-stage; check `DEVELOPMENT_STATUS.md` and existing issues before starting a large change.

## Ways to contribute

- Improve application code, accessibility, documentation, or tests.
- Submit original learning content with trustworthy references and clear reuse rights.
- Review translations for meaning and natural language.
- Report reproducible bugs or suggest focused improvements.

## Before opening a pull request

1. Open an issue for large changes so the scope and content/licensing questions can be discussed.
2. Keep changes focused and explain the user problem they solve.
3. Add tests for changed behavior when an app implementation exists.
4. For content, follow `docs/CONTENT_GUIDELINES.md` and validate the JSON pack locally.
5. Do not include commercial textbook material, paid coaching content, or unlicensed question-bank text.
6. Never commit secrets, private documents, or real student data.

## Local checks

Run `python scripts/validate_content.py` for content changes. Once the Flutter scaffold is available, run the commands in `docs/TESTING.md` before submitting code.

Pull requests should describe the change, tests run, known limitations, and any content sources or licences. Maintainers may request revisions or decline content that cannot be verified or legally reused.
