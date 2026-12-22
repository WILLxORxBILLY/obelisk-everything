# SPDX-License-Identifier: MIT
"""The `obelisk` these tests import is the source of the tree under test (tracker #231; agent-written 2026-11-14).

A working copy that clones package/.venv inherits an editable install whose .pth file names the ROOT folder's
package/src by absolute path, so without PYTHONPATH the tests exercise the root's code and pass or fail on it. This
test fails then, unless the imported copy is byte-identical to this tree's (a clean install of the same source).
"""
import hashlib
import unittest
from pathlib import Path

import obelisk

TREE_SRC = Path(__file__).resolve().parents[1] / "src" / "obelisk"


def _digest(folder: Path) -> dict:
    return {p.relative_to(folder).as_posix(): hashlib.sha256(p.read_bytes()).hexdigest()
            for p in sorted(folder.rglob("*.py")) if "__pycache__" not in p.parts}


class SourceTreeTests(unittest.TestCase):
    def test_obelisk_is_imported_from_the_tree_under_test(self):
        imported = Path(obelisk.__file__).resolve().parent
        if imported == TREE_SRC.resolve():
            return
        self.assertEqual(
            _digest(imported), _digest(TREE_SRC),
            f"obelisk was imported from {imported}, outside the tree under test ({TREE_SRC}), and its source differs. "
            "Run with PYTHONPATH set to this tree's package/src (make test-package does).",
        )


if __name__ == "__main__":
    unittest.main()
