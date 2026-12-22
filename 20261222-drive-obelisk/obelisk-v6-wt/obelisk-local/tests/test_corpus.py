import itertools
import json
import unittest
from pathlib import Path

from obelisk_local.boundary import Invalid
from obelisk_local.corpus import catalogue
from obelisk_local.registry import dispatch
from obelisk_local.source_vm import SourceVM

ROOT = Path(__file__).resolve().parents[1]


def example(name):
    request = json.loads((ROOT / "examples" / (name + ".json")).read_bytes())
    return dispatch(request["tool"], request["input"])


class CorpusTests(unittest.TestCase):
    def test_catalogue_covers_the_frozen_inputs(self):
        files = catalogue()["files"]
        self.assertEqual(len(files), 1910)
        self.assertEqual(sum("entries" in info for info in files.values()), len(catalogue()["programs"]))
        self.assertEqual(sum(info["kind"] == "lean" for info in files.values()), 917)
        self.assertTrue(all(info["status"] != "proof_pending" for info in files.values()))
        self.assertTrue(
            all(files[str(i)].get("adapter") for i in (1000223, 1000529, 1000554, 1000568, 1001758))
        )
        self.assertEqual(example("corpus_search")["source"], "exchange-memory/evidence/reference.py")

    def test_original_projective_reference(self):
        self.assertEqual(example("corpus_run")["result"], {"rational": ["-5", "3"]})
        r = example("core_interpolation")
        self.assertEqual(r["output"][:4], ["0", "7", None, "5/8"])
        self.assertEqual(
            dispatch("core_interpolation", {"gates": r["gates"], "ports": [1, None, 4, "-2/3", 6]})["output"],
            r["output"],
        )
        with self.assertRaises(Invalid):
            dispatch("core_interpolation", {"table": [[0, 1], [0, 2]]})
        starts = [None, 0, "5/3", -2]
        for goals in itertools.permutations([None, "-2/3", 0, 1]):
            r = dispatch(
                "core_interpolation", {"ports": starts, "table": [list(row) for row in zip(starts, goals)]}
            )
            self.assertEqual(r["output"], [None if v is None else str(v) for v in goals])

    def test_exact_gram_and_terms_compose(self):
        self.assertEqual(example("core_terms")["records"], ["0110", "1010", "1100", "0000"])
        self.assertEqual(example("core_gram")["states"][0]["removal"]["region"], "boundary")
        data = {
            "states": [{"entries": [1, 0, 0, 0], "transport": ["Z", "X", "Z", "X"]}],
            "share": 0,
            "effects": [[1, 0, 0, 0]],
        }
        result = dispatch("core_gram", data)
        self.assertEqual(result["states"][0]["operator"], {"x": "0", "z": "0", "p": 2})
        self.assertEqual(result["records"], [["1"]])
        flow = {
            "steps": [
                {"tool": "core_gram", "input": data},
                {
                    "tool": "core_compile",
                    "input": {"records": {"$step": 0, "path": ["records"]}, "targets": [12]},
                },
            ]
        }
        self.assertIn("decoder", dispatch("problem_flow", flow)["results"][0]["output"]["current"])

    def test_phase_pass_and_disagreement(self):
        result = example("core_link_transport")
        self.assertTrue(result["record_equal_under_duality"])
        self.assertNotEqual(result["product"], result["reverse_product"])
        self.assertEqual(result["determinant"], ["3713/4225", "-2016/4225"])

    def test_cross_language_numerics(self):
        self.assertEqual(example("core_grid")["recovery"]["verdict"], "collision")
        self.assertTrue(all(abs(r["predicted"] - r["actual"]) < 1e-12 for r in example("core_turn")["cases"]))
        self.assertEqual(
            [r["feasible"] for r in example("core_beta_menu")["records"]], [True, True, True, True, False]
        )
        self.assertEqual(example("core_krylov")["minor_mod_prime"], 2)
        r = dispatch("core_krylov", {"prime": 1000003, "pair_size": 5, "powers": 7})
        self.assertEqual(r["ranks"], [5, 9, 13, 17, 21, 25, 29, 30])
        self.assertEqual(example("core_fibonacci")["words"][2]["residues"], [1, 1])

    def test_source_execution_rejects_code_and_forged_capability(self):
        p = {"functions": {}, "constants": {}, "imports": {}}
        with self.assertRaises(Invalid):
            SourceVM(p).call(("method", "anything", "__getattribute__"), [], {})
        for data in [
            {"id": 1000739, "function": "S", "source": "print()"},
            {"id": 1000739, "function": "exec", "args": ["1"]},
            {"id": 1000739, "function": "S", "args": [None, 0, {"rational": ["1", "0"]}]},
            {"id": 1000000, "function": "open", "args": ["/etc/passwd"]},
        ]:
            with self.assertRaises(Invalid):
                dispatch("corpus_run", data)
