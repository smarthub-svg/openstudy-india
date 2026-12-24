import json
import tempfile
import unittest
from pathlib import Path

from validate_content import validate_content, validate_pack


def make_pack(question_id: str = "test-question") -> dict:
    bilingual = {"en": "A test", "hi": "एक परीक्षण"}
    return {
        "schema_version": 1,
        "pack_id": "test-pack",
        "title": bilingual,
        "language_codes": ["en", "hi"],
        "license": "CC-BY-4.0",
        "questions": [
            {
                "id": question_id,
                "kind": "single_choice",
                "classification": "practice",
                "prompt": bilingual,
                "options": [
                    {"id": "a", "text": {"en": "One", "hi": "एक"}},
                    {"id": "b", "text": {"en": "Two", "hi": "दो"}},
                ],
                "correct_option_ids": ["a"],
                "explanation": bilingual,
                "difficulty": "easy",
                "source": ["Original test content"],
                "license": "CC-BY-4.0",
                "verification": {"status": "unverified"},
            }
        ],
    }


class ValidateContentTests(unittest.TestCase):
    def test_sample_content_is_valid(self) -> None:
        root = Path(__file__).resolve().parents[1] / "content"
        self.assertEqual([], validate_content(root))

    def test_duplicate_question_ids_across_packs_are_rejected(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            for filename in ("one.json", "two.json"):
                (root / filename).write_text(json.dumps(make_pack()), encoding="utf-8")
            errors = validate_content(root)
        self.assertTrue(any("duplicate question ID" in error for error in errors))

    def test_pyq_without_verified_source_metadata_is_rejected(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "pack.json"
            pack = make_pack()
            pack["questions"][0]["classification"] = "pyq"
            path.write_text(json.dumps(pack), encoding="utf-8")
            errors, _ = validate_pack(path)
        self.assertTrue(any("PYQs require verified status" in error for error in errors))

    def test_correct_option_must_exist(self) -> None:
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "pack.json"
            pack = make_pack()
            pack["questions"][0]["correct_option_ids"] = ["missing"]
            path.write_text(json.dumps(pack), encoding="utf-8")
            errors, _ = validate_pack(path)
        self.assertTrue(any("each ID must match an option" in error for error in errors))


if __name__ == "__main__":
    unittest.main()
