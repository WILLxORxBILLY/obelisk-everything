import itertools
import json
import unittest
from pathlib import Path
from unittest.mock import patch

from obelisk_local import algebra as a
from obelisk_local import core, repeat
from obelisk_local.boundary import Invalid
from obelisk_local.charges import charges
from obelisk_local.registry import dispatch
from obelisk_local.snapshot import LOGIC, extensions

ROOT = Path(__file__).resolve().parents[1]


def example(name):
    return json.loads((ROOT / "examples" / (name + ".json")).read_text())["input"]


def apply(program, ids, **kwargs):
    return dispatch("core_apply", dict(program=program, ids=ids, **kwargs))["outputs"]


class Core(unittest.TestCase):
    def test_all_signed_words(self):
        ops = list(itertools.product(range(2), range(2), range(4)))

        def matrix(op):
            x, z, p = op
            return [[(1j**p) * (-1) ** (j * z) if i == j ^ x else 0 for j in range(2)] for i in range(2)]

        for x, y in itertools.product(ops, repeat=2):
            m, n = matrix(x), matrix(y)
            expected = [[sum(m[i][k] * n[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
            self.assertEqual(matrix(a.mul(x, y)), expected)
            for z in ops:
                self.assertEqual(a.mul(a.mul(x, y), z), a.mul(x, a.mul(y, z)))
        for q, b, c in itertools.product(range(2), repeat=3):
            self.assertEqual(a.branch(q, b, c), b if q else c)

    def test_frame_and_sign(self):
        d = dispatch("core_algebra", example("core_algebra"))
        self.assertEqual([p["p"] for p in d["products"]], [0, 2, 2, 0, 2])
        f = d["frame"]
        self.assertEqual(f["position_mark"], [[0, 0], [0, 0], [1, 0], [1, 1], [0, 1]])
        self.assertEqual(f["response_words"], {"O": "00", "X": "01", "Z": "10", "Y": "11"})
        self.assertEqual(f["Y"], [[0, "-i"], ["i", 0]])
        self.assertEqual((f["X_action"], f["Z_action"]), ([1, 0, 2, 3], [0, 1, 3, 2]))
        chain = dispatch("core_algebra", {"words": d["products"], "products": [[0, 1]]})
        self.assertEqual(chain["products"][0], {"x": "0", "z": "0", "p": 0})
        self.assertEqual(
            dispatch("core_algebra", {"comparison": ["0"], "products": [[0]]})["products"][0],
            {"x": "", "z": "", "p": 0},
        )
        for data in [
            {"products": [[0]]},
            {"words": ["I", "XX"]},
            {"words": ["ZZ\n"]},
            {"words": [{"x": "0", "z": "0", "p": True}]},
        ]:
            with self.assertRaises(Invalid):
                dispatch("core_algebra", data)
        with patch.object(a, "mul", lambda u, v: (u[0] ^ v[0], u[1] ^ v[1], (u[2] + v[2]) % 4)):
            with self.assertRaises(Invalid):
                a.frame()
            with self.assertRaises(Invalid):
                charges({"comparison": ["01", "10"]})

    def test_every_small_form(self):
        for n in range(1, 6):
            edges = list(itertools.combinations(range(n), 2))
            for mask in range(1 << len(edges)):
                form = [[0] * n for i in range(n)]
                for k, (i, j) in enumerate(edges):
                    form[i][j] = form[j][i] = (mask >> k) & 1
                r = charges({"comparison": ["".join(map(str, row)) for row in form]})
                self.assertEqual(r["charge_dimension"], 2 * len(r["cell_pairs"]))

    def test_projective(self):
        result = dispatch("core_exchange", example("core_exchange"))
        self.assertEqual(
            [result[k] for k in ["p", "q", "pull", "push"]], [["2", "1"], ["9", "2"], ["2", "1"], ["17", "2"]]
        )
        self.assertTrue(result["law_at_input"])
        pts = [(0, 1), (1, 0), (1, 1), (-1, 1), (2, 1)]
        for v in pts:
            self.assertEqual(core.exchange(pts[2], pts[3], v), core._line(v[::-1]))
            self.assertEqual(core.exchange(pts[1], pts[0], v), core._line((-v[0], v[1])))
        for b, c, x, y, z in itertools.product(pts[1:], repeat=5):
            r = core.projective({"a": pts[0], "b": b, "c": c, "x": x, "y": y, "z": z})
            self.assertTrue(r["law_at_input"])
        with self.assertRaises(Invalid):
            dispatch("core_exchange", dict(example("core_exchange"), a=[0, 0]))

    def test_compile_corpus(self):
        for case in json.loads((ROOT / "tests/recovery_cases.json").read_text()):
            records, targets = map(list, zip(*case["joint_support"]))
            r = dispatch("core_compile", {"records": records, "targets": targets})
            if case["verdict"] == "recovers":
                self.assertEqual(apply(r["current"]["decoder"], r["record_ids"]), r["target_ids"])
            else:
                i, j = r["current"]["collision"]
                self.assertEqual(records[i], records[j])
                self.assertNotEqual(targets[i], targets[j])

    def test_quotient(self):
        d = example("core_compile")
        r = dispatch("core_compile", d)
        self.assertEqual(r["current"]["collision"], [0, 1])
        self.assertEqual(r["repair"]["one_optimum"], [1])
        self.assertEqual(apply(r["repair"]["decoder"], r["repair"]["record_ids"]), r["target_ids"])
        m = r["memory"]
        self.assertEqual(apply(m["actions"][0], m["state_ids"]), d["actions"][0])
        for i, row in enumerate(d["table"]):
            self.assertEqual(apply(m["compose"], [i] * 4, right=m["state_ids"]), row)
        flow = dispatch("problem_flow", example("compile_flow"))
        self.assertEqual(flow["results"][0]["output"]["outputs"], [0, 1, 1, 0])
        d = example("analyze")
        r = dispatch("core_compile", d)
        self.assertEqual(r["dynamics"]["min_entry"], "-1")
        self.assertEqual(r["current"]["collision"], [0, 1])

    def test_decisions_reject(self):
        p = example("core_apply")["program"]
        for program, ids in [
            (p, [4]),
            (dict(p, branches=[[0, 2, 1]]), [0]),
            (dict(p, roots=[3]), [0]),
            (dict(p, size=1), [0]),
        ]:
            with self.assertRaises(Invalid):
                apply(program, ids)
        with self.assertRaises(Invalid):
            apply(p, [0], right=[0])

    def test_receipt(self):
        r = repeat.digest
        self.assertEqual(r("t", {"x": 1, "y": 0}, {}), r("t", {"y": 0, "x": 1}, {}))
        self.assertNotEqual(r("t", {}, {"x": True}), r("t", {}, {"x": 1}))
        counter = iter([{"x": 1}, {"x": True}])
        with self.assertRaises(Invalid):
            repeat.repeat(lambda n, x: next(counter), "t", {})
        repeat.check_release.cache_clear()
        with patch.dict(repeat.SOURCE, {"algebra.py": "0" * 64}), self.assertRaises(Invalid):
            repeat.check_release()
        repeat.check_release()

    def test_modules(self):
        with extensions() as z:
            self.assertEqual(len(set(LOGIC)), 28)
            for p in LOGIC:
                self.assertIn(p, z.namelist())
