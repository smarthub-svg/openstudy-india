#!/usr/bin/env python3
"""Validate OpenStudy India JSON content packs using only Python's stdlib."""

from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path
from typing import Any

ID_PATTERN = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)*$")
SUPPORTED_LANGUAGES = {"en", "hi"}


def _is_nonempty_text(value: Any) -> bool:
    return isinstance(value, str) and bool(value.strip())


def _validate_bilingual(value: Any, location: str) -> list[str]:
    errors: list[str] = []
    if not isinstance(value, dict):
        return [f"{location}: expected an object with en and hi text"]
    for language in ("en", "hi"):
        if not _is_nonempty_text(value.get(language)):
            errors.append(f"{location}.{language}: expected non-empty text")
    return errors


def validate_question(question: Any, pack_languages: list[str], location: str) -> list[str]:
    if not isinstance(question, dict):
        return [f"{location}: expected an object"]
    errors: list[str] = []

    question_id = question.get("id")
    if not isinstance(question_id, str) or not ID_PATTERN.fullmatch(question_id):
        errors.append(f"{location}.id: expected lowercase kebab-case ID")

    if question.get("kind") != "single_choice":
        errors.append(f"{location}.kind: unsupported question kind")
    classification = question.get("classification")
    if not isinstance(classification, str) or classification not in {"practice", "pyq"}:
        errors.append(f"{location}.classification: expected practice or pyq")

    for field in ("prompt", "explanation"):
        errors.extend(_validate_bilingual(question.get(field), f"{location}.{field}"))

    options = question.get("options")
    option_ids: list[str] = []
    if not isinstance(options, list) or len(options) < 2:
        errors.append(f"{location}.options: expected at least two options")
    else:
        for index, option in enumerate(options):
            option_location = f"{location}.options[{index}]"
            if not isinstance(option, dict):
                errors.append(f"{option_location}: expected an object")
                continue
            option_id = option.get("id")
            if not _is_nonempty_text(option_id):
                errors.append(f"{option_location}.id: expected non-empty text")
            else:
                option_ids.append(option_id)
            errors.extend(_validate_bilingual(option.get("text"), f"{option_location}.text"))
        if len(option_ids) != len(set(option_ids)):
            errors.append(f"{location}.options: option IDs must be unique")

    correct_ids = question.get("correct_option_ids")
    if not isinstance(correct_ids, list) or not correct_ids:
        errors.append(f"{location}.correct_option_ids: expected at least one option ID")
    elif any(not isinstance(item, str) or item not in option_ids for item in correct_ids):
        errors.append(f"{location}.correct_option_ids: each ID must match an option")
    elif len(correct_ids) != len(set(correct_ids)):
        errors.append(f"{location}.correct_option_ids: IDs must be unique")

    difficulty = question.get("difficulty")
    if not isinstance(difficulty, str) or difficulty not in {"easy", "medium", "hard"}:
        errors.append(f"{location}.difficulty: expected easy, medium, or hard")
    if not isinstance(question.get("source"), list) or not question["source"] or any(
        not _is_nonempty_text(source) for source in question["source"]
    ):
        errors.append(f"{location}.source: expected one or more non-empty references")
    if not _is_nonempty_text(question.get("license")):
        errors.append(f"{location}.license: expected reuse terms")

    verification = question.get("verification")
    if not isinstance(verification, dict) or not isinstance(verification.get("status"), str) or verification.get("status") not in {
        "unverified",
        "verified",
    }:
        errors.append(f"{location}.verification.status: expected unverified or verified")
    elif classification == "pyq":
        required_pyq_fields = ("exam", "year", "date", "shift", "reviewer")
        missing = [field for field in required_pyq_fields if verification.get(field) in (None, "")]
        if verification.get("status") != "verified" or missing:
            errors.append(
                f"{location}: PYQs require verified status and exam/year/date/shift/reviewer metadata"
            )
        if not any("http://" in source or "https://" in source for source in question.get("source", [])):
            errors.append(f"{location}: PYQs require a checkable source URL")
    elif isinstance(verification, dict) and verification.get("status") == "verified":
        errors.append(f"{location}: practice questions cannot be marked as verified PYQs")

    for language in pack_languages:
        if language not in SUPPORTED_LANGUAGES:
            errors.append(f"{location}: unsupported language code {language!r}")
    return errors


def validate_note(note: Any, location: str) -> list[str]:
    if not isinstance(note, dict):
        return [f"{location}: expected an object"]
    errors: list[str] = []
    note_id = note.get("id")
    if not isinstance(note_id, str) or not ID_PATTERN.fullmatch(note_id):
        errors.append(f"{location}.id: expected lowercase kebab-case ID")
    for field in ("title", "body", "flashcard_front"):
        errors.extend(_validate_bilingual(note.get(field), f"{location}.{field}"))
    if not isinstance(note.get("source"), list) or not note["source"] or any(
        not _is_nonempty_text(source) for source in note["source"]
    ):
        errors.append(f"{location}.source: expected one or more non-empty references")
    if not _is_nonempty_text(note.get("license")):
        errors.append(f"{location}.license: expected reuse terms")
    return errors


def validate_pack(path: Path) -> tuple[list[str], list[str]]:
    """Return validation errors and question IDs for one JSON pack."""
    try:
        data = json.loads(path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as error:
        return [f"{path}: {error}"], []
    if not isinstance(data, dict):
        return [f"{path}: expected a JSON object"], []

    errors: list[str] = []
    if data.get("schema_version") != 1:
        errors.append(f"{path}: schema_version must be 1")
    pack_id = data.get("pack_id")
    if not isinstance(pack_id, str) or not ID_PATTERN.fullmatch(pack_id):
        errors.append(f"{path}: pack_id must be lowercase kebab-case")
    if not isinstance(data.get("license"), str) or not data["license"].strip():
        errors.append(f"{path}: pack license must be stated")
    languages = data.get("language_codes")
    if not isinstance(languages, list) or not languages:
        errors.append(f"{path}: language_codes must be a non-empty array")
        languages = []
    elif (
        any(not isinstance(lang, str) for lang in languages)
        or len(languages) != len(set(languages))
        or any(lang not in SUPPORTED_LANGUAGES for lang in languages)
    ):
        errors.append(f"{path}: language_codes must be unique supported values (en, hi)")
    errors.extend(_validate_bilingual(data.get("title"), f"{path}.title"))

    questions = data.get("questions")
    ids: list[str] = []
    if not isinstance(questions, list):
        errors.append(f"{path}: questions must be an array")
    else:
        for index, question in enumerate(questions):
            errors.extend(validate_question(question, languages, f"{path}.questions[{index}]"))
            if isinstance(question, dict) and isinstance(question.get("id"), str):
                ids.append(question["id"])
        if len(ids) != len(set(ids)):
            errors.append(f"{path}: question IDs must be unique within a pack")
    notes = data.get("notes", [])
    note_ids: list[str] = []
    if not isinstance(notes, list):
        errors.append(f"{path}: notes must be an array when present")
    else:
        for index, note in enumerate(notes):
            errors.extend(validate_note(note, f"{path}.notes[{index}]"))
            if isinstance(note, dict) and isinstance(note.get("id"), str):
                note_ids.append(note["id"])
        if len(note_ids) != len(set(note_ids)):
            errors.append(f"{path}: note IDs must be unique within a pack")
    if len(ids + note_ids) != len(set(ids + note_ids)):
        errors.append(f"{path}: content IDs must be unique across questions and notes")
    return errors, ids + note_ids


def validate_content(root: Path) -> list[str]:
    files = sorted(root.glob("*.json"))
    if not files:
        return [f"{root}: no JSON content packs found"]
    errors: list[str] = []
    seen: dict[str, Path] = {}
    for path in files:
        pack_errors, question_ids = validate_pack(path)
        errors.extend(pack_errors)
        for question_id in question_ids:
            if question_id in seen:
                errors.append(
                    f"{path}: duplicate content ID {question_id!r}; first used in {seen[question_id]}"
                )
            else:
                seen[question_id] = path
    return errors


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--content-dir", type=Path, default=Path(__file__).resolve().parents[1] / "content")
    args = parser.parse_args()
    errors = validate_content(args.content_dir)
    if errors:
        print("Content validation failed:")
        for error in errors:
            print(f"- {error}")
        return 1
    print(f"Content validation passed: {len(list(args.content_dir.glob('*.json')))} pack(s).")
    return 0


if __name__ == "__main__":
    sys.exit(main())
