# SPDX-License-Identifier: MIT
"""Tests for the approved-text governance check (tracker #214, review note 7), not the Obelisk model.

Each test builds a scratch git repository: a commit on main holding the four approved files, a change record and the
approvals, then a work branch where the edit under test is made.
"""
import json
import subprocess
import tempfile
import unittest
from pathlib import Path

import check_governance as governance

GIT = ["git", "-c", "user.name=fixture", "-c", "user.email=fixture@example.invalid", "-c", "commit.gpgsign=false"]


def git(root, *args):
    return subprocess.run([*GIT, "-C", str(root), *args], check=True, capture_output=True, text=True).stdout


def approvals(*keys, verbatim="yes"):
    return "".join(json.dumps({"key": k, "order": i, "verbatim": verbatim}) + "\n" for i, k in enumerate(keys))


class GovernanceTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name).resolve() / "repo"
        files = {
            "theory/CURRENT-POSITION.md": "Approved words. [W-001]\n",
            "theory/THEORY.md": "Editorial explanation.\n",
            "theory/formalization/RULES.md": "| A1 | rule |\n",
            "theory/APPROVALS.jsonl": approvals("W-001"),
            "theory/changes/TC-001-first.md": "# TC-001\n",
            "notes.md": "not approved text\n",
        }
        for rel, text in files.items():
            (self.root / rel).parent.mkdir(parents=True, exist_ok=True)
            (self.root / rel).write_text(text, encoding="utf-8")
        git(self.root, "init", "-q", "-b", "main")
        git(self.root, "add", "-A")
        git(self.root, "commit", "-q", "-m", "base")
        git(self.root, "checkout", "-q", "-b", "work")

    def write(self, rel, text):
        (self.root / rel).parent.mkdir(parents=True, exist_ok=True)
        (self.root / rel).write_text(text, encoding="utf-8")

    def check(self):
        return governance.check(self.root)

    def test_unchanged_and_unrelated_edits_pass(self):
        self.assertEqual(self.check()[0], 0)
        self.write("notes.md", "edited\n")
        code, lines = self.check()
        self.assertEqual(code, 0, lines)
        self.assertIn("PASS: the approved text is unchanged since the base", lines)
        self.assertIn("base: the merge-base of HEAD with main", lines[0])

    def test_each_approved_file_edited_alone_fails(self):
        for rel in governance.APPROVED_TEXT[:3]:
            with self.subTest(rel=rel):
                original = (self.root / rel).read_text(encoding="utf-8")
                self.write(rel, original + "A new sentence.\n")
                code, lines = self.check()
                self.assertEqual(code, 1, lines)
                self.assertTrue(any(l.startswith(f"FAIL: {governance.FAIL_LINE}: {rel}") for l in lines), lines)
                self.write(rel, original)

    def test_edited_existing_approval_row_alone_fails(self):
        self.write("theory/APPROVALS.jsonl", approvals("W-001", verbatim="changed words"))
        code, lines = self.check()
        self.assertEqual(code, 1, lines)

    def test_committed_edit_without_a_record_still_fails(self):
        self.write("theory/THEORY.md", "Changed formula.\n")
        git(self.root, "commit", "-q", "-am", "edit")
        code, lines = self.check()
        self.assertEqual(code, 1, lines)

    def test_edit_with_a_new_or_changed_change_record_passes(self):
        self.write("theory/CURRENT-POSITION.md", "Approved words. [W-001]\nMore. [W-001]\n")
        self.write("theory/changes/TC-002-second.md", "# TC-002\n")
        self.assertEqual(self.check()[0], 1, "an untracked record counts for nothing")
        git(self.root, "add", "theory/changes/TC-002-second.md")
        code, lines = self.check()
        self.assertEqual(code, 0, lines)
        self.assertIn("change records added or modified in that range: theory/changes/TC-002-second.md", lines)
        git(self.root, "rm", "-q", "--cached", "theory/changes/TC-002-second.md")
        self.write("theory/changes/TC-001-first.md", "# TC-001\n\nApplied.\n")
        self.assertEqual(self.check()[0], 0)

    def test_edit_with_a_new_approval_row_passes(self):
        self.write("theory/CURRENT-POSITION.md", "Approved words. [W-001]\nMore. [W-002]\n")
        self.write("theory/APPROVALS.jsonl", approvals("W-001", "W-002"))
        code, lines = self.check()
        self.assertEqual(code, 0, lines)
        self.assertIn("new approval keys in theory/APPROVALS.jsonl in that range: W-002", lines)
        self.assertTrue(any(l.startswith("PASS (a reminder only)") for l in lines), lines)

    # tracker #214, recheck R2-4 (records/runs/20261113-stable-refs/review.md): what counts, and what this is not.

    def test_a_deleted_change_record_does_not_count(self):
        self.write("theory/THEORY.md", "A changed sentence.\n")
        git(self.root, "rm", "-q", "theory/changes/TC-001-first.md")
        code, lines = self.check()
        self.assertEqual(code, 1, lines)
        self.assertIn("change records added or modified in that range: none", lines)

    def test_an_edited_approval_row_is_not_a_new_approval(self):
        self.write("theory/THEORY.md", "A changed sentence.\n")
        self.write("theory/APPROVALS.jsonl", approvals("W-001", verbatim="words changed by hand"))
        code, lines = self.check()
        self.assertEqual(code, 1, lines)
        self.assertIn("new approval keys in theory/APPROVALS.jsonl in that range: none", lines)

    def test_any_touched_record_satisfies_it_so_it_is_only_a_reminder(self):
        # The limit the recheck names: a record that does not fit the edit (here one space added to an unrelated
        # record) satisfies the check. Review, not this check, says whether the record fits.
        self.write("theory/THEORY.md", "A changed sentence.\n")
        self.write("theory/changes/TC-001-first.md", "# TC-001\n \n")
        code, lines = self.check()
        self.assertEqual(code, 0, lines)
        self.assertIn("does not show that it fits the edit", lines[-1])

    def test_without_main_it_is_not_checked_and_never_uses_heads_first_parent(self):
        # tracker #219, review-219-GR4 finding 3: history_base (shared with claims_register.py) no longer falls back to
        # HEAD's first parent, which made the branch's own last commit the base. With no local main and no remote's
        # main the check says so and exits 2 ("not checked"), which check_all fails; with a remote's main it is used.
        git(self.root, "checkout", "-q", "-b", "other")
        main = git(self.root, "rev-parse", "main").strip()
        git(self.root, "branch", "-q", "-D", "main")
        self.write("theory/THEORY.md", "Changed.\n")
        git(self.root, "commit", "-q", "-am", "edit")
        code, lines = self.check()
        self.assertEqual(code, 2, lines)
        self.assertIn("there is no local main and no remote's main", lines[0])
        self.assertNotIn("first parent", " ".join(lines))
        git(self.root, "update-ref", "refs/remotes/neworigin/main", main)
        code, lines = self.check()
        self.assertEqual(code, 1, lines)
        self.assertIn("neworigin/main", " ".join(lines))

    def test_outside_git_it_is_not_checked(self):
        with tempfile.TemporaryDirectory() as directory:
            code, lines = governance.check(Path(directory))
        self.assertEqual(code, 2)
        self.assertTrue(lines[0].startswith("NOT CHECKED"), lines)


class UntrackedWarningTests(unittest.TestCase):
    # tracker #214, review note 13: `make pins` reads what git tracks, and its last step names what it ignored.
    def test_lists_untracked_files_under_theory_and_run_folders_only(self):
        import io
        import untracked_warning

        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory).resolve()
            for rel in ("theory/conjectures/C-001-tracked.md", "theory/conjectures/C-002-draft.md",
                        "records/runs/20261113-x/RESULTS.md", "elsewhere/new.md"):
                (root / rel).parent.mkdir(parents=True, exist_ok=True)
                (root / rel).write_text("x\n", encoding="utf-8")
            git(root, "init", "-q", "-b", "main")
            git(root, "add", "theory/conjectures/C-001-tracked.md")
            out = io.StringIO()
            self.assertEqual(untracked_warning.main(root, out), 0)
            text = out.getvalue()
            self.assertIn("ignored 2 untracked files", text)
            self.assertIn("  records/runs/20261113-x/RESULTS.md\n  theory/conjectures/C-002-draft.md\n", text)
            self.assertNotIn("C-001", text)
            self.assertNotIn("elsewhere", text)
            git(root, "add", "-A")
            out = io.StringIO()
            self.assertEqual(untracked_warning.main(root, out), 0)
            self.assertEqual(out.getvalue(), "")


if __name__ == "__main__":
    unittest.main()
