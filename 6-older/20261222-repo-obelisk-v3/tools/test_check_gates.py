"""Stdlib tests for tools/check.py gates 4c (INVALID quarantine) and the --lab-python / 6e handling."""
import contextlib
import io
import sys
import tempfile
import unittest
from pathlib import Path
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parent))
import check  # noqa: E402

MANIFEST = '{"verdict": "INVALID", "invalid_reason": "r", "invalidated_by": "a", "status": "explore"}'


def run_gate(files: dict):
    """Build a temporary repo tree with one quarantined experiment plus `files`, run gate 4c on it."""
    with tempfile.TemporaryDirectory() as d:
        root = Path(d)
        q = root / "lab" / "_invalid" / "bad_exp"
        q.mkdir(parents=True)
        (q / "manifest.json").write_text(MANIFEST)
        # Inside the quarantine itself these patterns must be exempt.
        (q / "run.py").write_text("import lab._invalid.bad_exp\nX = 'lab/_invalid'\n")
        for rel, text in files.items():
            f = root / rel
            f.parent.mkdir(parents=True, exist_ok=True)
            f.write_text(text)
        return check.gate_4c_invalid_quarantine(root / "lab", root)


class Gate4cTests(unittest.TestCase):
    def assertFlagged(self, code: str, rel: str = "lab/exp/run.py"):
        errs = run_gate({rel: code})
        self.assertTrue(any(rel in e for e in errs), f"not flagged: {code!r} -> {errs}")

    def test_caught_patterns(self):
        for code in [
            "import lab._invalid.bad_exp\n",
            "from lab._invalid.bad_exp import x\n",
            "from lab import _invalid\n",
            "from lab._invalid import bad_exp\n",
            "from .. import _invalid\n",
            "import importlib\nimportlib.import_module('lab._invalid.bad_exp.run')\n",
            "import importlib.util\nimportlib.util.spec_from_file_location('m', 'lab/_invalid/bad_exp/run.py')\n",
            "from pathlib import Path\np = Path('.') / 'lab' / '_invalid' / 'x.py'\n",
            "import runpy\nrunpy.run_path('../_invalid/bad_exp/run.py')\n",
            "exec(open('lab/_invalid/bad_exp/run.py').read())\n",
            "import sys\nsys.path.insert(0, 'lab/_invalid/bad_exp')\n",
            "import runpy\nrunpy.run_path('..\\\\_invalid\\\\bad_exp\\\\run.py')\n",
            "x = f'lab/_invalid/{1}/run.py'\n",
        ]:
            with self.subTest(code=code):
                self.assertFlagged(code)

    def test_stale_path_to_quarantined_experiment_name(self):
        self.assertFlagged("from pathlib import Path\np = Path('.') / 'lab' / 'bad_exp' / 'run.py'\n")

    def test_import_flagged_outside_lab_too(self):
        self.assertFlagged("from lab import _invalid\n", rel="engine/mod.py")

    def test_benign_code_passes(self):
        benign = {
            "lab/exp/run.py": (
                '"""Docs may mention lab/_invalid/ and lab._invalid freely."""\n'
                "import json\nfrom pathlib import Path\n"
                "# comment about lab/_invalid/bad_exp\n"
                "def is_invalid(x):\n    '''see lab/_invalid/ for quarantined runs'''\n    return x\n"
                "NAMES = ['invalid', 'x_invalid_y', 'is_invalid', 'not_invalid.txt']\n"
                "p = Path('lab') / 'exp' / 'results.json'\n"
            ),
            "engine/mod.py": "S = 'lab/_invalid is outside lab code, strings are not scanned there'\n",
            "lab/exp/notes.md": "See lab/_invalid/bad_exp (INVALID)\n",
        }
        self.assertEqual(run_gate(benign), [])

    def test_inside_quarantine_is_exempt(self):
        self.assertEqual(run_gate({}), [])

    def test_markdown_link_without_invalid_still_flagged(self):
        errs = run_gate({"theory/n.md": "[x](../lab/_invalid/bad_exp/run.py)\n"})
        self.assertTrue(any("theory/n.md" in e for e in errs), errs)

    def test_real_repo_only_known_finding(self):
        errs = check.gate_4c_invalid_quarantine(check.ROOT / "lab")
        self.assertEqual(errs, [])


class LabPythonTests(unittest.TestCase):
    def _main(self, argv):
        buf = io.StringIO()
        with contextlib.redirect_stdout(buf):
            rc = check.main(argv)
        return rc, buf.getvalue()

    def test_missing_argument(self):
        rc, out = self._main(["--lab-python"])
        self.assertEqual(rc, 2)
        self.assertIn("--lab-python requires", out)

    def test_flag_as_argument(self):
        rc, _ = self._main(["--lab-python", "--strict"])
        self.assertEqual(rc, 2)

    def test_nonexistent_path(self):
        rc, out = self._main(["--lab-python", "/nonexistent/python"])
        self.assertEqual(rc, 2)
        self.assertIn("does not exist", out)

    def test_interpreter_without_numpy_is_error(self):
        with tempfile.TemporaryDirectory() as d:
            py = Path(d) / "python"
            py.write_text("#!/bin/sh\nexit 1\n")
            py.chmod(0o755)
            path, errs = check._resolve_numeric_python(str(py))
        self.assertIsNone(path)
        self.assertTrue(any("cannot import numpy" in e for e in errs), errs)

    def test_no_interpreter_found_is_error_naming_fix(self):
        with mock.patch.object(check, "_run_cmd", return_value=(1, "")), mock.patch.object(
            check, "ROOT", Path("/nonexistent-root")
        ), mock.patch.object(Path, "is_file", return_value=False):
            path, errs = check._resolve_numeric_python(None)
        self.assertIsNone(path)
        self.assertTrue(errs and "--lab-python" in errs[0] and ".venv" in errs[0], errs)


if __name__ == "__main__":
    unittest.main()
