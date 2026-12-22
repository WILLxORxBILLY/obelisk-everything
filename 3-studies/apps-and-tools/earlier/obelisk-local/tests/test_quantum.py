import itertools
import json
from fractions import Fraction
from math import pi, sqrt
from unittest import TestCase

import jsonschema
import numpy as np

from obelisk_local.quantum import (
    TOOLS,
    apex,
    holonomy,
    ising,
    polarity,
    quantum,
    retention,
    seam,
    shadow,
    wave,
)

ZERO = [[1, 0], [0, 0]]
ONE = [[0, 0], [0, 1]]
PLUS = [[0.5, 0.5], [0.5, 0.5]]
MIXED = [[0.5, 0], [0, 0.5]]
RIGHT = [[0.5, [0, -0.5]], [[0, 0.5], 0.5]]
X = [[0, 1], [1, 0]]
Z = [[1, 0], [0, -1]]


class QuantumRecovery(TestCase):
    def test_repaired_population_collision_and_dephasing(self):
        population = quantum({"states": [PLUS, MIXED], "probes": [ZERO]})["stages"][0]
        self.assertEqual(population["recovery"]["collision"], [0, 1])
        self.assertAlmostEqual(population["recovery"]["witness_trace_distance"], 0.5)
        self.assertEqual(population["binary_probe_information_bits"], [0.0])
        data = {"states": [PLUS, MIXED], "probes": [ZERO, PLUS], "steps": [{"fold": Z}]}
        a, b = quantum(data)["stages"]
        self.assertEqual(a["recovery"]["verdict"], "recovers")
        self.assertEqual(a["recovery"]["decoder_rows"], [0, 1])
        self.assertEqual(a["recovery"]["records"], [[50000000, 100000000], [50000000, 50000000]])
        self.assertAlmostEqual(a["holevo_bits"], 0.31127812445913283)
        self.assertAlmostEqual(a["binary_probe_information_bits"][1], a["holevo_bits"])
        self.assertEqual(b["recovery"]["verdict"], "collision")
        self.assertEqual(b["recovery"]["witness_trace_distance"], 0)
        self.assertAlmostEqual(a["single_copy"]["optimal_binary_success_probability"], 0.75)
        self.assertAlmostEqual(b["single_copy"]["optimal_binary_success_probability"], 0.5)
        self.assertFalse(a["single_copy"]["orthogonal_supports_within_tolerance"])
        self.assertEqual(b["holevo_bits"], 0)
        self.assertEqual(b["state_entropy_bits"], [1, 1])

    def test_unitary_hamiltonian_kraus_and_replay(self):
        out = quantum(
            {
                "states": [ZERO, ONE],
                "probes": [ZERO],
                "steps": [
                    {"unitary": X},
                    {"hamiltonian": X, "time": pi / 2},
                    {"kraus": [ZERO, [[0, 1], [0, 0]]]},
                ],
                "return_states": True,
            }
        )
        expected = [[[1], [0]], [[0], [1]], [[1], [0]], [[1], [1]]]
        for stage, row in zip(out["stages"], expected, strict=True):
            np.testing.assert_allclose(stage["probabilities"], row, atol=1e-12)
        self.assertAlmostEqual(out["stages"][0]["holevo_bits"], 1)
        self.assertAlmostEqual(out["stages"][-1]["holevo_bits"], 0)
        self.assertEqual(
            quantum({"states": out["final_states"], "probes": [ZERO]})["stages"][0]["recovery"]["collision"],
            [0, 1],
        )

    def test_cross_target_supports(self):
        stage = quantum({"states": [ZERO, ZERO, ONE], "probes": [PLUS], "targets": [0, 0, 1]})["stages"][0]
        self.assertEqual(stage["recovery"]["verdict"], "collision")
        self.assertTrue(stage["single_copy"]["orthogonal_supports_within_tolerance"])
        self.assertEqual(stage["single_copy"]["optimal_binary_success_probability"], 1)
        stage = quantum({"states": [ZERO, ZERO, ZERO], "probes": [PLUS], "targets": [0, 0, 1]})["stages"][0]
        self.assertAlmostEqual(stage["single_copy"]["optimal_binary_success_probability"], 2 / 3)

    def test_complex_probe(self):
        p = quantum({"states": [RIGHT], "probes": [RIGHT, PLUS]})["stages"][0]
        self.assertEqual(p["probabilities"], [[1.0, 0.5]])

    def test_equal_targets_and_types(self):
        data = {"states": [PLUS, MIXED], "probes": [ZERO]}
        self.assertEqual(
            quantum(dict(data, targets=[1, True]))["stages"][0]["recovery"]["verdict"], "collision"
        )
        self.assertEqual(quantum(dict(data, targets=[1, 1]))["stages"][0]["recovery"]["verdict"], "recovers")

    def test_rounded_record_semantics(self):
        data = {"states": [MIXED, [[0.504, 0], [0, 0.496]]], "probes": [ZERO]}
        self.assertEqual(quantum(dict(data, digits=2))["stages"][0]["recovery"]["verdict"], "collision")
        self.assertEqual(quantum(dict(data, digits=3))["stages"][0]["recovery"]["verdict"], "recovers")
        tied = quantum({"states": [PLUS], "probes": [ZERO], "steps": [{"fold": Z}], "digits": 0})
        self.assertEqual(tied["stages"][-1]["recovery"]["records"], [[1]])
        self.assertEqual(tied["stages"][-1]["recovery"]["min_distance_to_rounding_boundary"], 0.0)

    def test_validation(self):
        data = {"states": [ZERO], "probes": [ZERO]}
        for changes in [
            {"states": [[[1, 0], [1, 0]]]},
            {"states": [[[0, 0], [0, 0]]]},
            {"states": [[[1.2, 0], [0, -0.2]]]},
            {"probes": [X]},
            {"probes": [[[1.1, 0], [0, 0.5]]]},
            {"probes": [[[True]]]},
            {"probes": [[[float("nan"), 0], [0, 0]]]},
            {"states": [[["path", 0], [0, 0]]]},
            {"states": [[[1], [1, 0]]]},
            {"probes": [[[1]]]},
            {"steps": [{"unitary": ZERO}]},
            {"targets": []},
            {"steps": [{"kraus": [ZERO]}]},
            {"steps": [{"fold": MIXED}]},
            {"steps": [{"hamiltonian": [[1, 0], [1, 0]], "time": 0.1}]},
            {"steps": [{"unitary": X, "fold": Z}]},
            {"steps": [{"unitary": X}] * 13},
            {"states": [ZERO] * 17},
            {"states": [ZERO] * 16, "probes": [ZERO] * 16, "steps": [{"unitary": X}] * 5},
            {"states": [np.eye(16).tolist()] * 3, "return_states": True},
        ]:
            with self.subTest(changes=changes), self.assertRaises(ValueError):
                quantum(data | changes)
        with self.assertRaises(jsonschema.ValidationError):
            jsonschema.validate(data | {"steps": [{"exec": "code"}]}, TOOLS["quantum"][1])

    def test_all_schemas_are_objects(self):
        for _, schema, _ in TOOLS.values():
            self.assertFalse(schema["additionalProperties"])
            jsonschema.Draft202012Validator.check_schema(schema)


class NativePhysics(TestCase):
    def test_holonomy_triangle(self):
        loop = [ZERO, PLUS, RIGHT]
        result = holonomy({"loop": loop, "second_loop": [ZERO, RIGHT, PLUS]})
        self.assertAlmostEqual(result["loop"]["eigenphases_radians"][0], -pi / 4)
        self.assertAlmostEqual(result["second_loop"]["eigenphases_radians"][0], pi / 4)
        self.assertAlmostEqual(result["loop"]["min_overlap_singular_value"], sqrt(0.5))
        self.assertAlmostEqual(result["commutator_norm"], 0.0)
        self.assertAlmostEqual(result["constant_projector_control"]["eigenphases_radians"][0], 0.0)
        for request in [
            {"loop": [ZERO, ONE]},
            {"loop": [MIXED]},
            {"loop": [ZERO], "second_loop": [ONE]},
            {"loop": [ZERO, [[1, 0], [0, 1]]]},
        ]:
            with self.assertRaises(ValueError):
                holonomy(request)

    def test_noncommuting_loops(self):
        # Apply the rank-one triangle to one vector, leaving its orthogonal
        # partner fixed. Rotate that vector by 45 degrees on the second loop.
        def loop(angle):
            p = np.array([np.cos(angle), np.sin(angle), 0])
            complement = np.array([-np.sin(angle), np.cos(angle), 0])
            z = np.array([0, 0, 1j])
            route = []
            for v in (p, (p + z.imag) / sqrt(2), (p + z) / sqrt(2)):
                projector = np.outer(v, v.conj()) + np.outer(complement, complement)
                route.append(np.stack((projector.real, projector.imag), axis=-1).tolist())
            return route

        result = holonomy({"loop": loop(0), "second_loop": loop(pi / 4)})
        self.assertAlmostEqual(result["commutator_norm"], 1 - sqrt(0.5))

    def test_exact_retention_hierarchy(self):
        for d in range(1, 11):
            scores = []
            for k in range(d + 1):
                out = retention({"d": d, "k": k})
                scores.append(Fraction(out["max_visibility"]))
                probabilities = list(map(Fraction, out["grid_probabilities"]))
                self.assertEqual(sum(probabilities), 1)
                self.assertGreaterEqual(min(probabilities), 0)
                self.assertEqual(sum(t * p for t, p in zip(out["grid"], probabilities)), d * scores[-1])
            self.assertEqual(scores[0], 0)
            self.assertEqual(scores[1], Fraction(1, d))
            self.assertEqual(scores[-2], Fraction(d - 1, d))
            self.assertEqual(scores[-1], 1)
            self.assertTrue(all(x < y for x, y in itertools.pairwise(scores)))
        for d, k in [(0, 0), (15, 8), (3, 4), (1, True)]:
            with self.assertRaises(ValueError):
                retention({"d": d, "k": k})

    def test_scattering_thermal_controls(self):
        data = {"bond": 0.5, "left_temperature": 2, "right_temperature": 0.5}
        out = seam(data)
        self.assertAlmostEqual(out["mean_transmission"], 0.4)
        self.assertGreater(out["heat_current"], 0)
        self.assertGreater(out["entropy_production"], out["mutual_information_rate"])
        for key in ["max_splitting_error", "thermal_identity_error", "gauge_transmission_error"]:
            self.assertLess(out[key], 1e-12)
        for value in out["equal_temperature_control"].values():
            self.assertAlmostEqual(value, 0.0)
        self.assertEqual(seam(dict(data, bond=0))["heat_current"], 0.0)
        self.assertAlmostEqual(seam(dict(data, bond=1))["mutual_information_rate"], 0.0)

    def test_apex_friedrichs_control(self):
        data = {"alpha": -2, "cells": [[0.92, 0.8, 0], [0.8, 0.55, 0.4]], "prepare": 0, "times": [0, 0.1]}
        a, b = apex(data), apex(dict(data, alpha="friedrichs"))
        for out in [a, b]:
            self.assertAlmostEqual(out["native_port_probabilities"][0][0], 1.0)
            self.assertLess(out["max_norm_error"], 1e-8)
            self.assertAlmostEqual(out["interior_only_probability"][0], 0.0)
            self.assertGreater(out["interior_only_probability"][1], 0.0)
            json.dumps(out, allow_nan=False)
        self.assertGreater(
            abs(a["native_port_probabilities"][1][0] - b["native_port_probabilities"][1][0]), 0.05
        )
        for changes in [{"cells": [[0.8, 0.8, 0]]}, {"alpha": "unknown"}, {"prepare": 2}]:
            with self.assertRaises(ValueError):
                apex(data | changes)

    def test_stochastic_division(self):
        data = {"hamiltonian": X, "start": 0.7, "end": 0.9}
        self.assertLess(shadow(data)["min_entry"], -0.16)
        self.assertEqual(shadow(dict(data, start=0.4))["verdict"], "stochastic_within_tolerance")
        self.assertEqual(shadow(dict(data, start=pi / 4))["verdict"], "inconclusive")

    def test_ising(self):
        for n in range(2, 7):
            answer = ising({"sites": n})
            self.assertEqual(answer["defect_rank"], 2 ** (n - 1))
            self.assertEqual(answer["shadow_rank"], 1)
            self.assertLess(answer["fusion_error"], 1e-12)
            self.assertLess(answer["translated_square_error"], 1e-12)
        with self.assertRaises(ValueError):
            ising({"sites": 20})

    def test_gram_blindness(self):
        phases = polarity({"sectors": 8, "u": 0.35, "v": 1.15})["phases"]
        for record, expected in zip(phases, [0, 1, -1]):
            self.assertAlmostEqual(record["gram_difference"], 0)
            self.assertEqual(record["winding"], expected)
            self.assertAlmostEqual(record["contour_winding"], expected)
        with self.assertRaises(ValueError):
            polarity({"sectors": 8, "u": 1, "v": 1})

    def test_characteristic_waves(self):
        data = {"boundary_v": [0, 0.25, 0.5, 1], "boundary_u": [0, 0.5, 1], "du": 0.1, "dv": 0.1}
        out = wave(dict(data, mass_squared=0, coupling=0))
        expected = np.add.outer(data["boundary_u"], data["boundary_v"])
        np.testing.assert_allclose(out["field"], expected)
        self.assertLess(wave(data)["max_discrete_residual"], 1e-11)
        with self.assertRaises(ValueError):
            wave(dict(data, boundary_v=[1, 1]))
