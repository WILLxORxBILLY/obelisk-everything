"""Exhaustive checks of small binary carriers and trace laws."""

import unittest
from itertools import product
from random import Random

from obelisk_local.composition import composition, composition_trace

TABLE = [[0, 0, 0], [0, 0, 2], [0, 0, 0]]
OBS = [0, 0, 1]


class CompositionTests(unittest.TestCase):
    def test_the_three_record_witness_and_transpose(self):
        r = composition({"table": TABLE, "observations": OBS, "pair": [0, 1]})
        self.assertFalse(r["right"]["congruent"])
        self.assertTrue(r["left"]["congruent"])
        self.assertEqual(r["minimum_states"], 3)
        self.assertEqual(r["witness"]["contexts"], [{"side": "right", "state": 2}])
        t = composition({"table": [list(col) for col in zip(*TABLE)], "observations": OBS})
        self.assertFalse(t["left"]["congruent"])
        self.assertTrue(t["right"]["congruent"])
        self.assertEqual(t["witness"]["contexts"], [{"side": "left", "state": 2}])

    def test_context_congruence_against_direct_substitution(self):
        rng = Random(331)
        for n in (2, 3, 4, 5):
            for _ in range(70):
                table = [[rng.randrange(n) for _ in range(n)] for _ in range(n)]
                obs = [rng.randrange(2) for _ in range(n)]
                x, y = rng.randrange(n), rng.randrange(n)
                r = composition({"table": table, "observations": obs, "pair": [x, y]})
                cls = r["classes"]
                well_defined = True
                for a, b, c, d in product(range(n), repeat=4):
                    if obs[a] == obs[b] and obs[c] == obs[d] and obs[table[a][c]] != obs[table[b][d]]:
                        well_defined = False
                    if cls[a] == cls[b] and cls[c] == cls[d]:
                        self.assertEqual(cls[table[a][c]], cls[table[b][d]])
                        self.assertEqual(cls[table[a][c]], r["quotient_table"][cls[a]][cls[c]])
                self.assertEqual(r["observation_sufficient"], well_defined)
                if cls[x] != cls[y]:
                    for ctx in r["witness"]["contexts"]:
                        z = ctx["state"]
                        if ctx["side"] == "right":
                            x, y = table[x][z], table[y][z]
                        else:
                            x, y = table[z][x], table[z][y]
                    self.assertNotEqual(obs[x], obs[y])
                else:
                    self.assertIsNone(r["witness"]["word"])

    def test_closure_operands_and_laws(self):
        table = [[(x + y) % 6 for y in range(6)] for x in range(6)]
        r = composition(
            {
                "table": table,
                "observations": [0, 1] * 3,
                "generators": [2],
                "candidates": [[0, 0], [1, 1], [1, 1]],
            }
        )
        self.assertEqual(r["minimum_states"], 2)
        self.assertEqual(r["quotient_table"], [[0, 1], [1, 0]])
        self.assertEqual(r["generated_closure"]["states"], [0, 2, 4])
        self.assertTrue(r["laws"]["commutative"])
        self.assertTrue(r["laws"]["associative"])
        self.assertEqual(r["laws"]["two_sided_identity"], 0)
        self.assertTrue(r["operand_recovery"]["from_state"]["identifiable"])
        self.assertFalse(r["operand_recovery"]["from_observation"]["identifiable"])
        self.assertEqual(r["operand_recovery"]["candidate_count"], 2)
        self.assertEqual(r["operand_recovery"]["from_observation"]["extra_bits"], 1)

    def test_trace_exhaustive(self):
        rows = [
            {"record": True, "trace": list(t)} for k in range(7) for t in product((False, True), repeat=k)
        ]
        r = composition_trace({"rows": rows})
        self.assertEqual(r["occurrence"], [any(x["trace"]) for x in rows])
        self.assertEqual(r["parity"], [bool(sum(x["trace"]) % 2) for x in rows])
        self.assertFalse(r["from_record"]["recovers"])
        self.assertFalse(r["from_record_and_parity"]["recovers"])
        self.assertTrue(r["from_persistent_join"]["recovers"])
        t = composition_trace(
            {"rows": [{"record": False, "trace": []}, {"record": 0, "trace": [True, True]}]}
        )
        self.assertTrue(t["from_record"]["recovers"])

    def test_reject_bad_domains(self):
        for bad in (
            {"table": [[1]]},
            {"table": [[0, 0, 1]] * 2 + [[0, 0, 3]]},
            {"table": [[0, False, 0]] * 3},
            {"pair": [0, -1]},
            {"generators": [3]},
            {"candidates": []},
            {"candidates": [[0, True]]},
            {"observations": [0] * 49},
        ):
            with self.assertRaises(ValueError):
                composition({"table": TABLE, "observations": OBS, **bad})
        for trace in ([True] * 65, [1], [None], ""):
            with self.assertRaises(ValueError):
                composition_trace({"rows": [{"record": 1, "trace": trace}]})
