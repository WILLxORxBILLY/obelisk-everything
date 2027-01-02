import itertools
import json
import random
import unittest
from pathlib import Path

from obelisk_local import run
from obelisk_local.charges import charges
from obelisk_local.recovery import recover

ROOT = Path(__file__).resolve().parents[1]


class TestRecovery(unittest.TestCase):
    def test_published_supports(self):
        cases = json.loads((ROOT / "tests/recovery_cases.json").read_text())
        self.assertEqual(len(cases), 44)
        self.assertEqual(sum(c["tested"] for c in cases), 391)
        for case in cases:
            r, t = zip(*case["joint_support"])
            got = run("recovery", {"records": list(r), "targets": list(t)})
            self.assertEqual(got["verdict"], case["verdict"], case["name"])

    def test_typed(self):
        for a, b in [(False, 0), (1, True), ([1], [True]), (None, "null"), ({"a": 1}, {"a": True})]:
            self.assertEqual(run("recovery", {"records": [a, b], "targets": [0, 1]})["decoder_rows"], [0, 1])
        result = run("recovery", {"records": [{"a": 0, "b": 1}, {"b": 1, "a": 0}], "targets": [True, 1]})
        self.assertEqual(result["collision"], [0, 1])
        self.assertEqual(run("recovery", {"records": [], "targets": []})["minimum_auxiliary_bits"], 0)
        for bad in [
            {"records": [1], "targets": []},
            {"records": [[1.0]], "targets": [0]},
            {"records": [], "targets": [], "probes": [[0]]},
        ]:
            with self.assertRaises(ValueError):
                run("recovery", bad)

    def test_probe_optima(self):
        rng = random.Random(193)
        for _ in range(240):
            n = rng.randrange(1, 11)
            r, t = [[rng.randrange(4) for i in range(n)] for _ in range(2)]
            columns = [[rng.randrange(2) for i in range(n)] for _ in range(5)]
            got = recover({"records": r, "targets": t, "probes": columns})
            pairs = [(i, j) for i, j in itertools.combinations(range(n), 2) if r[i] == r[j] and t[i] != t[j]]
            good = [
                s
                for k in range(6)
                for s in itertools.combinations(range(5), k)
                if all(any(columns[p][i] != columns[p][j] for p in s) for i, j in pairs)
            ]
            search = got["probe_search"]
            self.assertEqual(search["minimum"], len(good[0]) if good else None)
            if good:
                self.assertIn(tuple(search["one_optimum"]), good)
            else:
                self.assertIn(tuple(search["remaining_collision"]), pairs)
            self.assertEqual(got["verdict"] == "collision", bool(pairs))
            self.assertEqual(
                got["minimum_auxiliary_symbols"], max(len({b for a, b in zip(r, t) if a == x}) for x in r)
            )
            if pairs:
                decoded = [
                    t[got["repaired_decoder_rows"][g][a]]
                    for g, a in zip(got["classes"], got["auxiliary_codes"])
                ]
            else:
                decoded = [t[got["decoder_rows"][g]] for g in got["classes"]]
            self.assertEqual(decoded, t)

    def test_charges_linear_algebra(self):
        rng = random.Random(1057)
        for n in range(1, 8):
            words = ["".join(bits) for bits in itertools.product("01", repeat=n)]
            for _ in range(20):
                m = [[0] * n for i in range(n)]
                for i, j in itertools.combinations(range(n), 2):
                    m[i][j] = m[j][i] = rng.randrange(2)

                def pair(x, y, m=m):
                    return sum(m[i][j] for i, a in enumerate(x) for j, b in enumerate(y) if a == b == "1") % 2

                def sampled(words=words, n=n):
                    return rng.choices(words, k=rng.randrange(n + 2))

                steps, probes, want = sampled(), sampled(), sampled()
                got = charges(
                    {
                        "comparison": ["".join(map(str, row)) for row in m],
                        "transvections": steps,
                        "probes": probes,
                        "target_probes": want,
                    }
                )
                pairs = got["cell_pairs"]
                self.assertEqual(2 * len(pairs), got["charge_dimension"])
                for i, (a, b) in enumerate(pairs):
                    self.assertEqual(pair(a, b), 1)
                    for c, d in pairs[:i]:
                        self.assertFalse(any(pair(x, y) for x in (a, b) for y in (c, d)))

                def read(x, steps=steps, probes=probes):
                    for step in steps:
                        if pair(x, step):
                            x = "".join(str(int(a != b)) for a, b in zip(x, step))
                    return tuple(pair(p, x) for p in probes)

                def target(x, want=want):
                    return tuple(pair(p, x) for p in want)

                rows = [(read(x), target(x)) for x in words]
                self.assertEqual(2 ** got["missing_bits"], len(set(rows)) // len({r for r, t in rows}))
                if got["verdict"] == "recovers":
                    for r, t in rows:
                        decoded = tuple(
                            sum(int(a) * b for a, b in zip(mask, r)) % 2 for mask in got["decoder_xor_masks"]
                        )
                        self.assertEqual(decoded, t)
                else:
                    x, y = [z["word"] for z in got["collision"]]
                    self.assertEqual(read(x), read(y))
                    self.assertNotEqual(target(x), target(y))

    def test_readout_composition_and_time(self):
        sample = json.loads((ROOT / "examples/analyze.json").read_text())
        got = run(sample["tool"], sample["input"])
        self.assertEqual(got["current"]["collision"], [0, 1])
        self.assertEqual(got["composition"]["minimum_states"], 3)
        self.assertEqual(got["memory"]["witness"]["word"], [0])
        self.assertEqual(got["from_all_contexts"]["verdict"], "recovers")
        self.assertEqual(got["dynamics"]["divider"], [["0", "2"], ["1", "-1"]])
        self.assertEqual(got["dynamics"]["observability"]["blind_dimension"], 0)
        c = json.loads((ROOT / "examples/charges.json").read_text())["input"]
        self.assertEqual(run("analyze", {"charges": c, "targets": [0, 1]})["current"]["collision"], [0, 1])

    def test_geometry(self):
        g = run("geometry", {"points": [["3/4", "1/2"], [0, 1], [2, 0]], "sharing_game": True})["points"]
        self.assertTrue(g[0]["cell"])
        self.assertEqual(g[0]["sharing_game"]["stable_radial_shares"], ["1/2"])
        self.assertTrue(g[1]["apex"])
        self.assertFalse(g[2]["cell"])
        self.assertEqual(run("two_port_game", {"payoffs": [0, 0, 0, 0]})["stable_radial_shares"], [])
