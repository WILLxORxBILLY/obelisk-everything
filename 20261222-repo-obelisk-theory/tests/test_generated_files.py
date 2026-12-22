"""tracker #214: the generated files `make pins` writes are deterministic and read only what git tracks.

records_index.py writes records/runs/INDEX.md; record_indexes.py adds the missing rows of the record READMEs. Both
must ignore an untracked folder or draft on disk, and a second run must change nothing. Standard library only.
"""

import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / ".github/scripts"))

import record_indexes  # noqa: E402
import records_index  # noqa: E402

C_RECORD = """# C-999 A dummy conjecture for the test

```text
id: C-999
status: open
aliases: []
claim-map: [h1]
lean: [Obelisk/Dummy.lean, Obelisk/Other.lean]
assumptions: []
```

## Statement

Nothing.
"""

README = """# Conjectures

## Index

| ID | Title | Status | Claim-map ids | Lean |
|---|---|---|---|---|
| C-001 | First | open | — | — |
| C-010 | Tenth | open | — | — |

Text after the table.
"""


class RecordIndexRows(unittest.TestCase):
    def test_row_is_made_from_the_heading_and_header(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "C-999-dummy.md"
            path.write_text(C_RECORD, encoding="utf-8")
            self.assertEqual(record_indexes.row_for("C", "C-999", path),
                             "| C-999 | A dummy conjecture for the test | open | h1 | Obelisk/Dummy.lean, Obelisk/Other.lean |")

    def test_rows_go_in_identifier_order_and_existing_rows_stay(self):
        text = record_indexes.insert(README, "C", [("C-999", "| C-999 | x | open | — | — |"),
                                                   ("C-005", "| C-005 | y | open | — | — |")])
        rows = [line.split(" | ")[0] for line in text.splitlines() if line.startswith("| C-")]
        self.assertEqual(rows, ["| C-001", "| C-005", "| C-010", "| C-999"])
        self.assertIn("| C-010 | Tenth | open | — | — |", text)
        self.assertTrue(text.endswith("Text after the table.\n"))

    def test_the_repository_indexes_are_complete(self):
        self.assertEqual(record_indexes.missing_rows(ROOT), {})


class RunIndex(unittest.TestCase):
    def setUp(self):
        self.directory = tempfile.TemporaryDirectory()
        self.addCleanup(self.directory.cleanup)
        self.root = Path(self.directory.name)
        self.runs = self.root / "records/runs"
        for name in ("20261101-tracked/RESULTS.md", "20261101-tracked/data.json", "20261102-draft/RESULTS.md"):
            (self.runs / name).parent.mkdir(parents=True, exist_ok=True)
            (self.runs / name).write_text("tracker #214\n", encoding="utf-8")
        self.tracked = {"records/runs/20261101-tracked/RESULTS.md", "records/runs/20261101-tracked/data.json"}

    def test_only_tracked_folders_and_files_are_listed(self):
        files = records_index.tracked_files(self.root, self.runs, self.tracked)
        self.assertEqual(list(files), ["20261101-tracked"])
        self.assertEqual(sorted(name for name, _ in files["20261101-tracked"]), ["RESULTS.md", "data.json"])
        self.assertTrue(records_index.exists(self.root, self.runs, "20261101-tracked", self.tracked))
        self.assertFalse(records_index.exists(self.root, self.runs, "20261102-draft", self.tracked))

    def test_without_git_every_folder_on_disk_is_listed(self):
        files = records_index.tracked_files(self.root, self.runs, None)
        self.assertEqual(list(files), ["20261101-tracked", "20261102-draft"])

    def test_the_repository_index_is_current(self):
        target = ROOT / "records/runs/INDEX.md"
        self.assertEqual(target.read_text(encoding="utf-8"), records_index.build(ROOT),
                         "records/runs/INDEX.md is out of date: run `make pins`")


if __name__ == "__main__":
    unittest.main()
