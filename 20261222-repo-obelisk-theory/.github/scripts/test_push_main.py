# SPDX-License-Identifier: MIT
"""Tests for push_main.sh (tracker #236): it must never report green on a result it could not read.

Each test builds a scratch remote, a root clone on main and a working copy, and puts a stub `gh` first on
PATH whose answers the test scripts call by call. Nothing here touches the network or GitHub.
"""
import os
import stat
import subprocess
import tempfile
import textwrap
import unittest
from pathlib import Path

HERE = Path(__file__).resolve().parent
SCRIPT = HERE / "push_main.sh"

STUB_GH = textwrap.dedent('''\
    #!/bin/sh
    # stub gh: answers `run list` from $GH_SCRIPT/<n>.txt (n counts the --commit listings), `run watch` with 0
    dir="$GH_SCRIPT"
    case "$*" in
      *"run list"*"--commit"*)
        n=$(cat "$dir/count" 2>/dev/null || echo 0); n=$((n + 1)); echo "$n" > "$dir/count"
        [ -f "$dir/fail-listing" ] && exit 1
        f="$dir/$n.txt"; while [ ! -f "$f" ] && [ "$n" -gt 0 ]; do n=$((n - 1)); f="$dir/$n.txt"; done
        [ -f "$f" ] && cat "$f"; exit 0 ;;
      *"run list"*) [ -f "$dir/fail-probe" ] && exit 1; echo "[]"; exit 0 ;;
      *"run watch"*) exit 0 ;;
    esac
    exit 0
''')


def sh(cmd, cwd, env=None):
    return subprocess.run(cmd, cwd=cwd, env=env, capture_output=True, text=True)


class Scratch:
    def __init__(self):
        self.tmp = tempfile.TemporaryDirectory()
        t = Path(self.tmp.name)
        self.remote, self.root, self.work, self.bin, self.gh = t / "remote.git", t / "root", t / "work", t / "bin", t / "gh"
        for d in (self.bin, self.gh):
            d.mkdir()
        sh(["git", "init", "-q", "--bare", "-b", "main", str(self.remote)], t)
        sh(["git", "init", "-q", "-b", "main", str(self.root)], t)
        for args in (["config", "user.email", "t@example.invalid"], ["config", "user.name", "t"],
                     ["remote", "add", "neworigin", str(self.remote)]):
            sh(["git", *args], self.root)
        (self.root / "Makefile").write_text("check:\n\t@true\n")
        scripts = self.root / ".github" / "scripts"
        scripts.mkdir(parents=True)
        (scripts / "check_all.py").write_text("raise SystemExit(0)\n")
        (scripts / "check_ci_parity.py").write_text((HERE / "check_ci_parity.py").read_text())
        (scripts / "push_main.sh").write_text(SCRIPT.read_text())
        sh(["git", "add", "-A"], self.root)
        sh(["git", "commit", "-q", "-m", "base"], self.root)
        sh(["git", "push", "-q", "neworigin", "main"], self.root)
        sh(["git", "worktree", "add", "-q", "-b", "work", str(self.work)], self.root)
        (self.work / "note.md").write_text("a clean line\n")
        sh(["git", "add", "-A"], self.work)
        sh(["git", "commit", "-q", "-m", "work"], self.work)
        self.tip = sh(["git", "rev-parse", "HEAD"], self.work).stdout.strip()
        gh = self.bin / "gh"
        gh.write_text(STUB_GH)
        gh.chmod(gh.stat().st_mode | stat.S_IEXEC)

    def listing(self, n, rows):
        (self.gh / f"{n}.txt").write_text("".join("\t".join(r) + "\n" for r in rows))

    def push(self):
        env = dict(os.environ, PATH=f"{self.bin}:{os.environ['PATH']}", GH_SCRIPT=str(self.gh),
                   OBELISK_PUSH_TEST_REPO="example/scratch", OBELISK_PUSH_TEST_POLL_SECONDS="0")
        return sh(["sh", ".github/scripts/push_main.sh", self.tip], self.work, env)

    def remote_main(self):
        return sh(["git", "rev-parse", "refs/heads/main"], self.remote).stdout.strip()

    def local_main(self):
        return sh(["git", "rev-parse", "refs/heads/main"], self.root).stdout.strip()

    def close(self):
        self.tmp.cleanup()


ARCH, PKG, PROOF = "Architecture checks", "Package checks", "Proof checks"


class PushMainTests(unittest.TestCase):
    def setUp(self):
        self.s = Scratch()
        self.addCleanup(self.s.close)
        self.base = self.s.remote_main()

    def test_all_runs_green_reports_green_and_moves_main(self):
        self.s.listing(1, [("1", "completed", "success", ARCH), ("2", "completed", "success", PKG)])
        out = self.s.push()
        self.assertEqual(out.returncode, 0, out.stdout + out.stderr)
        self.assertIn("GitHub is green", out.stdout)
        self.assertEqual(self.s.remote_main(), self.s.tip)
        self.assertEqual(self.s.local_main(), self.s.tip)

    def test_gh_unreadable_before_the_push_stops_and_pushes_nothing(self):
        (self.s.gh / "fail-probe").write_text("")
        out = self.s.push()
        self.assertEqual(out.returncode, 1, out.stdout + out.stderr)
        self.assertIn("gh cannot read", out.stdout)
        self.assertEqual(self.s.remote_main(), self.base)
        self.assertEqual(self.s.local_main(), self.base)

    def test_no_run_at_all_is_unknown_not_green(self):
        out = self.s.push()
        self.assertEqual(out.returncode, 3, out.stdout + out.stderr)
        self.assertIn("NOT known", out.stdout)
        self.assertNotIn("GitHub is green", out.stdout)

    def test_only_a_filtered_workflows_run_is_unknown(self):
        self.s.listing(1, [("2", "completed", "success", PKG)])
        out = self.s.push()
        self.assertEqual(out.returncode, 3, out.stdout + out.stderr)

    def test_gh_failing_after_the_push_is_unknown(self):
        (self.s.gh / "fail-listing").write_text("")
        out = self.s.push()
        self.assertEqual(out.returncode, 3, out.stdout + out.stderr)
        self.assertEqual(self.s.remote_main(), self.s.tip)

    def test_a_run_that_starts_late_is_waited_for(self):
        self.s.listing(1, [("1", "in_progress", "", ARCH)])
        self.s.listing(3, [("1", "in_progress", "", ARCH), ("3", "queued", "", PROOF)])
        # listings 4 to 7 repeat listing 3 (the list holds still), 8 is read when the waiting starts
        self.s.listing(8, [("1", "completed", "success", ARCH), ("3", "completed", "failure", PROOF)])
        out = self.s.push()
        self.assertEqual(out.returncode, 2, out.stdout + out.stderr)
        self.assertIn("Proof checks: completed / failure", out.stdout)

    def test_a_failed_run_is_red(self):
        self.s.listing(1, [("1", "completed", "success", ARCH), ("2", "completed", "failure", PKG)])
        out = self.s.push()
        self.assertEqual(out.returncode, 2, out.stdout + out.stderr)
        self.assertNotIn("GitHub is green", out.stdout)

    def test_a_cancelled_run_is_red(self):
        self.s.listing(1, [("1", "completed", "cancelled", ARCH)])
        out = self.s.push()
        self.assertEqual(out.returncode, 2, out.stdout + out.stderr)

    def test_a_run_still_in_progress_at_the_end_is_red(self):
        self.s.listing(1, [("1", "in_progress", "", ARCH)])
        out = self.s.push()
        self.assertEqual(out.returncode, 2, out.stdout + out.stderr)

    def test_a_refused_push_leaves_local_main_where_it_was(self):
        hook = self.s.remote / "hooks" / "pre-receive"
        hook.write_text("#!/bin/sh\nexit 1\n")
        hook.chmod(hook.stat().st_mode | stat.S_IEXEC)
        out = self.s.push()
        self.assertNotEqual(out.returncode, 0)
        self.assertEqual(self.s.remote_main(), self.base)
        self.assertEqual(self.s.local_main(), self.base)

    def test_failing_local_checks_stop_before_the_push(self):
        (self.s.work / "Makefile").write_text("check:\n\t@false\n")
        sh(["git", "commit", "-q", "-am", "broken check"], self.s.work)
        self.s.tip = sh(["git", "rev-parse", "HEAD"], self.s.work).stdout.strip()
        out = self.s.push()
        self.assertEqual(out.returncode, 1, out.stdout + out.stderr)
        self.assertIn("make check failed", out.stdout)
        self.assertEqual(self.s.remote_main(), self.base)

    def test_trailing_whitespace_stops_before_the_push(self):
        (self.s.work / "note.md").write_text("a line with a trailing space \n")
        sh(["git", "commit", "-q", "-am", "whitespace"], self.s.work)
        self.s.tip = sh(["git", "rev-parse", "HEAD"], self.s.work).stdout.strip()
        out = self.s.push()
        self.assertEqual(out.returncode, 1, out.stdout + out.stderr)
        self.assertIn("WHITESPACE", out.stdout)
        self.assertEqual(self.s.remote_main(), self.base)

    def test_run_from_the_root_folder_is_refused(self):
        env = dict(os.environ, PATH=f"{self.s.bin}:{os.environ['PATH']}", GH_SCRIPT=str(self.s.gh),
                   OBELISK_PUSH_TEST_REPO="example/scratch", OBELISK_PUSH_TEST_POLL_SECONDS="0")
        out = sh(["sh", ".github/scripts/push_main.sh", "HEAD"], self.s.root, env)
        self.assertEqual(out.returncode, 1)
        self.assertIn("not from the root folder", out.stdout)


if __name__ == "__main__":
    unittest.main()
