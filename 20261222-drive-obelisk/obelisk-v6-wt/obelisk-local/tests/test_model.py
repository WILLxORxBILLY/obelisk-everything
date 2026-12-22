"""Independent finite enumeration, typed evaluation and resource limits."""

import json
import unittest
from itertools import product

from obelisk_local.model import finite_model
from obelisk_local.recovery import recover

X, Y, Z = ({"var": i} for i in range(3))


def op(name, *args):
    return {"op": name, "args": list(args)}


BASE = {"domains": [[0, 1]], "records": [X], "target": X}


class ModelTests(unittest.TestCase):
    def test_equality_collision_and_xor_decoder(self):
        for n in (2, 3, 4, 5):
            labels = list(range(n))
            eq = [op("eq", X, Y), op("eq", Y, Z)]
            xor = [op("xor", X, Y), op("xor", Y, Z)]
            data = {"domains": [labels] * 3, "records": eq, "target": op("eq", X, Z), "probes": xor}
            r = finite_model(data)
            cases = list(product(labels, repeat=3))
            direct = recover(
                {
                    "records": [[x == y, y == z] for x, y, z in cases],
                    "targets": [x == z for x, y, z in cases],
                    "probes": [[x ^ y for x, y, z in cases], [y ^ z for x, y, z in cases]],
                }
            )
            for name in direct.keys() - {"scope"}:
                self.assertEqual(r[name], direct[name])
            self.assertEqual(r["probe_search"]["minimum"], 0 if n == 2 else 2)
            if n == 3:
                self.assertEqual(r["collision_indices"], [[0, 1, 0], [0, 1, 2]])
            r = finite_model({"domains": [labels] * 3, "records": xor, "target": op("xor", X, Z)})
            self.assertEqual(r["verdict"], "recovers")
            for row, record_id in enumerate(r["classes"]):
                x, _y, z = r["case_indices"][row]
                a, _b, c = r["case_indices"][r["decoder_rows"][record_id]]
                self.assertEqual(x ^ z, a ^ c)

    def test_filter_lazy_branch_and_boolean_logic(self):
        r = finite_model(
            {
                "domains": [[-2, 0, 3], [False, True]],
                "constraints": [op("and", op("le", 0, X), op("or", Y, op("not", Y)))],
                "records": [op("xor", Y, op("ne", X, 0))],
                "target": op("if", op("lt", 0, X), op("mod", op("add", X, 1), X), 0),
            }
        )
        self.assertEqual(r["cartesian_size"], 6)
        self.assertEqual(r["case_indices"], [[1, 0], [1, 1], [2, 0], [2, 1]])
        self.assertEqual(r["target_ids"], [0, 0, 1, 1])
        self.assertEqual(r["classes"], [0, 1, 1, 0])
        self.assertEqual(r["verdict"], "collision")

    def test_no_text_echo_and_typed_labels(self):
        private = "sensitive arbitrary text"
        r = finite_model({"domains": [[private, "other"]], "records": [op("eq", X, private)], "target": X})
        self.assertNotIn(private, json.dumps(r))
        self.assertEqual(r["decoder_rows"], [0, 1])
        r = finite_model({**BASE, "records": [op("eq", X, True)]})
        self.assertEqual(r["distinct_records"], 1)
        self.assertEqual(r["verdict"], "collision")
        r = finite_model({**BASE, "records": [], "target": op("sub", op("mul", 2, X), X)})
        self.assertEqual(r["verdict"], "collision")

    def test_reject_unknown_fields_types_and_inactive_nodes(self):
        invalid = [
            {"extra": 1},
            {"domains": [[0, True]]},
            {"domains": [[1, 1]]},
            {"domains": [[]]},
            {"domains": [["x" * 65]]},
            {"domains": [[1.0]]},
            {"constraints": [1]},
            {"constraints": [False]},
            {"constraints": [False, op("eq", op("mod", X, 0), 0)]},
        ]
        for expr in [
            None,
            [],
            {},
            {"var": False},
            {"var": 2},
            {"var": -1},
            {"var": 0, "x": "bad"},
            {"op": "eq", "args": [X, X], "extra": "malformed"},
            op("and", X, True),
            op("if", True, 1, "x"),
            op("xor", True, 1),
            op("add", "x", "y"),
            op("eq", X),
            op("not", True, True),
            op("unknown"),
            op("if", True, 1, op("unknown")),
            op("mod", 1, -1),
            op("mul", 2**30, 2),
            op("sub", -(2**31 - 1), 1),
            2**31,
        ]:
            invalid.append({"target": expr})
        for update in invalid:
            with self.assertRaises(ValueError):
                finite_model({**BASE, **update})

    def test_limits_and_no_truncation(self):
        d = list(range(64))
        request = {"domains": [d, d], "constraints": [op("lt", X, 8)], "records": [X], "target": Y}
        r = finite_model(request)
        self.assertEqual((r["cartesian_size"], r["cases"]), (4096, 512))
        deep = True
        for _ in range(7):
            deep = op("not", deep)
        for update in [
            {"constraints": []},
            {"constraints": [False], "domains": [d, d, [0, 1]]},
            {"domains": [[0]] * 13},
            {"target": deep},
            {"probes": [0] * 13},
            {"records": [op("add", op("add", 1, 1), op("add", 1, 1))] * 16, "probes": [op("add", 1, 1)] * 6},
        ]:
            with self.assertRaises(ValueError):
                finite_model({**request, **update})
