# SPDX-License-Identifier: MIT
"""Guard the package workflow's simple positive path allowlist."""
import ast
import fnmatch
from pathlib import Path
import re
import unittest

ROOT = Path(__file__).resolve().parents[2]
WORKFLOW = ROOT / ".github/workflows/package.yml"


def paths_for(event):
    text = WORKFLOW.read_text(encoding="utf-8")
    match = re.search(r"^  " + event + r":\n((?: {4}[^\n]*\n|\n)*)", text, re.MULTILINE)
    if match is None:
        raise AssertionError(f"Missing workflow event: {event}")
    block = match.group(1)
    if "    paths:\n" not in block:
        return ["**"]
    paths = [ast.literal_eval(value) for value in re.findall(r'^      - ("[^"\n]+")$', block, re.MULTILINE)]
    if not paths:
        raise AssertionError(f"Empty or unsupported path list: {event}")
    # The workflow deliberately uses only positive prefix/** and filename globs.
    if any(path.startswith("!") for path in paths):
        raise AssertionError("Negative patterns require an updated matcher test.")
    if any("/" in path and not path.endswith("/**") for path in paths):
        raise AssertionError("New path patterns require an updated matcher test.")
    return paths


def matches(path, pattern):
    if pattern == "**":
        return True
    if pattern.endswith("/**"):
        return path.startswith(pattern[:-2])
    return "/" not in path and fnmatch.fnmatchcase(path, pattern)


class PackageWorkflowTests(unittest.TestCase):
    def test_package_inputs_trigger_each_event(self):
        changed = ["package/src/obelisk/cli.py", "package/tests/test_installed.py",
                   "package/pyproject.toml", "package/requirements-dev.txt",
                   "package/src/obelisk/examples/synthetic-window.json", "package/LICENSES/MIT.txt",
                   "package/viewer/src/app.js", "package/viewer/package-lock.json",
                   "uv.lock", ".python-version",
                   ".gitignore", "LICENSE.md", "LICENSES/MIT.txt",
                   ".github/scripts/check_package.py", ".github/workflows/package.yml"]
        for event in ("pull_request", "push"):
            patterns = paths_for(event)
            for path in changed:
                with self.subTest(event=event, path=path):
                    self.assertTrue(any(matches(path, p) for p in patterns))

    def test_documentation_does_not_trigger_package_matrix(self):
        changed = ["README.md", "design/README.md", "design/architecture/README.md",
                   "records/README.md", "records/imports/review.lock", "theory/README.md"]
        for event in ("pull_request", "push"):
            patterns = paths_for(event)
            for path in changed:
                with self.subTest(event=event, path=path):
                    self.assertFalse(any(matches(path, p) for p in patterns))

    def test_build_inputs_use_current_layout(self):
        text = WORKFLOW.read_text(encoding="utf-8")
        self.assertIn("run: python -m pip install -r package/requirements-dev.txt", text)
        self.assertIn("run: python -m build --outdir dist package", text)
        self.assertIn("run: python -I -m twine check --strict dist/*", text)
        for path in ("package/pyproject.toml", "package/requirements-dev.txt"):
            self.assertTrue((ROOT / path).is_file(), path)

    def test_proof_reproduction_uses_current_layout(self):
        text = (ROOT / ".github/workflows/proofs.yml").read_text(encoding="utf-8")
        self.assertIn("run: sh theory/proofs/reproduce.sh", text)
        self.assertIn("theory/proofs/lean/lean-toolchain", text)
        self.assertTrue((ROOT / "theory/proofs/reproduce.sh").is_file())

    def test_documentation_workflow_stays_unfiltered(self):
        text = (ROOT / ".github/workflows/architecture.yml").read_text(encoding="utf-8")
        events = text.split("\npermissions:", 1)[0]
        self.assertNotIn("paths:", events)
        self.assertNotIn("paths-ignore:", events)


if __name__ == "__main__":
    unittest.main()
