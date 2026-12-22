# SPDX-License-Identifier: MIT
"""State Law calculations on explicitly supplied windows."""
from __future__ import annotations

import json
import math
import unittest
from pathlib import Path

from obelisk.window import InputError, assess

FIXTURE = Path(__file__).resolve().parents[1] / "src" / "obelisk" / "examples" / "synthetic-window.json"

RESULT_KEYS = {
    "status",
    "verdict",
    "synthetic",
    "invocation",
    "window",
    "l1",
    "l2",
    "endpoints",
    "raw_change",
    "normalization",
    "l3",
    "v",
    "numeric_zero",
    "contradictory_pairing",
    "sources",
    "assumptions",
    "limits",
}


def payload():
    return {
        "synthetic": True,
        "invocation": {
            "id": "synthetic-invocation",
            "axiom": {"fixed": True, "name": "synthetic-axiom"},
            "moment_start": 0,
            "moment_end": 2,
        },
        "window": {
            "start": 0,
            "end": 1,
            "within_invocation": True,
            "l1_constant": True,
        },
        "l1": 1,
        "l2": 0.5,
        "endpoints": {"start": {"gap": 1.0}, "end": {"gap": 0.25}},
        "normalization": {
            "name": "signed_unit_fraction",
            "scale": 1,
            "scope": "Test selection only.",
            "assumptions": "Scale is one gap unit for this test.",
        },
    }


def with_changes(changes):
    data = payload()
    for path, value in changes.items():
        cursor = data
        keys = path.split(".")
        for key in keys[:-1]:
            cursor = cursor[key]
        if value is _DELETE:
            cursor.pop(keys[-1], None)
        else:
            cursor[keys[-1]] = value
    return data


class _Delete:
    pass


_DELETE = _Delete()


class WindowAssessmentTests(unittest.TestCase):
    def test_documented_synthetic_fixture_is_a_positive_reading(self):
        result = assess(json.loads(FIXTURE.read_text(encoding="utf-8")))
        raw = 0.75
        l3 = raw / (1.0 + abs(raw))
        self.assertEqual(set(result), RESULT_KEYS)
        self.assertEqual(result["status"], "reading")
        self.assertEqual(result["verdict"], "reading")
        self.assertTrue(result["synthetic"])
        self.assertEqual(result["l1"], 1)
        self.assertEqual(result["l2"], 0.5)
        self.assertEqual(result["raw_change"], raw)
        self.assertTrue(math.isclose(result["l3"], l3))
        self.assertTrue(math.isclose(result["v"], 0.5 * l3))
        self.assertFalse(result["numeric_zero"])
        self.assertIsNone(result["contradictory_pairing"])
        self.assertTrue(result["normalization"]["applied"])
        self.assertNotEqual(result["l3"], raw / (1.0 - 0.0))
        self.assertIn("theory/THEORY.md §7", " ".join(result["sources"]))
        self.assertIn("Null is not zero.", result["limits"])

    def test_reading_quantities_stay_distinct(self):
        result = assess(payload())
        self.assertEqual(result["v"], result["l2"] * result["l3"])
        self.assertEqual(result["l1"], 1)
        self.assertNotEqual(result["raw_change"], result["l3"])
        self.assertGreater(result["l3"], 0)
        self.assertGreater(result["v"], 0)

    def test_known_activation_may_be_one(self):
        result = assess(with_changes({"l2": 1}))
        self.assertEqual(result["status"], "reading")
        self.assertEqual(result["l2"], 1.0)

    def test_numeric_zero_is_a_reading(self):
        result = assess(with_changes({"endpoints.start.gap": 0.4, "endpoints.end.gap": 0.4}))
        self.assertEqual(result["status"], "reading")
        self.assertEqual(result["raw_change"], 0.0)
        self.assertEqual(result["l3"], 0.0)
        self.assertEqual(result["v"], 0.0)
        self.assertTrue(result["numeric_zero"])

    def test_supplied_zero_gap_is_evidence(self):
        result = assess(with_changes({"endpoints.start.gap": 0, "endpoints.end.gap": 1}))
        self.assertEqual(result["status"], "reading")
        self.assertEqual(result["endpoints"]["start"]["gap_source"], "supplied")
        self.assertEqual(result["raw_change"], -1.0)
        self.assertLess(result["l3"], 0)
        self.assertLess(result["v"], 0)

    def test_absent_when_no_axiom_is_fixed(self):
        data = with_changes({
            "invocation.axiom": {"fixed": False},
            "l1": _DELETE,
            "l2": 0,
        })
        result = assess(data)
        self.assertEqual(result["status"], "absent")
        self.assertEqual(result["verdict"], "absent")
        self.assertIsNone(result["l1"])
        self.assertEqual(result["l2"], 0.0)
        self.assertIsNone(result["l3"])
        self.assertIsNone(result["v"])
        self.assertFalse(result["numeric_zero"])

    def test_absent_does_not_use_positive_activation_as_a_reading(self):
        data = with_changes({
            "invocation.axiom": {"fixed": False},
            "l1": _DELETE,
            "l2": 0.9,
        })
        result = assess(data)
        self.assertEqual(result["status"], "absent")
        self.assertIsNone(result["v"])

    def test_absent_allows_missing_activation(self):
        data = with_changes({
            "invocation.axiom": {"fixed": False},
            "l1": _DELETE,
            "l2": _DELETE,
        })
        result = assess(data)
        self.assertEqual(result["status"], "absent")
        self.assertIsNone(result["l2"])
        self.assertIsNone(result["v"])

    def test_l1_without_an_axiom_is_invalid(self):
        data = with_changes({"invocation.axiom": {"fixed": False}, "l1": 0})
        with self.assertRaises(InputError) as caught:
            assess(data)
        self.assertIn("L1 is defined only relative to a fixed axiom", str(caught.exception))
        self.assertIn("not treated as zero", str(caught.exception))

    def test_missing_l1_is_not_zero(self):
        data = with_changes({"l1": _DELETE})
        with self.assertRaises(InputError) as caught:
            assess(data)
        self.assertIn("Operativity L1 is missing", str(caught.exception))
        self.assertIn("not treated as zero", str(caught.exception))

    def test_inoperative_when_activation_is_missing(self):
        result = assess(with_changes({"l1": 0, "l2": _DELETE}))
        self.assertEqual(result["status"], "inoperative")
        self.assertEqual(result["verdict"], "inoperative")
        self.assertIsNone(result["l2"])
        self.assertIsNone(result["v"])
        self.assertFalse(result["numeric_zero"])

    def test_known_zero_activation_with_inoperative_axiom_is_not_a_numeric_zero(self):
        result = assess(with_changes({"l1": 0, "l2": 0}))
        self.assertEqual(result["status"], "inoperative")
        self.assertEqual(result["l2"], 0.0)
        self.assertIsNone(result["v"])
        self.assertFalse(result["numeric_zero"])
        self.assertIsNone(result["contradictory_pairing"])

    def test_unsigned_when_activation_evidence_is_missing(self):
        result = assess(with_changes({"l2": None}))
        self.assertEqual(result["status"], "unsigned")
        self.assertIsNone(result["l2"])
        self.assertIsNone(result["l3"])
        self.assertIsNone(result["v"])
        self.assertFalse(result["numeric_zero"])

    def test_missing_gap_stays_missing(self):
        result = assess(with_changes({"endpoints.end.gap": None}))
        self.assertEqual(result["status"], "unsigned")
        self.assertIsNone(result["endpoints"]["end"]["gap"])
        self.assertEqual(result["endpoints"]["end"]["gap_source"], "missing")
        self.assertIsNone(result["raw_change"])
        self.assertIsNone(result["l3"])
        self.assertIsNone(result["v"])
        self.assertFalse(result["normalization"]["applied"])

    def test_omitted_gap_is_not_coerced_to_zero(self):
        data = payload()
        del data["endpoints"]["end"]["gap"]
        result = assess(data)
        self.assertEqual(result["status"], "unsigned")
        self.assertIsNone(result["endpoints"]["end"]["gap"])
        self.assertNotEqual(result["endpoints"]["end"]["gap"], 0)

    def test_operative_with_known_zero_activation_has_no_verdict(self):
        result = assess(with_changes({
            "l2": 0,
            "endpoints.start.gap": 0.4,
            "endpoints.end.gap": 0.4,
            "normalization": _DELETE,
        }))
        self.assertEqual(result["status"], "contradictory")
        self.assertIsNone(result["verdict"])
        self.assertEqual(result["contradictory_pairing"], "operative_with_known_zero_activation")
        self.assertEqual(result["l2"], 0.0)
        self.assertIsNone(result["l3"])
        self.assertIsNone(result["v"])
        self.assertFalse(result["numeric_zero"])
        self.assertNotEqual(result["status"], "unsigned")

    def test_inoperative_with_positive_activation_has_no_verdict(self):
        result = assess(with_changes({"l1": 0, "l2": 0.2}))
        self.assertEqual(result["status"], "contradictory")
        self.assertIsNone(result["verdict"])
        self.assertEqual(
            result["contradictory_pairing"],
            "inoperative_with_known_positive_activation",
        )
        self.assertIsNone(result["v"])
        self.assertNotEqual(result["status"], "inoperative")

    def test_reading_without_normalization_is_invalid(self):
        with self.assertRaises(InputError) as caught:
            assess(with_changes({"normalization": _DELETE}))
        self.assertIn("caller-selected normalization", str(caught.exception))
        self.assertIn("does not select one", str(caught.exception))

    def test_unknown_normalization_is_not_replaced(self):
        data = payload()
        data["normalization"]["name"] = "tanh"
        with self.assertRaises(InputError) as caught:
            assess(data)
        self.assertIn("Unknown normalization", str(caught.exception))
        self.assertIn("does not substitute", str(caught.exception))

    def test_scale_changes_l3_and_stays_inside_bounds(self):
        narrow = assess(payload())
        wide = assess(with_changes({"normalization.scale": 3}))
        self.assertGreater(narrow["l3"], wide["l3"])
        self.assertGreater(wide["l3"], 0)
        self.assertLess(narrow["l3"], 1)
        zero = assess(with_changes({
            "normalization.scale": 3,
            "endpoints.start.gap": 2,
            "endpoints.end.gap": 2,
        }))
        self.assertEqual(zero["l3"], 0.0)

    def test_state_volume_uses_the_cone_formula(self):
        cone = math.pi / 3
        result = assess(with_changes({
            "endpoints.start": {"state_volume": cone + 1.5},
            "endpoints.end": {"state_volume": cone + 0.5},
        }))
        self.assertEqual(result["status"], "reading")
        self.assertEqual(result["endpoints"]["start"]["gap_source"], "state_volume")
        self.assertTrue(math.isclose(result["endpoints"]["start"]["gap"], 1.5))
        self.assertTrue(math.isclose(result["endpoints"]["end"]["gap"], 0.5))
        self.assertTrue(math.isclose(result["raw_change"], 1.0))
        self.assertIn("theory/THEORY.md §4", " ".join(result["sources"]))

    def test_disagreement_between_gap_and_state_volume_is_invalid(self):
        cone = math.pi / 3
        with self.assertRaises(InputError) as caught:
            assess(with_changes({
                "endpoints.start": {"gap": 1.0, "state_volume": cone + 2.0},
            }))
        self.assertIn("disagree", str(caught.exception))

    def test_prose_and_corpus_fields_are_not_window_inputs(self):
        for field in ("text", "corpus", "essay", "document"):
            data = payload()
            data[field] = "Prose is not measured by this core."
            with self.assertRaises(InputError) as caught:
                assess(data)
            self.assertIn(f"Unknown field '{field}'", str(caught.exception))

    def test_point_coordinates_are_not_a_window_input(self):
        data = payload()
        data["points"] = [{"x": 1, "y": 0, "height": 0}]
        with self.assertRaises(InputError) as caught:
            assess(data)
        self.assertIn("Unknown field 'points'", str(caught.exception))

    def test_nonfinite_and_out_of_range_values_are_invalid(self):
        cases = [
            with_changes({"l2": 1.5}),
            with_changes({"l2": -0.1}),
            with_changes({"l2": math.nan}),
            with_changes({"endpoints.start.gap": -0.2}),
            with_changes({"endpoints.end.gap": math.inf}),
            with_changes({"l1": True}),
            with_changes({"l2": True}),
            with_changes({"l1": 2}),
            with_changes({"window.end": 0}),
            with_changes({"window.start": 1, "window.end": 1}),
            with_changes({"invocation.moment_end": 0}),
            with_changes({"window.end": 3}),
            with_changes({"window.l1_constant": False}),
            with_changes({"window.within_invocation": False}),
            with_changes({"normalization.scale": 0}),
            with_changes({"invocation.axiom": {"fixed": True, "name": "  "}}),
            with_changes({"invocation.axiom": {"fixed": False, "name": "named"}}),
            ["not-an-object"],
        ]
        for data in cases:
            with self.subTest(data=data), self.assertRaises(InputError):
                assess(data)

    def test_multiple_structural_errors_are_reported_together(self):
        with self.assertRaises(InputError) as caught:
            assess(with_changes({"l2": 5, "window.end": 0}))
        text = str(caught.exception)
        self.assertIn("Known L2", text)
        self.assertIn("Window end", text)

    def test_normalization_text_must_be_declared_by_the_caller(self):
        data = payload()
        data["normalization"]["scope"] = "  "
        data["normalization"]["assumptions"] = ""
        with self.assertRaises(InputError) as caught:
            assess(data)
        text = str(caught.exception)
        self.assertIn("scope", text)
        self.assertIn("assumptions", text)

    def test_result_records_assumptions_and_does_not_name_a_drawing_rule(self):
        result = assess(payload())
        self.assertGreater(len(result["assumptions"]), 0)
        self.assertIn("signed_unit_fraction", result["normalization"]["name"])
        self.assertIn("not the general theory", result["normalization"]["formula_status"])
        blob = json.dumps(result)
        self.assertNotIn("hull", blob)
        self.assertNotIn("shadow", blob)


if __name__ == "__main__":
    unittest.main()
