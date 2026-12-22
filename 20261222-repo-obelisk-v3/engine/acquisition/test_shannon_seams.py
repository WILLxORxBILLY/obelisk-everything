"""Regressions for signed, ordered and support-sensitive Shannon retention."""
import unittest

import numpy as np

from engine.acquisition.shannon_seams import context_cut, signed_cell_bits, walk_endpoint_orders
from engine.checks_2031.check_shannon_seams import cell_calculus


class ShannonSeamTests(unittest.TestCase):
    def test_walk_retains_order_and_signed_polarity(self):
        x = np.indices((2,) * 5)
        for interaction in ((0, 4), (0, 2, 4), tuple(range(5))):
            parity = (-1)**x[list(interaction)].sum(axis=0)
            for strength in (0.6, -0.6, 1.0):
                p = (1 + strength * parity) / parity.size
                orders = walk_endpoint_orders(p)
                self.assertEqual([step.order for step in orders], list(range(1, 6)))
                expected = np.zeros(5)
                expected[len(interaction) - 1] = 0.2780719051126378 if abs(strength) < 1 else 1
                np.testing.assert_allclose([step.added_bits for step in orders], expected, atol=1e-11, rtol=0)
                self.assertAlmostEqual(signed_cell_bits(p, 0, 4, (0,)*5), np.log2(1 + strength))
                np.testing.assert_array_equal(orders[-1].law, p)

    def test_walk_matches_flanks_and_telescopes_on_a_mixed_law(self):
        p = np.random.default_rng(74).random((2, 3, 2, 2))
        p /= p.sum()
        _, cells = cell_calculus(dict(np.ndenumerate(p)))
        walk = walk_endpoint_orders(p)
        for step in walk:
            np.testing.assert_allclose(step.law.sum(axis=0), p.sum(axis=0), atol=1e-10, rtol=0)
            np.testing.assert_allclose(step.law.sum(axis=-1), p.sum(axis=-1), atol=1e-10, rtol=0)
        self.assertAlmostEqual(sum(step.added_bits for step in walk), cells[0, 3], places=8)

    def test_walk_finds_zeros_implied_by_joint_constraints(self):
        p = np.full((2, 2, 2), 1 / 6)
        p[0, 0, 0] = p[1, 1, 1] = 0
        levels = walk_endpoint_orders(p)
        self.assertGreater(levels[0].law[0, 0, 0], 0)
        np.testing.assert_allclose(levels[1].law, p, atol=1e-12, rtol=0)
        self.assertAlmostEqual(levels[2].added_bits, 0)

    def test_context_gate_matches_discarded_cells_and_rejects_hidden_parity(self):
        rng = np.random.default_rng(2031)
        p = rng.random((2, 3, 2, 2))
        p /= p.sum()
        starts = (0, 1, 1, 2)
        _, cells = cell_calculus(dict(np.ndenumerate(p)))
        expected = sum(bits for (i, j), bits in cells.items() if i < starts[j])
        cut = context_cut(p, starts, max_loss_bits=expected)
        self.assertAlmostEqual(cut.discarded_bits, expected, places=12)
        self.assertAlmostEqual(cut.law.sum(), 1.0, places=12)

        parity = (-1)**np.indices((2,) * 4).sum(axis=0)
        p = (1 + parity) / parity.size
        with self.assertRaisesRegex(ValueError, "discards 1 bits"):
            context_cut(p, (0, 0, 0, 1), max_loss_bits=0.5)
        result = context_cut(p, (0, 0, 0, 0), max_loss_bits=0)
        np.testing.assert_array_equal(result.law, p)
