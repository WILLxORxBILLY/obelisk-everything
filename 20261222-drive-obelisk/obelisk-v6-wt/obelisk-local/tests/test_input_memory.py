"""Independent parameter, witness, and negative checks on supplied memory data."""

import unittest

from obelisk_local.boundary import Invalid
from obelisk_local.input_memory import ROUTES
from obelisk_local.registry import dispatch


def run(job, **options):
    args = {"job": job, "data": {**ROUTES[job][-1], **options}}
    return dispatch("problem_run", args)["result"]


class MemoryInputs(unittest.TestCase):
    def test_response(self):
        exact = run("memory_check", readout=[[1], [-1]])
        self.assertTrue(exact["matches"])
        targets = exact["probabilities"]
        targets[2] = ["1/3"]
        imperfect = run("memory_check", readout=[[1], [-1]], targets=targets)
        self.assertEqual(imperfect["witness"], [1, 0, 0])
        self.assertEqual(imperfect["max_error"], "1/3")
        self.assertAlmostEqual(run("memory_check", targets=targets)["max_error"], 1 / 6)
        with self.assertRaises(Invalid):
            run("memory_check", gates=[[[1, 1], [0, 1]]])
        with self.assertRaises(Invalid):
            run("memory_check", words=[[1]])
        with self.assertRaises(Invalid):
            run("memory_check", readout=[[1e-150], [-1]])

    def test_vertices(self):
        job = "memory_four_state_hadamard"
        self.assertTrue(run(job)["contains_diamond"])
        self.assertTrue(run(job, visibility=1)["contains_diamond"])
        scaled = [["1/3" if z == 1 else "-1/3" for z in row] for row in ROUTES[job][-1]["vertices"]]
        self.assertTrue(run(job, vertices=scaled, visibility="1/3")["contains_diamond"])
        self.assertFalse(run(job, vertices=scaled, visibility="1/2")["contains_diamond"])
        self.assertEqual(run(job, vertices=[[-1], [1]])["rank"], 2)
        self.assertFalse(run(job, vertices=[[1], [1]])["contains_diamond"])

    def test_cyclotomic_words(self):
        normal = run("memory_four_state_sixty", words=[[0, 0, 1], [1, 0, 0], [0, 1], [1, 0]])
        self.assertTrue(all(normal["column_stochastic"]))
        self.assertEqual(normal["words"][0]["reading"], normal["words"][1]["reading"])
        self.assertNotEqual(normal["words"][2]["reading"], normal["words"][3]["reading"])
        invalid = run("memory_four_state_sixty", b=0.9)
        self.assertTrue(all(invalid["exact_gate_equations"]))
        self.assertFalse(invalid["column_stochastic"][2])

    def test_branch(self):
        job = "memory_bm010_branch_cover"
        fixed, varied = run(job), run(job, product=0.5773)
        self.assertTrue(fixed["certified"] and varied["certified"])
        self.assertNotEqual(fixed["slabs"][0]["r"], varied["slabs"][0]["r"])
        self.assertEqual(varied["joined"], [True])
        with self.assertRaises(Invalid):
            run(job, left=0.8, right=0.75)

    def test_local_witnesses(self):
        trial = run("bm010_anchors", a=0.76, b=0.7597, radius=0.00085)
        self.assertTrue(all(z["verified"] for z in trial["images"]))
        own = trial["images"][0]
        key = "memory_bm010_certify_image_peak"
        checked = run(key, b=0.7597, multipliers=own["proposal"]["multipliers"], columns=own["basis"])
        self.assertEqual(own["witness_sha256"], checked["images"][0]["witness_sha256"])
        self.assertFalse(run(key, b=0.7597, multipliers=[0] * 34)["images"][0]["verified"])
        with self.assertRaises(Invalid):
            run(key, columns=[0] * 31, multipliers=[1] * 34)

    def test_box(self):
        key = "memory_bm010_quadratic_cover"
        out = run(key, coordinate=2, orientation="original")["contractions"][0]
        self.assertEqual(out["bounds_checked"], 2)
        self.assertEqual(out["box"][2][0], 206442897540926)
        self.assertTrue(
            run(key, coordinate=3, orientation="original", box=[[0, 0]] * 30)["contractions"][0][
                "empty_intersection"
            ]
        )

    def test_stationary(self):
        fixed = run("bm010_anchors", stationary=True)
        varied = run("bm010_anchors", b=0.7597, stationary=True, seed=[0.0194, 0.0172])
        for result, expected in ((fixed, 0.760308581336485), (varied, 0.7603230733354968)):
            self.assertAlmostEqual(int(result["root"]["a"]["lo_numerator"]) / 10**85, expected, places=14)
            self.assertTrue(result["stationary_check"]["strict_inclusion"])
            self.assertLess(
                int(result["stationary_check"]["r_second_derivative_interval"]["hi_numerator"]), 0
            )
            self.assertTrue(all(z["verified"] for z in result["images"]))
        self.assertNotEqual(fixed["epsilon"], varied["epsilon"])
