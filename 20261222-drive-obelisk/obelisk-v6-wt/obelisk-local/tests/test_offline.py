import json
import unittest
from fractions import Fraction
from pathlib import Path

from obelisk_local.boundary import MAX_RESULT, Invalid, encode
from obelisk_local.offline import _counts
from obelisk_local.registry import dispatch


def run(view, **values):
    return dispatch("offline_data", {"view": view, **values})


class OfflineDataTests(unittest.TestCase):
    def test_titles(self):
        self.assertEqual(len(run("titles")["matches"]), 27)
        catalog = ["unrelated", "  MODULAR   commutators in conformal field THEORY"]
        x = run("titles", query="zou_", catalog=catalog)
        self.assertEqual(x["matches"][0]["catalog_indices"], [1])
        self.assertNotIn("unrelated", str(x))
        self.assertEqual(run("titles", query=".*")["matches"], [])

    def test_counts_against_direct_enumeration(self):
        for h in [False, True]:
            for a in [Fraction(1), Fraction(5, 4), Fraction(3), Fraction(1, 3)]:
                actual = _counts(a, 9, h)
                total = 0
                for t in range(10):
                    total += sum(
                        x * x + y * y + (x * y if h else 0) <= a * t * t
                        for x in range(-20, 21)
                        for y in range(-20, 21)
                    )
                    self.assertEqual(actual[t], total)

    def test_boundary(self):
        v = "cone45_boundary_term"
        d = run(v, height=200, start=1, step=1, limit=2)
        self.assertEqual(d["heights"], [1, 2])
        self.assertEqual(d["series"][0]["counts"], [6, 19])
        self.assertEqual(
            run(v, alpha=1, lattice="hexagonal", height=200, start=1, limit=1)["series"][0]["counts"], [8]
        )
        self.assertEqual(
            run(v, height=200, start=1, step=1, cursor=d["next_cursor"], limit=1)["heights"], [3]
        )
        full = run(v, alpha="1", cursor=792)
        self.assertEqual(full["heights"], [20000])
        self.assertEqual(full["series"][0]["counts"], [8378202902577])
        self.assertAlmostEqual(full["series"][0]["fitted_kappa"], 2.17656015018, places=7)
        self.assertIsNone(full["next_cursor"])

    def test_map(self):
        sample = Path(__file__).resolve().parents[1] / "examples" / "offline_data.json"
        request = json.loads(sample.read_text())
        d = dispatch(request["tool"], request["input"])
        self.assertEqual(d["nonzero_count"], {"square": 761, "hexagonal": 703})
        self.assertEqual(d["slope_count"], 3430)
        self.assertEqual(d["next_cursor"], 3)
        self.assertAlmostEqual(d["report"]["max_square_fit_gap"], 0.0036, places=4)
        self.assertEqual(len(d["measured"]["square"]), 13)
        self.assertEqual(len(d["measured"]["hexagonal"]), 5)
        self.assertAlmostEqual(d["measured"]["hexagonal"][0]["normalized_fitted"], 0.4385, places=4)
        self.assertEqual(d["predictions"][0]["square"]["normalized"], 1.0)
        self.assertAlmostEqual(d["predictions"][0]["hexagonal"]["normalized"], 0.4387, places=4)
        self.assertLess(len(encode(run("lattice_dependence", limit=160))), MAX_RESULT)
        self.assertIsNone(run("cone_angle_map", cursor=3429)["next_cursor"])

    def test_bad_inputs(self):
        for params in [
            {"view": "titles", "url": "anything"},
            {"view": "titles", "catalog": ["x"] * 201},
            {"view": "cone_angle_map", "alpha": 1},
            {"view": "cone_angle_map", "cursor": 3430},
            {"view": "cone45_boundary_term", "height": True},
            {"view": "cone45_boundary_term", "height": 20001},
            {"view": "cone45_boundary_term", "alpha": "17/1"},
            {"view": "cone45_boundary_term", "alpha": "1/0"},
            {"view": "cone45_boundary_term", "alpha": "pi/3\n"},
            {"view": "cone45_boundary_term", "step": 0},
            {"view": "cone45_boundary_term", "start": 201, "height": 200},
        ]:
            with self.subTest(params=params), self.assertRaises(Invalid):
                dispatch("offline_data", params)
