# SPDX-License-Identifier: MIT
"""Tests for check_ci_parity.py (tracker #236): each finding it exists for, planted in a scratch repository."""
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
CHECK = HERE / "check_ci_parity.py"


def run(cmd, cwd):
    return subprocess.run(cmd, cwd=cwd, capture_output=True, text=True)


class Scratch:
    def __init__(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.root = Path(self.tmp.name)
        for args in (["init", "-q", "-b", "main"], ["config", "user.email", "t@example.invalid"],
                     ["config", "user.name", "t"], ["config", "core.autocrlf", "false"]):
            run(["git", *args], self.root)
        self.write(".gitattributes", "records/runs/** -whitespace\n")
        self.write("README.md", "clean\n")
        self.commit("base")
        run(["git", "checkout", "-q", "-b", "work"], self.root)

    def write(self, rel, text):
        path = self.root / rel
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text, encoding="utf-8")

    def commit(self, message):
        run(["git", "add", "-A"], self.root)
        run(["git", "commit", "-q", "-m", message], self.root)

    def check(self):
        return run([sys.executable, str(CHECK), str(self.root)], self.root)

    def close(self):
        self.tmp.cleanup()


class CiParityTests(unittest.TestCase):
    def setUp(self):
        self.s = Scratch()
        self.addCleanup(self.s.close)

    def test_clean_branch_passes(self):
        self.s.write("notes.md", "a clean line\n")
        self.s.commit("clean")
        out = self.s.check()
        self.assertEqual(out.returncode, 0, out.stdout + out.stderr)

    def test_trailing_whitespace_in_a_new_commit_fails(self):
        self.s.write("notes.md", "a line with a trailing space \n")
        self.s.commit("whitespace")
        out = self.s.check()
        self.assertEqual(out.returncode, 1, out.stdout)
        self.assertIn("WHITESPACE", out.stdout)
        self.assertIn("notes.md:1", out.stdout)

    def test_trailing_whitespace_in_the_working_tree_fails(self):
        self.s.write("README.md", "clean\nnot clean \n")
        out = self.s.check()
        self.assertEqual(out.returncode, 1, out.stdout)
        self.assertIn("in the working tree", out.stdout)

    def test_verbatim_evidence_in_a_run_folder_is_exempt(self):
        self.s.write("records/runs/x/log.txt", "USES Obelisk.Core : \n")
        self.s.commit("evidence log")
        out = self.s.check()
        self.assertEqual(out.returncode, 0, out.stdout + out.stderr)

    def test_platform_separator_in_a_package_test_fails(self):
        self.s.write("package/tests/test_x.py", "names = [str(p.relative_to(ROOT)) for p in files]\n")
        self.s.commit("separator")
        out = self.s.check()
        self.assertEqual(out.returncode, 1, out.stdout)
        self.assertIn("SEPARATOR package/tests/test_x.py:1", out.stdout)

    def test_other_ways_of_making_platform_text_fail(self):
        cases = {
            "split": "names = [str(\n    p.relative_to(ROOT)) for p in files]\n",
            "variable": "rel = p.relative_to(ROOT)\nname = str(rel)\n",
            "fstring": "name = f'{p.relative_to(ROOT)}'\n",
            "percent": "name = '%s' % p.relative_to(ROOT)\n",
            "relpath": "import os\nname = os.path.relpath(p, ROOT)\n",
            "sep": "import os\nname = 'a' + os.sep + 'b'\n",
        }
        for label, text in cases.items():
            with self.subTest(label):
                self.s.write("package/tests/test_x.py", text)
                self.s.commit(label)
                out = self.s.check()
                self.assertEqual(out.returncode, 1, out.stdout)
                self.assertIn("SEPARATOR package/tests/test_x.py", out.stdout)

    def test_a_relative_path_used_as_a_path_passes(self):
        self.s.write("package/tests/test_x.py",
                     "a = str(p.relative_to(R).as_posix())\nb = (ROOT / p.relative_to(R)).exists()\n"
                     "c = p.relative_to(R).parts\nd = p.relative_to(R).name\n")
        self.s.commit("as a path")
        out = self.s.check()
        self.assertEqual(out.returncode, 0, out.stdout + out.stderr)

    def test_a_named_remote_is_the_one_measured_against(self):
        import tempfile
        other = tempfile.TemporaryDirectory()
        self.addCleanup(other.cleanup)
        run(["git", "init", "-q", "--bare", "-b", "main", other.name], self.s.root)
        run(["git", "remote", "add", "elsewhere", other.name], self.s.root)
        self.s.write("notes.md", "a line with a trailing space \n")
        self.s.commit("whitespace")
        run(["git", "push", "-q", "elsewhere", "work:main"], self.s.root)       # elsewhere/main == HEAD: nothing new there
        run(["git", "fetch", "-q", "elsewhere"], self.s.root)
        self.assertEqual(run([sys.executable, str(CHECK), str(self.s.root), "--remote", "elsewhere"], self.s.root).returncode, 0)
        run(["git", "remote", "add", "neworigin", other.name + "-none"], self.s.root)
        out = run([sys.executable, str(CHECK), str(self.s.root), "--remote", "neworigin"], self.s.root)
        self.assertEqual(out.returncode, 2, out.stdout + out.stderr)              # a named remote without a main: stop

    def test_a_provisioning_line_in_a_comment_does_not_count(self):
        self.s.write(".github/workflows/p.yml", self.GOOD + "      # run: lake exe cache get\n      - run: sh theory/proofs/reproduce.sh\n")
        self.s.commit("comment only")
        out = self.s.check()
        self.assertEqual(out.returncode, 1, out.stdout)
        self.assertIn("provision them first", out.stdout)

    def test_as_posix_in_a_package_test_passes(self):
        self.s.write("package/tests/test_x.py", "names = [p.relative_to(ROOT).as_posix() for p in files]\n")
        self.s.commit("posix")
        out = self.s.check()
        self.assertEqual(out.returncode, 0, out.stdout + out.stderr)

    GOOD = ("name: X\n\non:\n  push:\n    branches: [main]\n\nconcurrency:\n  group: g\n  cancel-in-progress: true\n\n"
            "jobs:\n  a:\n    runs-on: ubuntu-latest\n    timeout-minutes: 30\n    steps:\n      - run: echo ok\n")

    def test_a_complete_workflow_passes(self):
        self.s.write(".github/workflows/x.yml", self.GOOD)
        self.s.commit("workflow")
        out = self.s.check()
        self.assertEqual(out.returncode, 0, out.stdout + out.stderr)

    def test_a_workflow_without_a_time_limit_or_cancellation_fails(self):
        self.s.write(".github/workflows/x.yml", self.GOOD.replace("    timeout-minutes: 30\n", ""))
        self.s.write(".github/workflows/y.yml", self.GOOD.replace("  cancel-in-progress: true\n", ""))
        self.s.commit("workflows")
        out = self.s.check()
        self.assertEqual(out.returncode, 1, out.stdout)
        self.assertIn("WORKFLOW .github/workflows/x.yml: 1 job(s) but 0 `timeout-minutes:`", out.stdout)
        self.assertIn("WORKFLOW .github/workflows/y.yml: no `concurrency:` block", out.stdout)

    def test_a_proof_workflow_that_does_not_provision_the_runner_fails(self):
        build = "      - run: sh theory/proofs/reproduce.sh\n"
        self.s.write(".github/workflows/p.yml", self.GOOD + build)
        self.s.commit("proofs without provisioning")
        out = self.s.check()
        self.assertEqual(out.returncode, 1, out.stdout)
        self.assertIn("provision them first", out.stdout)
        self.s.write(".github/workflows/p.yml", self.GOOD + "      - run: lake exe cache get\n" + build)
        self.s.commit("proofs with provisioning")
        self.assertEqual(self.s.check().returncode, 0)

    def test_no_main_at_all_stops(self):
        run(["git", "branch", "-D", "main"], self.s.root)
        out = self.s.check()
        self.assertEqual(out.returncode, 2, out.stdout + out.stderr)


if __name__ == "__main__":
    unittest.main()
