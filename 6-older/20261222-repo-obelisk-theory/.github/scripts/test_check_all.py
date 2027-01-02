# SPDX-License-Identifier: MIT
"""Offline regression tests for status semantics, logs, and safety boundaries (register/node lanes: tracker #62;
register snapshot, citations and known state: tracker #63/#68)."""
import contextlib
import io
import json
import os
from pathlib import Path
import sys
import tempfile
import types
import unittest
import unittest.mock

import check_all as checks


class LocalCheckTests(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory()
        self.addCleanup(self.temp.cleanup)
        self.base = Path(self.temp.name).resolve()
        self.environment = {k: os.environ[k] for k in ("PATH", "SYSTEMROOT", "WINDIR") if k in os.environ}
        self.environment.update(HOME=str(self.base), PYTHONDONTWRITEBYTECODE="1")
        self.runner = checks.Runner(self.base, 5, self.environment)
        self.output = io.StringIO()
        self.redirect = contextlib.redirect_stdout(self.output)
        self.redirect.__enter__()
        self.addCleanup(self.redirect.__exit__, None, None, None)

    def run_code(self, name, code, **kwargs):
        return self.runner.run("fixture", name, [sys.executable, "-I", "-B", "-c", code], **kwargs)

    def test_status_precedence(self):
        self.assertEqual(checks.status_code(["pass"]), 0)
        self.assertEqual(checks.status_code(["pass", "unavailable"]), 2)
        self.assertEqual(checks.status_code(["unavailable", "fail"]), 1)

    def test_commands_logs_and_summary_preserve_raw_exits(self):
        self.assertEqual(self.run_code("success", "print('real child output')")["status"], "pass")
        self.assertEqual(self.run_code("missing-dependency", "raise SystemExit(2)", probe=True)["status"], "unavailable")
        failed = self.run_code("test-failure", "raise SystemExit(2)")
        self.assertEqual((failed["status"], failed["exit_code"]), ("fail", 2))
        self.assertEqual(self.runner.summary(), 1)
        summary = json.loads((self.base / "summary.json").read_text())
        self.assertEqual(summary["lanes"]["fixture"], {"status": "fail", "exit_code": 1})
        self.assertIn("real child output", (self.base / "fixture-success.log").read_text())
        events = [json.loads(line) for line in (self.base / "events.jsonl").read_text().splitlines()]
        self.assertEqual(events, summary["checks"])

    def test_missing_runtime_is_unavailable_not_a_pass(self):
        row = self.runner.run("fixture", "runtime", [self.base / "no-such-runtime"])
        self.assertEqual((row["status"], row["exit_code"]), ("unavailable", None))
        self.assertEqual(self.runner.summary(), 2)

    def test_timeout_is_failure_not_unavailable(self):
        self.runner.timeout = 0.05
        row = self.run_code("timeout", "import time; time.sleep(10)")
        self.assertEqual((row["status"], row["exit_code"]), ("fail", 124))

    def test_gated_check_does_not_run_after_missing_prerequisite(self):
        marker = self.base / "unexpected"
        row = self.runner.gated("fixture", "gated", [sys.executable, "-c", f"open({str(marker)!r}, 'w').close()"],
                                [{"status": "unavailable"}])
        self.assertEqual(row["status"], "unavailable")
        self.assertIsNone(row["exit_code"])
        self.assertFalse(marker.exists())

    def test_register_only_known_external_closure_is_unavailable(self):
        root = self.base / "repo"
        root.mkdir()
        missing = "\n".join(p + ": missing index" for p in checks.EXTERNAL_INDEXES)
        stale = "\n" + checks.REGISTER_STALE_LINE  # tracker #214: the line now names `make pins`
        self.assertTrue(checks.register_external(1, missing + stale, root))
        self.assertTrue(checks.register_external(1, missing, root))
        self.assertFalse(checks.register_external(1, missing + stale + "\nnew local validation defect", root))
        self.assertFalse(checks.register_external(1, stale, root))
        self.assertFalse(checks.register_external(0, missing + stale, root))
        self.assertFalse(checks.register_external(2, missing + stale, root))
        for path in checks.EXTERNAL_INDEXES:
            target = root / path
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_text("fixture")
        self.assertFalse(checks.register_external(1, missing + stale, root))

    def test_suite_passes_real_tests_but_rejects_empty_and_skipped(self):
        tests = self.base / "tests"
        tests.mkdir()
        (tests / "test_fixture.py").write_text("import unittest\nclass Test(unittest.TestCase):\n def test_ok(self): self.assertTrue(True)\n")
        command = [sys.executable, "-I", "-B", "-c", checks.TEST_SUITE, tests, "test_*.py"]
        self.assertEqual(self.runner.run("fixture", "suite-pass", command)["status"], "pass")
        self.assertEqual(self.runner.run("fixture", "suite-partly-empty", command + ["absent_*.py"])["status"], "fail")
        command[-1] = "absent_*.py"
        self.assertEqual(self.runner.run("fixture", "suite-empty", command)["status"], "fail")
        (tests / "test_fixture.py").write_text("import unittest\n@unittest.skip('missing prerequisite')\nclass Test(unittest.TestCase):\n def test_ok(self): pass\n")
        command[-1] = "test_*.py"
        self.assertEqual(self.runner.run("fixture", "suite-skip", command)["status"], "fail")

    def test_context_guard_blocks_network_and_real_key_path_before_io(self):
        context = self.base / "context"
        context.mkdir()
        tests = self.base / "tests"
        tests.mkdir()
        # No real credentials or network: the hook rejects even these attempted paths.
        (tests / "test_guard.py").write_text(
            "import pathlib, socket, unittest\n"
            "class Test(unittest.TestCase):\n"
            " def test_file(self):\n"
            "  with self.assertRaisesRegex(RuntimeError, 'credential files forbidden'):\n"
            f"   pathlib.Path({str(context / '.env.local')!r}).read_text()\n"
            " def test_dns(self):\n"
            "  with self.assertRaisesRegex(RuntimeError, 'Live network forbidden'):\n"
            "   socket.getaddrinfo('localhost', 443)\n"
            " def test_connect(self):\n"
            "  with socket.socket() as s:\n"
            "   with self.assertRaisesRegex(RuntimeError, 'Live network forbidden'):\n"
            "    s.connect(('127.0.0.1', 1))\n")
        row = self.runner.run("fixture", "context-guard", [sys.executable, "-I", "-B", "-c",
                    checks.CONTEXT_SUITE, context, tests, "test_guard.py"])
        self.assertEqual(row["status"], "pass", (self.base / row["log"]).read_text())

    def test_docs_probe_distinguishes_external_input_from_available_scope(self):
        root = self.base / "repo"
        config = root / ".github/scripts/program_scope.json"
        config.parent.mkdir(parents=True)
        config.write_text(json.dumps({"external": ["../external"]}))
        def probe(name, git_root):
            code = ("from unittest.mock import patch\n"
                    f"with patch('subprocess.check_output', return_value={str(git_root)!r}), patch('shutil.which', return_value='/fixture/git'):\n"
                    f" exec({checks.DOCS_PROBE!r})\n")
            return self.runner.run("fixture", name, [sys.executable, "-I", "-B", "-c", code, root], probe=True)
        missing = probe("docs-missing", self.base)
        self.assertEqual(missing["status"], "unavailable")
        self.assertIn("missing external document input", (self.base / missing["log"]).read_text())
        (self.base / "external").mkdir()
        self.assertEqual(probe("docs-ready", self.base)["status"], "pass")
        outside = probe("docs-outside", root)
        self.assertEqual(outside["status"], "unavailable")
        self.assertIn("outside this Git worktree", (self.base / outside["log"]).read_text())

    # tracker #62: the register-tests lane accepts only pinned outcomes, each with its exact text.
    def write_register_fixture(self, snap="pass", known="known", extra_skip=False, renamed=False):
        folder = self.base / "repo/.github/scripts"
        folder.mkdir(parents=True, exist_ok=True)
        tree = folder.resolve().parents[1] / "../absent-tree"
        body = {"pass": "pass", "fail": "self.fail('new defect')",
                "subtest": "\n  with self.subTest(case=1): self.fail('hidden')"}[snap]
        (folder / "test_fixreg.py").write_text(
            "import unittest\n"
            "class Repo(unittest.TestCase):\n"
            f" def test_known(self): self.assertTrue(False, {known!r})\n"
            "class Ext(unittest.TestCase):\n"
            f" def setUp(self): raise FileNotFoundError(2, 'No such file or directory', {str(tree)!r})\n"
            " def test_ext(self): pass\n"
            "class Snap(unittest.TestCase):\n"
            f" def {'snap_renamed' if renamed else 'test_snap'}(self): {body}\n"
            + (" def test_other(self): pass\n" if renamed else "")
            + (" @unittest.skip('prerequisite')\n def test_skipped(self): pass\n" if extra_skip else ""))
        return folder, tree

    def run_register(self, name, folder, **change):
        config = dict(known_failures={"test_fixreg.Repo.test_known": "AssertionError: False is not true : known"},
                      external_tree="../absent-tree", known_external_errors=["test_fixreg.Ext.test_ext"],
                      required_classes=["test_fixreg.Snap"], required_tests=["test_fixreg.Snap.test_snap"])
        config.update(change)
        row = self.runner.run("fixture", name, [sys.executable, "-I", "-B", "-c", checks.REGISTER_SUITE,
                              folder, "test_fixreg.py", json.dumps(config)])
        return row["status"], (self.base / row["log"]).read_text()

    def test_register_suite_accepts_only_pinned_outcomes(self):
        folder, tree = self.write_register_fixture()
        status, log = self.run_register("reg-pinned", folder)
        self.assertEqual(status, "pass", log)
        self.assertIn("3 run, 1 passed, 1 known failures, 1 known external errors", log)
        self.write_register_fixture(known="reworded")
        self.assertEqual(self.run_register("reg-message-changed", folder)[0], "fail")
        self.write_register_fixture(snap="fail")
        self.assertEqual(self.run_register("reg-new-failure", folder)[0], "fail")
        self.write_register_fixture(snap="subtest")
        status, log = self.run_register("reg-subtest", folder)
        self.assertEqual(status, "fail", log)
        self.assertIn("UNEXPECTED: failure test_fixreg.Snap.test_snap (case=1)", log)
        # #62 review F1: a pin test renamed away (its class still runs another test) fails the lane.
        self.write_register_fixture(renamed=True)
        status, log = self.run_register("reg-pin-renamed", folder)
        self.assertEqual(status, "fail", log)
        self.assertIn("UNEXPECTED: missing test_fixreg.Snap.test_snap -- 'required pin test did not run'", log)
        # The class still ran a test, so the class-level guard alone would have let this pass.
        self.assertNotIn("UNEXPECTED: missing test_fixreg.Snap --", log)
        self.assertIn("test_other (test_fixreg.Snap", log)
        self.write_register_fixture(extra_skip=True)
        self.assertEqual(self.run_register("reg-skip", folder)[0], "fail")
        self.write_register_fixture()
        status, log = self.run_register("reg-class-missing", folder, required_classes=["test_fixreg.Gone"])
        self.assertEqual(status, "fail")
        self.assertIn("required class ran no tests", log)
        self.assertEqual(self.run_register("reg-not-listed", folder, known_external_errors=[])[0], "fail")
        tree.mkdir(parents=True)  # the external tree exists: its absence can no longer excuse the error
        self.assertEqual(self.run_register("reg-tree-present", folder)[0], "fail")
        tree.rmdir()
        status, log = self.run_register("reg-recovered", folder, known_failures={
            "test_fixreg.Repo.test_known": "AssertionError: False is not true : known",
            "test_fixreg.Snap.test_snap": "AssertionError: old"})
        self.assertEqual(status, "pass", log)
        self.assertIn("NOTE: known failure now passes: test_fixreg.Snap.test_snap", log)

    # tracker #214: the register lane holds no pin. The statement check's refused lines are a counted known state; any
    # other difference fails. Plain `check` must pass; stale fails and names `make pins`.
    def test_register_lane_holds_no_pin(self):
        self.assertFalse(hasattr(checks, "REGISTER_SNAPSHOT"))
        import test_claims_register as tests
        for name in ("KNOWN_REGISTER_SHA256", "KNOWN_COMMITTED_MAP", "KNOWN_REBUILD_MAP", "KNOWN_ENTRIES",
                     "KNOWN_AMENDMENTS"):
            self.assertFalse(hasattr(tests, name), name)

    def test_register_statements_accept_only_refused_differences(self):
        # tracker #214, review finding 2: every reading also needs the statement check's count of refused entries not
        # known at the base, and it must be 0.
        unchanged = "register sha256 after: abc (unchanged)\n" + checks.NEW_REFUSED_COUNT + "0"
        line = ("FAIL: {total} differences ({statement} statement, 0 status, 0 approval, {gone} gone, 0 returned, "
                "0 added, 0 duplicate, 0 pointer_missing, {refused} refused)")
        refused_only = line.format(total=19, statement=0, gone=0, refused=19) + "\n" + unchanged
        decide = lambda code, text: checks.register_statements(code, text)
        self.assertEqual(decide(0, "PASS\n" + unchanged)[0], "pass")
        status, reason = decide(1, refused_only.replace(checks.NEW_REFUSED_COUNT + "0", checks.NEW_REFUSED_COUNT + "1"))
        self.assertEqual(status, "fail")                                                # a new refused entry
        self.assertIn("cp_span_approvals", reason)
        self.assertNotIn("make pins`, then", reason)
        self.assertEqual(decide(1, refused_only + "\n  " + checks.NEW_REFUSED_PREFIX + " x")[0], "fail")
        self.assertEqual(decide(1, refused_only.replace(checks.NEW_REFUSED_COUNT + "0", ""))[0], "fail")  # no count
        self.assertEqual(decide(1, refused_only.replace(checks.NEW_REFUSED_COUNT + "0",
                                                        checks.NEW_REFUSED_COUNT + "not checked (git)"))[0], "fail")
        status, reason = decide(1, refused_only)
        self.assertEqual(status, "known")
        self.assertIn("19 refused entries listed in the log", reason)
        self.assertEqual(decide(1, line.format(total=20, statement=1, gone=0, refused=19) + "\n" + unchanged)[0],
                         "fail")                                                         # a changed statement
        self.assertEqual(decide(1, line.format(total=20, statement=0, gone=1, refused=19) + "\n" + unchanged)[0],
                         "fail")                                                         # a row a rebuild would retire
        self.assertEqual(decide(1, line.format(total=20, statement=0, gone=0, refused=19) + "\n" + unchanged)[0],
                         "fail")                                                         # the count does not add up
        self.assertEqual(decide(2, refused_only)[0], "fail")                             # incomplete rebuild
        self.assertEqual(decide(1, refused_only.replace("(unchanged)", "(CHANGED)"))[0], "fail")
        self.assertEqual(decide(0, "PASS")[0], "fail")                                   # no unchanged-register line

    def test_register_plain_must_pass_and_stale_names_make_pins(self):
        self.assertEqual(checks.register_plain(0, "PASS: claims register current")[0], "pass")
        status, reason = checks.register_plain(1, checks.REGISTER_STALE_LINE + "\n")
        self.assertEqual(status, "fail")
        self.assertIn("make pins", reason)
        self.assertEqual(checks.register_plain(1, "a validation defect\n"), ("fail", "see log"))
        self.assertEqual(checks.register_plain(2, checks.REGISTER_STALE_LINE)[0], "fail")
        import claims_register
        self.assertEqual(checks.REGISTER_STALE_LINE, claims_register.STALE_LINE)
        # tracker #214, review findings 1 and 2: the refused-entries file, the history rules and a new refused entry.
        self.assertEqual(checks.REFUSED_STALE_LINE, claims_register.REFUSED_STALE_LINE)
        self.assertEqual((checks.HISTORY_PREFIX, checks.NEW_REFUSED_PREFIX, checks.NEW_REFUSED_COUNT),
                         (claims_register.HISTORY_PREFIX, claims_register.NEW_REFUSED_PREFIX,
                          claims_register.NEW_REFUSED_COUNT))
        self.assertIn("make pins", checks.register_plain(1, checks.REFUSED_STALE_LINE + "\n")[1])
        status, reason = checks.register_plain(1, checks.HISTORY_PREFIX + " CL-001's statement differs\n")
        self.assertEqual(status, "fail")
        self.assertIn("restore it from git", reason)
        status, reason = checks.register_plain(1, checks.REGISTER_STALE_LINE + "\n" + checks.NEW_REFUSED_PREFIX + " x\n")
        self.assertEqual(status, "fail")
        self.assertIn("cp_span_approvals", reason)

    def test_guards_get_their_own_longer_timeout(self):
        # tracker #214, review finding 5: one command's timeout may be raised above --timeout, never lowered below it.
        self.assertGreaterEqual(checks.GUARDS_TIMEOUT, 600)
        self.runner.timeout = 0.05
        row = self.run_code("raised", "import time; time.sleep(0.5)", timeout=5)
        self.assertEqual(row["status"], "pass")
        row = self.run_code("not-lowered", "import time; time.sleep(0.5)", timeout=0.01)
        self.assertEqual((row["status"], row["exit_code"]), ("fail", 124))
        self.assertIn("timeout after 0.05s", row["reason"])

    def test_known_state_counts_toward_pass_and_is_listed(self):
        row = self.runner.run("fixture", "plain", [sys.executable, "-I", "-B", "-c", "raise SystemExit(1)"],
                              classify=lambda code, text: ("known", "KNOWN STATE: fixture reason"))
        self.assertEqual((row["status"], row["exit_code"]), ("known", 1))
        self.assertEqual(self.run_code("ok", "pass")["status"], "pass")
        self.assertEqual(self.runner.summary(), 0)
        summary = json.loads((self.base / "summary.json").read_text())
        self.assertEqual(summary["lanes"]["fixture"], {"status": "pass", "exit_code": 0})
        self.assertEqual(summary["known"], ["fixture/plain: KNOWN STATE: fixture reason"])
        self.assertIn("KNOWN STATE (accepted, not a pass of that check): fixture/plain", self.output.getvalue())

    def test_node_environment_local_external_and_skip(self):
        dependencies = {"markdown-it": "1", "katex": "1"}
        here, external, hook = self.base / "here", self.base / "external/node_modules", self.base / "hook.mjs"
        def make(folder):
            for name in dependencies:
                (folder / name).mkdir(parents=True, exist_ok=True)
                (folder / name / "package.json").write_text("{}")
        base = {"PATH": "/fixture"}
        decide = lambda value, hook=hook: checks.node_test_environment(base, dependencies, here, value, hook)
        self.assertEqual(decide(None), (None, checks.NODE_SKIP))
        self.assertTrue(checks.NODE_SKIP.startswith("SKIP: node tests (set OBELISK_NODE_MODULES="))
        env, reason = decide(str(external))
        self.assertIsNone(env)
        self.assertIn("missing", reason)
        make(external)
        self.assertIn("resolve hook missing", decide(str(external))[1])
        hook.write_text("")
        self.assertIn("not an absolute path", decide("external/node_modules")[1])
        env, source = decide(str(external))
        self.assertEqual(env, dict(base, OBELISK_NODE_MODULES=str(external), NODE_OPTIONS="--import " + hook.as_uri()))
        self.assertEqual(source, f"OBELISK_NODE_MODULES={external}")
        make(here / "node_modules")  # local dependencies keep the old behaviour: environment unchanged
        self.assertEqual(decide(str(external)), (base, "local node_modules"))
        self.assertTrue(checks.NODE_MODULES_HOOK.is_file(), checks.NODE_MODULES_HOOK)

    def test_skip_is_unavailable_and_listed_in_summary(self):
        self.assertEqual(self.run_code("ok", "pass")["status"], "pass")
        row = self.runner.skip("fixture", "node", checks.NODE_SKIP)
        self.assertEqual((row["status"], row["exit_code"]), ("unavailable", None))
        self.assertEqual(self.runner.summary(), 2)
        summary = json.loads((self.base / "summary.json").read_text())
        self.assertEqual(summary["skipped"], ["fixture/node"])
        self.assertIn("SKIPPED (not run, not a pass): fixture/node", self.output.getvalue())
        self.assertIn(checks.NODE_SKIP, self.output.getvalue())

    def test_run_with_environment_records_additions(self):
        row = self.runner.run("fixture", "env", [sys.executable, "-I", "-B", "-c",
                              "import os; print(os.environ['NODE_OPTIONS'])"],
                              env=dict(self.environment, NODE_OPTIONS="--import fixture"))
        log = (self.base / row["log"]).read_text()
        self.assertEqual(row["status"], "pass", log)
        self.assertIn('environment additions: {"NODE_OPTIONS": "--import fixture"}', log)

    def test_timeout_must_be_finite_and_positive(self):
        for value in ("0", "-1", "nan", "inf"):
            with self.subTest(value=value), contextlib.redirect_stderr(io.StringIO()), self.assertRaises(SystemExit) as error:
                checks.main(["--timeout", value])
            self.assertEqual(error.exception.code, 2)

    def test_existing_evidence_is_not_overwritten(self):
        marker = self.base / "marker"
        marker.write_text("keep")
        with self.assertRaises(FileExistsError):
            checks.main(["--output", str(self.base)])
        self.assertEqual(marker.read_text(), "keep")

    def test_default_package_python_is_the_package_venv_when_present(self):
        # tracker #149: one fixed path, no search; absent, the invoking interpreter (the old default). The expected
        # paths are written out literally for each platform name, not with the code's own expression (review finding 8).
        for name, relative in (("posix", "package/.venv/bin/python3"), ("nt", "package/.venv/Scripts/python.exe")):
            with self.subTest(os_name=name), unittest.mock.patch.object(checks, "os", types.SimpleNamespace(name=name)):
                root = self.base / name
                self.assertEqual(checks.default_package_python(root), Path(sys.executable))
                venv = root / relative
                venv.parent.mkdir(parents=True)
                venv.write_text("")
                self.assertEqual(checks.default_package_python(root), venv)


if __name__ == "__main__":
    unittest.main()
