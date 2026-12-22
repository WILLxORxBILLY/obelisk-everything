"""Unit tests for standalone Obelisk v3 ML-learned placement ([R-027])."""
from __future__ import annotations

import unittest

from engine.learned_map.placement import fit_linear_cone_map, project_to_admissible_cell


class LearnedPlacementTests(unittest.TestCase):
    def test_fit_and_admissible_cell_projection(self) -> None:
        apex = [0.0, 0.0, 0.0]
        feats = [[0.2, 0.5, -0.1], [0.8, -0.3, 0.4], [-0.5, 0.9, 0.2], [1.1, 0.2, -0.6]]
        targets = [0.3, 0.7, 0.5, 0.9]
        w_d, w_q = fit_linear_cone_map(feats, targets, pinned_apex_features=apex)
        for f in feats:
            cell = project_to_admissible_cell(f, w_d, w_q, pinned_apex_features=apex)
            self.assertGreaterEqual(cell.h, 0.0)
            self.assertLess(cell.h, 1.0)
            self.assertGreaterEqual(cell.r, 1.0 - cell.h - 1e-12)
            self.assertLessEqual(cell.r, 1.0 + 1e-12)

    def test_native_profile_bound_keeps_r_within_twice_depth(self) -> None:
        apex = [0.0, 0.0, 0.0]
        feats = [[0.05, 0.9, -0.7], [0.02, -1.5, 0.4], [0.1, 0.3, 2.0], [1.1, 0.2, -0.6]]
        w_d, w_q = fit_linear_cone_map(feats, [0.1, 0.2, 0.3, 0.9], pinned_apex_features=apex)
        for f in feats:
            cell = project_to_admissible_cell(f, w_d, w_q, pinned_apex_features=apex, native_profile_bound=True)
            self.assertGreaterEqual(cell.r, cell.d_apex - 1e-12)
            self.assertLessEqual(cell.r, min(1.0, 2.0 * cell.d_apex) + 1e-12)


if __name__ == "__main__":
    unittest.main()
