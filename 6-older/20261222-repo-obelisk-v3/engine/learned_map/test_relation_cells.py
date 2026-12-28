"""Tests for relations -> canon cells (pure stdlib)."""
from __future__ import annotations

import math
import unittest

from engine.learned_map.relation_cells import compile_relations

LEVELS = {"atom": 0.2, "rule": 0.8, "case": 0.2, "axiom_near": 0.95}


class RelationCellTests(unittest.TestCase):
    def test_two_levels_become_the_two_setpoint_heights(self) -> None:
        out = compile_relations("A", LEVELS, [{"id": "r1", "from": "atom", "to": "rule", "theta": 0.5}])
        cell = out["cells"][0]
        self.assertEqual((cell["a"], cell["b"]), (0.8, 0.2))
        self.assertAlmostEqual(cell["r"], 0.8)
        self.assertAlmostEqual(cell["departure"], 0.6)
        self.assertAlmostEqual(cell["span"], math.log(4.0))
        self.assertEqual(cell["direction"], "up")
        self.assertFalse(cell["roughness_family_ok"])  # wide-span: needs the smooth family
        self.assertEqual(len(out["model_id"]), 64)

    def test_direction_is_kept_separately_from_the_sorted_heights(self) -> None:
        out = compile_relations("A", LEVELS, [{"id": "up", "from": "atom", "to": "rule", "theta": 0.0},
                                              {"id": "down", "from": "rule", "to": "atom", "theta": 1.0}])
        self.assertEqual([c["direction"] for c in out["cells"]], ["up", "down"])
        self.assertEqual({(c["a"], c["b"]) for c in out["cells"]}, {(0.8, 0.2)})

    def test_equal_levels_give_a_coalesced_cell(self) -> None:
        out = compile_relations("A", LEVELS, [{"id": "flat", "from": "atom", "to": "case", "theta": 0.0}])
        self.assertTrue(out["cells"][0]["coalesced"])
        self.assertEqual(out["cells"][0]["direction"], "level")

    def test_collisions_absent_reference_and_bad_levels(self) -> None:
        rels = [{"id": "x", "from": "atom", "to": "rule", "theta": 0.0},
                {"id": "y", "from": "case", "to": "rule", "theta": 0.0}]
        with self.assertRaises(ValueError):
            compile_relations("A", LEVELS, rels)
        self.assertEqual(len(compile_relations("A", LEVELS, rels, allow_merged_profiles=True)["cells"]), 2)
        with self.assertRaises(ValueError):
            compile_relations("", LEVELS, rels[:1])
        with self.assertRaises(ValueError):
            compile_relations("A", {"atom": 1.0, "rule": 0.5}, rels[:1])

    def test_model_id_is_deterministic(self) -> None:
        rels = [{"id": "r1", "from": "atom", "to": "axiom_near", "theta": 2.0}]
        self.assertEqual(compile_relations("A", LEVELS, rels)["model_id"],
                         compile_relations("A", dict(LEVELS), list(rels))["model_id"])
        self.assertNotEqual(compile_relations("A", LEVELS, rels)["model_id"],
                            compile_relations("B", LEVELS, rels)["model_id"])


if __name__ == "__main__":
    unittest.main()
