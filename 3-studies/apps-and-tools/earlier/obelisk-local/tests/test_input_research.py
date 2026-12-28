"""New data, known values and failures for the seven research folders."""

import unittest

from jsonschema import Draft202012Validator

from obelisk_local.boundary import Invalid, check_tree
from obelisk_local.input_research import ROUTES
from obelisk_local.native import JOBS

Q = "abelian_blind_twist_"


def calc(job, **changes):
    _, _, fields, fn, example = ROUTES[job]
    data = {**example, **changes}
    Draft202012Validator(fields).validate(data)
    out = fn(data)
    check_tree(out)
    return out


class ResearchInputs(unittest.TestCase):
    def test_inventory(self):
        self.assertEqual(set(ROUTES), {k for k, (path, _) in JOBS.items() if path.startswith("research/")})
        for _, _, fields, _, example in ROUTES.values():
            validator = Draft202012Validator(fields)
            validator.validate(example)
            self.assertFalse(validator.is_valid({**example, "file": "test"}))

    def test_quaternion(self):
        self.assertEqual(calc(Q + "partition", words=[])["partition"], "40")
        self.assertEqual(calc(Q + "state_space", words=["xaaa"])["partition"], "28")
        self.assertEqual(calc(Q + "swap_coset")["partition"], "19")
        self.assertEqual(calc(Q + "boundaries", beta=[])["beta_sum"], 28)
        self.assertEqual(calc(Q + "comparison_sha_exact")["subgroup_cocycle_failures"], 0)
        self.assertEqual(calc(Q + "comparison_certificate")["integral_torsion_diagonal"], [2, 2, 2, 8])
        self.assertEqual(
            calc(Q + "resolution_res", table=[[0, 1, 2], [1, 2, 0], [2, 0, 1]])["augmented_coboundaries"][1],
            [["3"]],
        )
        with self.assertRaises(Invalid):
            calc(Q + "partition", cycle=[[1, 1, 2, 3]])
        with self.assertRaises(Invalid):
            calc(Q + "resolution_res", table=[[0, 1], [1, 1]])
        with self.assertRaises(Invalid):
            calc(Q + "comparison_sha_exact", subgroup=[0, 1])

    def test_codes(self):
        enriques = ["0011", "1302"]
        result = calc("code_boundaries_replay", against=enriques)
        self.assertEqual((result["orbit_size"], result["ns_overlap"], result["ramond_supertrace"]), (1, 8, 8))
        result = calc("code_boundaries_witten_index_exact", generators=enriques)
        self.assertEqual(result["index_candidate"], 12)
        self.assertTrue(result["proportional_mod_jacobi"])
        self.assertEqual(
            calc("code_boundaries_n4_closure")["sides"][0]["ope"][0]["N4_coordinates"], list(range(6))
        )
        with self.assertRaises(Invalid):
            calc("code_boundaries_witten_index", generators=["0000"])

    def test_chart(self):
        job = "l_gct_086_search_rerun_rot"
        a, b, c = [1, -1, 0, 0], [0, 1, -1, 0], [0, 0, 1, -1]
        blocks = [{"base": [a], "directions": [c]}, {"base": [b], "directions": [c]}]
        point = {
            "shape": [2, 2],
            "blocks": blocks,
            "gauge_free": True,
            "initial": [a, b],
            "random_start": False,
        }
        result = calc(job, **point, trials=2)
        self.assertEqual(len(result["trials"]), 2)
        self.assertLessEqual(result["c"], result["c0"])
        with self.assertRaises(Invalid):
            calc(job, trials=8, steps=120)
        with self.assertRaises(Invalid):
            calc(job, **{**point, "initial": [a, c]})
        self.assertFalse(
            calc("l_gct_086_level_spaces_086_check", basis=[[[1, 0], [0, -1]]])[
                "all_subpermanent_sums_vanish"
            ]
        )

    def test_finite(self):
        out = calc("causal_boundary_rigidity_check", generators=[], shifts=[[1, 2], [1, 2]])
        self.assertEqual(out["logical_cosets"], 256)
        self.assertFalse(out["orthogonal"])
        self.assertTrue(out["square"]["identical_pairings"])
        self.assertEqual(out["square"]["singleton_pt_spectra"][0][0], [-0.125] * 4 + [0.125] * 12)
        with self.assertRaises(Invalid):
            calc("causal_boundary_rigidity_check", generators=[1, 4])
        self.assertEqual(calc("essential_classes_essential", polynomial=[[1, 1, 3], [1, 1, 3]])["sq1"], [])
        self.assertFalse(calc("essential_classes_klein", omega=[[0, 0], [0, 0]])["nontrivial"])
        self.assertFalse(calc("record_cutoffs_six_simplex", weights=[1, 2])["zero_mean_isotropic"])
        self.assertTrue(calc("record_cutoffs_six_sharp", edge_weights=[1] * 15)["negative_on_vertex_perps"])
        self.assertGreater(
            calc("cone_lattice_square", height=600)["count"], calc("cone_lattice_square")["count"]
        )
