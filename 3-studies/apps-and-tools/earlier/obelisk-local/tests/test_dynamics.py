"""Exact replay and independence checks for finite dynamics."""

import hashlib
import json
import unittest
from fractions import Fraction as F

from obelisk_local.dynamics import dynamics, dynamics_arena, dynamics_host


def _layers(earlier, later):
    """Reach two arbitrary read tables in order on three copies of the label set."""
    n = len(earlier)
    eye = [[int(i == j) for j in range(n)] for i in range(n)]
    null = [[0] * n] * n
    p = [x + y + z for x, y, z in zip(null + eye + null, null + null + eye, null + null + eye)]
    r = [x + y + z for x, y, z in zip(eye, earlier, later)]
    return {"transition": p, "read": r, "lift": eye + null + null, "s": 1, "t": 2}


def _apply(table, vector):
    return [sum(F(x) * F(y) for x, y in zip(row, vector)) for row in table]


class Dynamics(unittest.TestCase):
    def test_native_certificate(self):
        # Hash of the ordered [min_entry, at, divider_stochastic] triples in
        # engine/dynamics/certs/divider.json at v6 b52ee004. No source repo needed.
        hosts = [
            "FlatMeridian",
            "Cone3D",
            "Cone3DExactArea",
            "MatchedCylinder",
            "OrderedTableHalfDiagonal",
            "WeightedTable",
        ]
        rows = []
        settings = [
            (4, "1/8", hosts, ["pooled", "fold"], [(1, 2), (2, 4), (4, 8), (8, 16), (8, 10), (4, 5)]),
            (8, "1/32", hosts[:2], ["pooled"], [(4, 8), (16, 32), (32, 36), (32, 64)]),
        ]
        for n, h, names, readings, pairs in settings:
            for reading in readings:
                for host in names:
                    for s, t in pairs:
                        result = dynamics_host(
                            {
                                "host": host,
                                "n": n,
                                "reading": reading,
                                "h": h,
                                "s": s,
                                "t": t,
                                "controls": False,
                            }
                        )
                        self.assertEqual(result["method"], "unique_divider")
                        rows.append([result["min_entry"], result["at"], result["verdict"] == "divisible"])
        self.assertEqual(len(rows), 80)
        self.assertEqual(
            hashlib.sha256(json.dumps(rows).encode()).hexdigest(),
            "22c7feff0dcb3d633d385356796cea63d4282fbde8c8275d5d66086c1d910270",
        )

    def test_controls(self):
        d = {"host": "Cone3D", "n": 4, "reading": "pooled", "h": "1/8", "s": 1, "t": 2}
        result = dynamics_host(d)
        self.assertEqual(result["min_entry"], "-371/3084800")
        self.assertEqual(len(result["controls"]), 5)
        self.assertEqual(result["controls"]["FlatMeridian"]["verdict"], "divisible")
        other = dynamics_host(dict(d, host="FlatMeridian", h="1/4"))
        self.assertEqual(other["controls"]["Cone3D"]["verdict"], "inapplicable")

    def test_reading_indivisible_and_observable(self):
        x = dynamics(
            {
                "transition": [[1, 0, 0], [0, 0, 1], [0, 1, 0]],
                "read": [[1, 0, "1/2"], [0, 1, "1/2"]],
                "lift": [[1, 0], [0, 1], [0, 0]],
                "s": 1,
                "t": 2,
                "initial": [0, 1, 0],
            }
        )
        self.assertEqual(x["verdict"], "indivisible")
        self.assertEqual(x["divider"], [["1", "-1"], ["0", "2"]])
        self.assertEqual(x["observed_at_s_and_t"], [["1/2", "1/2"], ["0", "1"]])
        self.assertEqual(x["observability"], {"ranks_by_step": [2, 3], "blind_dimension": 0})
        self.assertFalse(x["closed_on_readings"])

    def test_singular_collision(self):
        x = dynamics(
            {
                "transition": [[0, 0, 1], [1, 0, 0], [0, 1, 0]],
                "read": [[1, 1, 0], [0, 0, 1]],
                "lift": [[1, 0], [0, 0], [0, 1]],
                "s": 1,
                "t": 2,
            }
        )
        self.assertEqual(x["verdict"], "indivisible")
        self.assertEqual(x["method"], "kernel_collision")
        u, v = x["initial_reading_distributions"]
        self.assertEqual(_apply(x["G_s"], u), _apply(x["G_s"], v))
        self.assertNotEqual(_apply(x["G_t"], u), _apply(x["G_t"], v))

    def test_closed_and_singular(self):
        x = dynamics({"transition": [[1, 1], [0, 0]], "s": 1, "t": 4})
        self.assertTrue(x["closed_on_readings"])
        self.assertEqual(x["method"], "closed_read_step")
        self.assertEqual(x["verdict"], "divisible")

    def test_singular_feasibility_both_directions(self):
        sharp = [[1, "1/2", 0], [0, "1/2", 1], [0, 0, 0]]
        soft = [["3/4", "1/2", "1/4"], ["1/4", "1/2", "3/4"], [0, 0, 0]]
        x = dynamics(_layers(sharp, soft))
        self.assertEqual(x["method"], "stochastic_feasibility")
        self.assertEqual(x["verdict"], "divisible")
        for u, v in zip(zip(*sharp), zip(*soft)):
            self.assertEqual(_apply(x["divider"], u), list(map(F, v)))
        y = dynamics(_layers(soft, sharp))
        self.assertEqual(y["method"], "dual_certificate")
        self.assertEqual(y["verdict"], "indivisible")
        w = list(map(F, y["dual_weights"][0]))
        for i in range(3):
            for k in range(3):
                self.assertLessEqual(sum(w[3 * i + j] * F(soft[k][j]) for j in range(3)) + w[9 + k], 0)
        self.assertGreater(
            sum(w[3 * i + j] * F(sharp[i][j]) for i in range(3) for j in range(3)) + sum(w[9:]), 0
        )
        # The returned hidden distributions agree beyond the tested time pair.
        obj = _layers(soft, sharp)
        a, b = y["observability"]["indistinguishable_hidden_distributions"]
        self.assertNotEqual(a, b)
        for _ in range(12):
            self.assertEqual(_apply(obj["read"], a), _apply(obj["read"], b))
            a, b = _apply(obj["transition"], a), _apply(obj["transition"], b)

    def test_singular_budget_honest(self):
        req = _layers([["1/2", "1/2", 0], [0, 0, 1], ["1/2", "1/2", 0]], [[1, 1, 0], [0, 0, 1], [0, 0, 0]])
        # Add two independent states. The resulting five labels exceed the LP budget.
        for key in ("transition", "read", "lift"):
            a = req[key]
            columns = len(a[0])
            req[key] = [row + [0, 0] for row in a] + [[0] * columns + [1, 0], [0] * columns + [0, 1]]
        self.assertEqual(dynamics(req)["verdict"], "undetermined")

    def test_bad_inputs(self):
        base = {"transition": [[1, 0], [0, 1]], "s": 0, "t": 1}
        for fields in (
            {"s": False},
            {"s": 1},
            {"t": 65},
            {"t": 1.0},
            {"transition": [[1], [1]]},
            {"transition": [[1, 1], [0, 1]]},
            {"transition": [[True]]},
            {"read": [[1, 1]]},
            {"lift": [[1, 0], [0, 1]]},
            {"read": [[1, 0], [0, 1]], "lift": [[0, 1], [1, 0]]},
            {"initial": [0, 0]},
            {"initial": [1]},
            {"transition": [[1] * 13] * 13},
            {"transition": [["1/0"]]},
            {"transition": [["1e99"]]},
            {"transition": [["9" * 10000]]},
            {
                "transition": [["1/999983", 0], ["999982/999983", 1]],
                "s": 63,
                "t": 64,
                "read": [[1, 0], [0, 1]],
                "initial": [1, 0],
            },
            {"path": "/tmp"},
        ):
            with self.subTest(fields=fields), self.assertRaises(ValueError):
                dynamics(dict(base, **fields))
        native = {"host": "Cone3D", "n": 4, "reading": "fold", "h": "1/8", "s": 0, "t": 1}
        for fields in (
            {"n": 6},
            {"reading": "other"},
            {"n": True},
            {"host": "../data"},
            {"h": "0"},
            {"h": "1/2"},
            {"h": []},
            {"controls": 0},
            {"h": "1/8\n"},
        ):
            with self.subTest(fields=fields), self.assertRaises(ValueError):
                dynamics_host(dict(native, **fields))

    def test_work_bound_before_steps(self):
        req = {
            "transition": [["1/999983", 0, 0], ["999982/999983", "1/999979", 0], [0, "999978/999979", 1]],
            "s": 63,
            "t": 64,
        }
        req["transition"][0][2] = "1/999961"
        req["transition"][2][2] = "999960/999961"
        with self.assertRaisesRegex(ValueError, "work limit"):
            dynamics(req)


class TransportArena(unittest.TestCase):
    def test_transport_certificates(self):
        # SHA-256 of the sorted "exact" object in each v6 arena transport certificate.
        digests = {
            4: "e799ce068beecffb5e0921fe03cf85b00fb27853561963b8d9c53e68bb46d55e",
            8: "287655ad068574fb2c01c1a0639706a1dc2b51865be82a9de8fdcf312e7c3563",
        }
        for n, digest in digests.items():
            replay = {"lattice": n, "hosts": {}}
            for g in ("1/4", 1, 4):
                x = dynamics_arena({"n": n, "g": g})
                replay["lumping"] = x["lumping"]
                replay["monotone_null"] = x["monotone_null"]
                for name, h in x["hosts"].items():
                    host = replay["hosts"].setdefault(name, {})
                    host["geometry"] = h["geometry"]
                    host["ties_at_every_strength"] = h["ties_at_every_strength"]
                    for strength, run in h["runs"].items():
                        host[strength] = {
                            k: v for k, v in run.items() if k not in ("fine_observability", "generator_g")
                        }
                        if run["verdict"] != "n/a":
                            self.assertEqual(F(run["generator_g"]), F(strength) / F(n, 4) ** 2)
                            blind = run["fine_observability"]["blind_dimension"]
                            if name in ("Cone3D", "Cone3DExactArea"):
                                self.assertEqual(blind, 0)
                            elif name == "FlatMeridian":
                                self.assertEqual(blind, n * n)
                            elif name == "MatchedCylinder":
                                self.assertEqual(blind, (n - 1) ** 2)
                ranks = x["hosts"]["Cone3D"]["runs"]["0"]["fine_observability"]["ranks_by_derivative"]
                self.assertEqual(ranks[:3], [n, 2 * n - 1, 3 * n - 2])
            self.assertEqual(hashlib.sha256(json.dumps(replay, sort_keys=True).encode()).hexdigest(), digest)

    def test_custom_blocks(self):
        case = {"n": 4, "g": "3/7", "preparations": [[[0, 1], [1, 1]], [[1, 2], [2, 3]]]}
        x = dynamics_arena(case)
        sep = x["hosts"]["Cone3D"]["runs"]["3/7"]
        self.assertEqual(sep["first_order"], 0)
        self.assertFalse(sep["same_start"])
        case["preparations"][1] = case["preparations"][0]
        tied = dynamics_arena(case)
        self.assertEqual(tied["hosts"]["Cone3D"]["runs"]["3/7"]["verdict"], "tie")
        self.assertEqual(tied["hosts"]["WeightedTable"]["runs"]["3/7"]["verdict"], "n/a")
        self.assertEqual(tied["hosts"]["WeightedTable"]["runs"]["0"]["verdict"], "tie")

    def test_arena_bounds(self):
        for req in (
            {"g": 0},
            {"n": 12, "g": 1},
            {"n": 4, "g": -1},
            {"n": 4, "g": "1/0"},
            {"n": 4, "g": 0, "preparations": []},
            {"n": 4, "g": 0, "preparations": [[[0, 2], [2, 1]]] * 2},
            {"n": 4, "g": 0, "preparations": [[[0, 2], [False, 1]]] * 2},
            {"n": 4, "g": 0, "preparations": [[[0, 2], [1, 4]]] * 2},
            {"n": 4, "g": 0, "write": "file"},
        ):
            with self.subTest(req=req), self.assertRaises(ValueError):
                dynamics_arena(req)
