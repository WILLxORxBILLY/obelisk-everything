import json
import unittest
from pathlib import Path
from unittest.mock import patch

from obelisk_local import kernel
from obelisk_local.boundary import Invalid
from obelisk_local.registry import dispatch

ROOT = Path(__file__).resolve().parents[1]
CACHE = ROOT / ".runtime/obelisk-lean"
LEAN = Path(kernel._BINARY).is_file()


def recovery(records, targets):
    return {"tool": "recovery", "input": {"records": records, "targets": targets}}


class KernelTests(unittest.TestCase):
    def setUp(self):
        # Tests run in the development interpreter. Only the private runtime holds the cache.
        patcher = patch.object(kernel, "_CACHE", CACHE)
        patcher.start()
        self.addCleanup(patcher.stop)

    def test_all_guarded_names(self):
        for where, kind, count in [
            ("live", "theorem", 10990),
            ("live", "definition", 5703),
            ("archive", "theorem", 6751),
            ("archive", "definition", 1635),
        ]:
            answer = dispatch("lean_search", {"collection": where, "kind": kind, "limit": 1})
            self.assertEqual(answer["matches"], count)
            self.assertEqual(answer["next_offset"], 1)
        self.assertEqual(dispatch("lean_search", {"query": "^.*$"})["matches"], 0)

    def test_closed_input_surface(self):
        self.assertEqual(len(dispatch("lean_supplement", {})["items"]), 85)
        with patch.object(kernel, "_lean") as invoke:
            for tool, data in [
                ("lean_declaration", {"name": "Obelisk.recovery_iff_constant_on_fibres\n#eval 1"}),
                ("lean_declaration", {"name": "Nat.add"}),
                ("lean_trials", {"path": "/tmp/file"}),
                ("lean_supplement", {"id": 0}),
                ("lean_supplement", {"id": "../Core.lean"}),
                ("lean_check", {"tool": "lean_check", "input": {}}),
                ("lean_check", {"tool": "recovery", "input": {"source": "by decide"}}),
                ("lean_check", recovery(list(range(97)), [0] * 97)),
            ]:
                with self.subTest(tool=tool), self.assertRaises(Invalid):
                    dispatch(tool, data)
            invoke.assert_not_called()

    def test_no_source_or_label_interpolation(self):
        with patch.object(kernel, "_lean", return_value="'local_support'") as invoke:
            value = "X\n#eval 1"
            result = dispatch("lean_check", recovery([value, value], [value, 2]))
            self.assertEqual(result["pairs"], [[0, 0], [0, 1]])
            self.assertNotIn(value, invoke.call_args.args[0])
        with self.assertRaises(Invalid):
            kernel._checked(CACHE / "Trials.lean", "0" * 64)

    @unittest.skipUnless(LEAN, "requires pinned Lean")
    def test_fresh_finite_replays(self):
        for arguments, expected in [
            (recovery([], []), "recovers"),
            (recovery([0, 0, 1], [0, 0, 2]), "recovers"),
            (recovery([0, 0, 1], [0, 1, 2]), "collision"),
            (json.loads((ROOT / "examples/finite_model.json").read_text()), "collision"),
            (json.loads((ROOT / "examples/analyze.json").read_text()), "collision"),
        ]:
            result = dispatch("lean_check", arguments)
            self.assertTrue(result["verified"])
            self.assertEqual(result["verdict"], expected)
            self.assertIn("'local_support'", result["report"])

    @unittest.skipUnless(LEAN, "requires pinned Lean")
    def test_live_trials_and_source(self):
        result = dispatch("lean_trials", {})
        self.assertEqual(len(set(result["trials"])), 44)
        name = "Obelisk.recovery_iff_constant_on_fibres"
        result = dispatch("lean_declaration", {"name": name, "recheck": True})
        self.assertTrue(result["source_rechecked"])
        self.assertIn(name, result["report"])
        result = dispatch("lean_supplement", {"id": 24})
        self.assertTrue(result["source_rechecked"])
        self.assertIn("Core.induced_right", result["report"])
