import json
import unittest
from fractions import Fraction as F

from jsonschema import Draft202012Validator

from obelisk_local.boundary import Invalid
from obelisk_local.input_arena import ROUTES
from obelisk_local.native import JOBS


def calc(name, **changes):
    _, _, _, function, example = ROUTES["arena_" + name]
    return function({**example, **changes})


class ArenaInputs(unittest.TestCase):
    def test_sources(self):
        self.assertEqual(set(ROUTES), {k for k, (p, _) in JOBS.items() if p.startswith("engine/arena/")})
        seen = set()
        for name, desc, schema, fn, data in ROUTES.values():
            if name in seen:
                continue
            seen.add(name)
            Draft202012Validator.check_schema(schema)
            validator = Draft202012Validator(schema)
            validator.validate(data)
            self.assertFalse(validator.is_valid({**data, "path": "test"}))
            self.assertLess(len(json.dumps(fn(data), allow_nan=False)), 100 * 1024)

    def test_thermal(self):
        result = calc("evaluate")
        self.assertEqual(result["observability"], [2, 3])
        self.assertEqual(result["heat"]["equilibrium"], "1/2")
        self.assertFalse(result["fold"]["closed"])
        self.assertEqual(result["first_derivative_difference"]["order"], 1)
        symmetric = calc("evaluate", conductance=[[0, 1, 0], [1, 0, 1], [0, 1, 0]])
        self.assertTrue(symmetric["fold"]["closed"])
        self.assertEqual(symmetric["blind_dimension"], 1)
        self.assertIsNone(symmetric["first_derivative_difference"])
        _, _, _, run, _ = ROUTES["arena"]
        self.assertEqual(run({"host": "Cone3D", "n": 4})["observability"], [4, 7, 10, 13, 16, 19, 20])
        with self.assertRaises(Invalid):
            calc("evaluate", conductance=[[0]])
        self.assertEqual(calc("interval_read", table=[[1, 2], [0, 3]])["recovered"], [["1", "2"], ["0", "3"]])

    def test_sheets(self):
        result = calc("certs_allg_step1")
        self.assertEqual(result["pencil"]["determinant"], ["1", "-1"])
        self.assertEqual(result["pencil"]["exceptional_rational_strengths"], ["1"])
        self.assertTrue(result["s2"]["separate_nonzero_spectra"])
        self.assertEqual(result["first"]["blind_dimension"], 0)
        self.assertEqual(calc("certs_allg_step1", strength=1)["first"]["blind_dimension"], 1)
        self.assertEqual(calc("certs_allg_step1", prime=7)["prime"], 7)
        with self.assertRaises(Invalid):
            calc("certs_allg_step1", prime=6)

    def test_write_reset(self):
        base = calc("write_reset_baseline")["times"][1]
        self.assertEqual(base["receiver"], ["-25/36", "7/36", "-1/4", "-1/4"])
        self.assertEqual(base["first"], ["1/8", "337/1296"])
        self.assertEqual(base["second"], ["1/8", "1/16"])
        self.assertEqual(
            calc("write_reset_baseline", intervene=[4, 5, 6, 7])["times"][1]["receiver"], ["0"] * 4
        )
        spatial = calc("write_reset_blind")["signature"]
        self.assertEqual(spatial["pattern"], "ABCD")
        self.assertEqual(F(spatial["cross_ratio"]) * 10**6 // 1, 1755384)
        self.assertEqual(calc("write_reset_blind", host="FlatMeridian")["signature"]["pattern"], "AABB")
        self.assertFalse(
            calc("write_reset_band", powers=[[0, 1, 9], [1, 0, 1], [9, 1, 0]])["positive_semidefinite"]
        )

    def test_pads(self):
        original = calc("generated_setpoint_check")
        self.assertAlmostEqual(original["cone"]["matched"][0][0], -4.288962403718e-12, places=22)
        self.assertEqual(original["plane"]["matched"][1][0], 0)
        self.assertNotEqual(original["cone"], calc("generated_setpoint_check", shared=0.6)["cone"])
        with self.assertRaises(Invalid):
            calc("generated_setpoint_check", private=0.5)
        a = calc("shared_setpoint_terminal_ports")
        self.assertAlmostEqual(a["cone"]["mass"][1][0], 0.46816458878452244, places=12)
        self.assertNotEqual(
            a["cone"]["ratio"], calc("shared_setpoint_terminal_ports", delay=0)["cone"]["ratio"]
        )

    def test_specialized(self):
        self.assertEqual(calc("certs_evenclosure_verify")["rank"], 4)
        self.assertEqual(calc("certs_s2_gen_small")["adjugate_entry_gcd_degrees"], [0, 0])
        self.assertEqual(calc("fold_memory_face_check", n=3, coefficients=[1])["diagonal"], ["-8/15"])
        residue = calc("fold_memory_residues")
        self.assertEqual(residue["canonical_residue"], 33449)
        self.assertEqual(residue["reciprocal"]["value"], ["0"] * 6)
        self.assertEqual(residue["midpoint"]["value"], ["0", "1/12", "2/15", "1/16", "1/20", "0"])
        self.assertEqual(calc("fold_memory_setpoint_order_uniform_fit")["equilibrium"], "1/4")
        self.assertLess(float(calc("fold_memory_setpoint_order_fitted")["max_moment_error"]), 1e-40)
        self.assertEqual(calc("fold_memory_setpoint_order_all_time")["verdict"], "fits")
        self.assertEqual(
            calc(
                "fold_memory_setpoint_order_all_time",
                right={"volume": [1, 2], "conductance": [[0, 1], [1, 0]], "drive": [1, 0]},
            )["verdict"],
            "fails",
        )
