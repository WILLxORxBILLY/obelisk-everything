import itertools
import json
import unittest
from fractions import Fraction as F

from jsonschema import Draft202012Validator

from obelisk_local.boundary import Invalid
from obelisk_local.input_science import ROUTES
from obelisk_local.native import JOBS
from obelisk_local.registry import Strict


def solve(job, **changes):
    _, _, schema, run, example = ROUTES[job]
    data = {**example, **changes}
    Strict(schema).validate(data)
    return run(data)


class ScienceInputs(unittest.TestCase):
    def test_sources(self):
        roots = ("games", "dynamics", "sandwich", "emergence", "seam", "information", "unitary")
        paths = tuple(f"engine/{root}/" for root in roots)
        self.assertEqual(set(ROUTES), {j for j, (p, _) in JOBS.items() if p.startswith(paths)})
        for job, (_, _, schema, _, example) in ROUTES.items():
            with self.subTest(job=job):
                Draft202012Validator.check_schema(schema)
                self.assertFalse(Strict(schema).is_valid({**example, "path": "unused"}))
                self.assertLess(len(json.dumps(solve(job), allow_nan=False)), 100000)

    def test_suites(self):
        _, _, schema, run, example = ROUTES["games"]
        self.assertFalse(Strict(schema).is_valid({"games_chsh": {"script": "1"}}))
        self.assertFalse(Strict(schema).is_valid({"games": example}))
        with self.assertRaises(Invalid):
            run({})
        result = run({"games_ghz": ROUTES["games_ghz"][4]})
        self.assertEqual(result["games_ghz"]["joint_eigenspace_dimension"], 1)
        self.assertEqual(result["games_ghz"]["uniform_success"], "3/4")
        self.assertTrue(solve("games_magic_square")["all_contexts_exact"])
        self.assertFalse(solve("games_magic_square", targets="000000")["all_contexts_exact"])

    def test_shadows(self):
        _, _, _, run, _ = ROUTES["dynamics_consolidation"]
        self.assertEqual(run({"size": 2, "braids": [[0, 1]]})["stable_classes"], 13)
        self.assertEqual(run({"size": 2, "twists": [[0, 1]]})["stable_classes"], 9)
        self.assertEqual(solve("dynamics_consolidation")["stable_classes"], 56)
        self.assertTrue(
            solve("dynamics_flow_shadow", generator=[0, 1, 1], points=[0, "1/4", "1/2"])["divisible"]
        )
        self.assertEqual(solve("dynamics_port_loops")["selected_probability_mixed"], "1/8")
        with self.assertRaises(Invalid):
            solve("dynamics_flow_shadow", basis=[[1, 1], [2, 2]])

    def test_boundaries(self):
        r = solve("sandwich_four_block_orbits")
        self.assertEqual(r["orbit_size"] * r["stabilizer"], 6144)
        g = solve("sandwich_gapped_boundaries")
        self.assertEqual([h["trivializes"] for h in g["subgroups"]], [True, False])
        self.assertTrue(solve("sandwich_gapped_boundaries", ones=[])["coboundary"])

    def test_twisted_dihedral_boundaries(self):
        # D8 = (C2 x C2) semidirect C2 with the top bit swapping coordinates.
        def mul(x, y):
            swapped = (y & 4) | ((y & 1) << 1) | ((y & 2) >> 1)
            return x ^ (swapped if x & 4 else y)

        def support(a, b, c, d):
            w = (b >> 1 & 1) * (b & 1 ^ a >> 1 & 1) if a & 4 else (a >> 1 & 1) * (b & 1)
            return w and (c & 3) in (1, 2) and (d & 3) in (1, 2)

        table = [[mul(i, j) for j in range(8)] for i in range(8)]
        ones = [list(t) for t in itertools.product(range(8), repeat=4) if support(*t)]
        r = solve("sandwich_gapped_boundaries", table=table, ones=ones)
        self.assertEqual(r["free_subgroup_classes_mod_one"], 6)
        self.assertEqual(r["trivialization_classes_before_conjugation"], 23)
        self.assertEqual(r["minimal_boundaries"], 14)
        self.assertEqual(solve("sandwich_gapped_boundaries", table=table, ones=[])["minimal_boundaries"], 39)
        c8 = [[(x + y) % 8 for x in range(8)] for y in range(8)]
        self.assertEqual(solve("sandwich_gapped_boundaries", table=c8, ones=[])["minimal_boundaries"], 15)
        cube = [[x ^ y for x in range(8)] for y in range(8)]
        self.assertEqual(solve("sandwich_gapped_boundaries", table=cube, ones=[])["minimal_boundaries"], 199)

    def test_information(self):
        self.assertAlmostEqual(solve("information")["total_correlation_bits"], 1)
        self.assertEqual(solve("information_clifford_retention")["negative_mass"], "1/8")
        coeffs = [{"mask": 1, "value": "1/2"}, {"mask": 2, "value": "1/2"}]
        self.assertTrue(solve("information_clifford_retention", coefficients=coeffs)["nonnegative_sign_law"])
        low, high = map(F, solve("games_parity_wyner")["bracket_bits"])
        self.assertLessEqual(low, high)
        self.assertAlmostEqual(float(low), 1.26569820626)
        self.assertAlmostEqual(float(high), 1.26569820626)

    def test_seam(self):
        r = solve(
            "seam_firstlaw2", left_temperature=0.008, right_temperature=0.004, bond=0.3, regions=[8, 8, 8]
        )
        self.assertAlmostEqual(r["modular_commutator"], 0.00059879255049, places=10)
        self.assertAlmostEqual(r["heat_current"], 0.00000380730384, places=11)
        self.assertAlmostEqual(
            solve("seam_modcomm2", right_temperature=0.3)["modular_commutator"], 0, places=11
        )
        with self.assertRaises(Invalid):
            solve("seam_modcomm2", regions=[32, 32, 32])
