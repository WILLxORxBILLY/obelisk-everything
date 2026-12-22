import itertools
import json
import random
import unittest
from pathlib import Path
from unittest.mock import patch

from obelisk_local import run, snapshot
from obelisk_local.boundary import Invalid

ROOT = Path(__file__).resolve().parents[1]


class DualTests(unittest.TestCase):
    def test_finite_closure(self):
        for mask in range(16):
            y = [(mask >> i) & 1 for i in range(4)]
            cs = [[0, 0, 1, 1], [0, 1, 0, 1]]
            p = run("orthogonal_panel", dict(target=y, tests=cs))
            d = p["decoder"]
            for i, bit in enumerate(y):
                v = d["root"]
                while v >= 2:
                    q, a, b = d["branches"][v - 2]
                    v = a if cs[q][i] else b
                self.assertEqual(v, bit)
            self.assertEqual(p["prefixes"][0]["opposite_pairs"], sum(y) * (4 - sum(y)))
        self.assertEqual(run("orthogonal_panel", dict(target=[0, 1], tests=[]))["constant_escape"], [1, 0])

    def test_infinite(self):
        data = dict(both=[0, 1], test_only=[1, 1], stage_only=[1, 1], different=[1, 0], target_cycle=[1])
        a = run("asymptotic_orthogonality", data)
        self.assertTrue(a["separates"])
        self.assertIsNone(a["uniform_threshold"])
        b = run("asymptotic_orthogonality", data | {"both": [1, 1]})
        self.assertEqual(b["uniform_threshold"], 1)
        c = run("asymptotic_orthogonality", data | {"stage_only": [1, 0]})
        self.assertFalse(c["separates"])
        self.assertEqual(c["violating_progression"]["period"], 2)
        for both, index, stage, d in itertools.product(itertools.product(range(2), repeat=2), repeat=4):
            row = run(
                "asymptotic_orthogonality",
                dict(
                    both=list(both),
                    test_only=list(index),
                    stage_only=list(stage),
                    different=list(d),
                    target_cycle=[0, 1],
                ),
            )

            def bit(i, j):
                s = 0
                for _ in range(min(i, j)):
                    s = both[s]
                for _ in range(abs(i - j)):
                    s = (index if i > j else stage)[s]
                return d[s]

            self.assertEqual(
                row["in_annihilator"], not any(bit(i, j) for i in range(5) for j in range(8, 12))
            )
            bad = [j for i in range(14) for j in range(10) if bit(i, j)]
            self.assertEqual(
                row["uniform_threshold"], None if max(bad, default=-1) >= 6 else max(bad, default=-1) + 1
            )

    def test_exact(self):
        r = random.Random(726)
        for _ in range(40):
            n = r.randint(1, 6)
            f = [[r.randint(1, n) * r.choice([-1, 1]) for _ in range(r.randrange(5))] for _ in range(12)]
            w = run("probe_sat", dict(variables=n, order=r.sample(range(n), n), clauses=f, parity=True))
            count = sum(
                all(any(x[abs(i) - 1] == (i > 0) for i in row) for row in f)
                for x in itertools.product([0, 1], repeat=n)
            )
            self.assertEqual(w["count"], count)
            if count:
                self.assertFalse(w["parity"]["refuted"])
        self.assertEqual(run("probe_sat", dict(variables=48, clauses=[]))["count"], 1 << 48)

    def test_originals(self):
        rows = [[1, 1, 1], [-1, -1, -1], [2, 1, -2], [-2, -2, 1]]
        for n in range(3):
            for f in itertools.product(rows, repeat=n):
                a = run("joint_repair", dict(clauses=list(f)))
                b = run("joint_repair", dict(clauses=list(f), decompose=True))
                self.assertEqual(a["minimum_interior"], b["minimum_interior"])
                self.assertEqual(a["phase_modes"], b["phase_modes"])
        for name in [
            "binary_fold",
            "endpoint_records",
            "packet_histories",
            "witness_scalar",
            "witness_observation",
            "witness_compiler",
        ]:
            v = run(name, json.loads((ROOT / "examples" / f"{name}.json").read_text())["input"])
            if name in ["binary_fold", "endpoint_records"]:
                self.assertEqual(v["count"], 6)
            if name == "witness_observation":
                self.assertEqual(v["mixed"], 1)
            if name == "packet_histories":
                self.assertEqual(v["histories"], 2)
            if name == "witness_compiler":
                self.assertEqual(v["capacity"], "3")

    def test_reject(self):
        for t, d in [
            ("probe_sat", dict(variables=1, clauses=[[0]])),
            ("probe_sat", dict(variables=1, clauses=[[True]])),
            ("probe_sat", dict(variables=1, clauses=[[2]])),
            ("orthogonal_panel", dict(tests=[[1]], target=[1, 0])),
            ("joint_repair", dict(clauses=[], script="secret")),
            ("binary_fold", dict(labels=3, triples=[[0, 1, 2]], tree="../x")),
            ("endpoint_records", dict(records=[["1e1000000", "1", 0, 1, 2]])),
            ("research_search", dict(collection="../")),
            (
                "asymptotic_orthogonality",
                dict(both=[1], test_only=[0], stage_only=[0], different=[0], target_cycle=[0]),
            ),
        ]:
            with self.assertRaises(Invalid):
                run(t, d)

    def test_extension(self):
        with snapshot.extensions() as z:
            self.assertEqual(len(z.namelist()), 1953)
            self.assertEqual(len(set(z.namelist())), 1953)
            self.assertTrue(set(snapshot.CHAIN) | set(snapshot.KERNELS) <= set(z.namelist()))
        r = run("research_search", dict(collection="extensions", name="asymptotic.lean"))["matches"][0]
        self.assertIn("namespace Asymptotic", run("research_read", dict(id=r["id"]))["source_text"])
        with patch.object(snapshot, "EXT_SHA", "0" * 64), self.assertRaises(Invalid):
            run("research_read", dict(id=r["id"]))

    def test_adversarial(self):
        for case in json.loads((ROOT / "docs/duality-results.json").read_text())["exploratory"]:
            got = run("duality_study", dict(variables=case["n"], formulas=case["cases"], parity=True))
            self.assertEqual(got, case["result"])
            self.assertEqual(got["target"], [1, 0])
            cert = case["checks"][1]["parity"]
            a = b = 0
            for j in cert["contradiction_rows"]:
                x, y = cert["equations"][j]
                a ^= x
                b ^= y
            self.assertEqual((a, b), (0, 1))

    def test_stages(self):
        from obelisk_local.stages import formula_at

        self.assertEqual(len(set(str(formula_at(i, 2)) for i in range(4161))), 4161)
        v = run("orthogonality_stage", dict(stage=12, variables=1, limit=73))
        self.assertEqual(sum(v["target"]), 71)
        # 17 SAT rows match each UNSAT profile (two one-clause rows and 15 satisfiable two-clause rows).
        self.assertEqual(
            v["prefixes"][-1]["opposite_pairs"],
            sum(
                all(col[i] == col[j] for col in v["tests"])
                for i, t in enumerate(v["target"])
                if t
                for j, u in enumerate(v["target"])
                if not u
            ),
        )
        self.assertEqual(
            run("orthogonality_stage", dict(stage=5, test_offset=7, variables=1, limit=73))["tests"],
            v["tests"][7:],
        )
        x, y = v["constant_escape"]
        self.assertTrue(all(c[x] == c[y] for c in v["tests"]))
        self.assertEqual([v["target"][i] for i in (x, y)], [1, 0])

    def test_affine_exhaustion(self):
        rows = list(itertools.product([1, -1], [2, -2], [3, -3]))
        for mask in range(256):
            f = [list(row) for i, row in enumerate(rows) if mask >> i & 1]
            w = run("affine_cnf", dict(variables=4, clauses=f))
            if w["verdict"] != "unknown":
                self.assertEqual(w["count"], 2 * (8 - len(f)))
        v = json.loads((ROOT / "docs/duality-results.json").read_text())["exploratory"][1]
        for k in (4, 1):
            cases = [
                [[*c, u, z] for c in f[:k] for u in (2, -2) for z in (3, -3)] + f[k:] for f in v["cases"]
            ]
            got = run("duality_study", dict(variables=15, formulas=cases, parity=True, affine=True))
            self.assertEqual(got["target"], [1, 0])
            self.assertEqual(got["tests"][:10], [[0, 0]] * 10)
            self.assertEqual(got["tests"][-1], [0, int(k == 4)])
            for f, count in zip(cases, (64, 0)):
                a = run("affine_cnf", dict(variables=15, clauses=f))
                if k == 4:
                    self.assertEqual(a["count"], count)
                else:
                    self.assertEqual(a["verdict"], "unknown")

    def test_original_functions_preserved(self):
        import ast

        def definitions(raw):
            return {
                node.name: ast.dump(node)
                for node in ast.parse(raw).body
                if isinstance(node, (ast.FunctionDef, ast.ClassDef))
            }

        with snapshot.extensions() as z:
            for member, source in [
                ("repair", "obelisk-native/repair"),
                ("records", "obelisk-native/records"),
                ("fold", "obelisk-native/solver/fold"),
                ("switch", "gravity-complexity/switch"),
                ("scalar", "witness-scalar/scalar"),
                ("compiler", "witness-frontier/compiler"),
                ("observe", "witness-observation/observe"),
                ("packets", "gravity-complexity/records"),
            ]:
                original = definitions(z.read(source + ".py"))
                current = definitions(
                    (ROOT / "src/obelisk_local/_native/duality" / f"{member}.py").read_bytes()
                )
                self.assertTrue(current)
                for name, value in current.items():
                    self.assertEqual(value, original[name])
            original = definitions(z.read("gravity-complexity/compare.py"))
            self.assertEqual(
                definitions((ROOT / "src/obelisk_local/_native/duality/phase.py").read_bytes())["compare"],
                original["compare"],
            )
