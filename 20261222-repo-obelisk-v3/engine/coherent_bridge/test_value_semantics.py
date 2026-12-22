"""Unit tests for boundary coercion, bitmap token sets, COW snapshots, and pure transitions."""
from __future__ import annotations

import unittest

try:
    import numpy as np

    from engine.coherent_bridge.apex_engine import ApexReference
    from engine.coherent_bridge.obelisk_system import ObeliskSystem
    from engine.coherent_bridge.quantum_ontology import LowRankCoherentMixture, OntologyIndices
    from engine.coherent_bridge.smooth_profiles import smooth_ring
    from engine.coherent_bridge.value_semantics import (
        OntologyAtom,
        OntologySnapshot,
        TokenBitset,
        coerce_field,
        step_snapshot,
    )
    HAVE = True
except ImportError:  # pragma: no cover
    HAVE = False


@unittest.skipUnless(HAVE, "NumPy and SciPy required")
class ValueSemanticsTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        cells = list(smooth_ring(0.85, 0.60, 3) + smooth_ring(0.60, 0.28, 3, offset=0.3))
        ref = ApexReference(
            apex_alpha=-2.0,
            provenance="Value semantics test fixture",
            resolution=(3, 5),
            cutoff=(0.45, 0.9),
            window=20,
        )
        cls.system = ObeliskSystem("Value semantics test A", cells, roughness_scale="none", reference=ref)
        cls.indices = OntologyIndices(("ECE:A", "Psych:B", "Bio:C"), parents={"ECE:A": "ECE", "Psych:B": "Psych", "Bio:C": "Bio"})
        f_dual = np.linalg.pinv(cls.system.S)
        prep = [cls.system.J @ f_dual[:, i] for i in range(cls.system.n_cells)]
        d = cls.system.dim
        zero_p = np.zeros((2 * d, 2 * d))
        cls.prop_means = []
        for k in range(3):
            v = 1.4 * prep[k] + 0.9 * prep[3 + k]
            cls.system.set_gaussian_state(v, zero_p)
            cls.system.evolve(0.10, H=cls.system.L, gamma=0.15)
            cls.prop_means.append(cls.system.mean.copy())

    def test_boundary_coercion_maps_missing_and_rejects_mutable(self) -> None:
        raw = {"score": "3.25", "empty": "   ", "bad_num": "not-a-float", "nan_val": float("nan")}
        c_ok = coerce_field(raw, "score", float)
        self.assertEqual(c_ok.validity, "Valid")
        self.assertAlmostEqual(c_ok.value, 3.25)

        c_opt = coerce_field(raw, "empty", float)
        self.assertEqual(c_opt.validity, "Underspecified")
        self.assertIsNone(c_opt.value)

        c_def = coerce_field(raw, "bad_num", float, default=1.0)
        self.assertEqual(c_def.validity, "Valid")
        self.assertTrue(c_def.used_default)
        self.assertEqual(c_def.value, 1.0)

        c_nan = coerce_field(raw, "nan_val", float)
        self.assertEqual(c_nan.validity, "Underspecified")

        c_abs = coerce_field(raw, "score", float, axiom_present=False)
        self.assertEqual(c_abs.validity, "Absent")

        with self.assertRaises(TypeError):
            coerce_field({"tags": "a,b"}, "tags", lambda s: str(s).split(","))

    def test_token_bitset_algebra(self) -> None:
        b1 = TokenBitset.from_keys(self.indices, ("ECE:A", "Bio:C"))
        b2 = TokenBitset.from_keys(self.indices, ("Psych:B", "Bio:C"))
        self.assertEqual(len(b1), 2)
        self.assertIn("ECE:A", b1)
        self.assertNotIn("Psych:B", b1)
        self.assertEqual(tuple((b1 & b2).keys()), ("Bio:C",))
        self.assertEqual(len(b1 | b2), 3)
        self.assertEqual(tuple((b1 - b2).keys()), ("ECE:A",))

    def test_snapshot_interning_cow_sharing_and_pure_transitions(self) -> None:
        mix1 = LowRankCoherentMixture.from_propagated_means(
            self.indices, self.prop_means, np.array([0.2, 0.3, 0.5])
        )
        mix2 = LowRankCoherentMixture.from_propagated_means(
            self.indices, self.prop_means, np.array([0.2, 0.3, 0.5])
        )
        s1 = OntologySnapshot.from_mixture(mix1)
        s2 = OntologySnapshot.from_mixture(mix2)
        self.assertIs(s1, s2)
        with self.assertRaises(ValueError):
            s1.weights[0] = 0.9

        # COW weight update shares frozen frame and mu buffers with zero copy
        s_reweighted = s1.with_weights(np.array([0.6, 0.2, 0.2]))
        self.assertIsNot(s_reweighted, s1)
        self.assertIs(s_reweighted.frame, s1.frame)
        self.assertIs(s_reweighted.mu, s1.mu)
        self.assertIs(s1.with_weights(np.array([0.2, 0.3, 0.5])), s1)

        # Idle step (`zeta = 1.0`) returns exact same instance; active step matches mutable mixture
        port = (self.prop_means[0] - self.prop_means[2]) / np.linalg.norm(self.prop_means[0] - self.prop_means[2])
        s_idle, _ = step_snapshot(s1, port, 0.0, 1.0, 0.0)
        self.assertIs(s_idle, s1)

        s_next, rec = step_snapshot(s1, port, 0.2, 0.55, 0.45)
        mut = s1.to_mutable_mixture()
        mut_obs = mut.condition_and_retain(port, 0.45, 0.2, 0.55)
        self.assertAlmostEqual(rec.log_density, mut_obs["log_density"], places=12)
        self.assertLess(np.max(np.abs(s_next.weights - mut.weights)), 1e-12)
        # Vacuum p_cl buffers are shared across all K components after passive tap!
        self.assertIs(s_next.p_cl[0], s_next.p_cl[1])
        # Original snapshot s1 is completely untouched (time-travel safe)
        self.assertTrue(np.allclose(s1.weights, [0.2, 0.3, 0.5]))

        # immer::atom compare-and-swap cell preserves immutable history digests
        atom = OntologyAtom(s1)
        self.assertIs(atom.load(), s1)
        updated = atom.update(lambda snap: step_snapshot(snap, port, 0.2, 0.55, 0.45)[0])
        self.assertEqual(updated, s_next)
        self.assertEqual(len(atom.history_digests), 2)


if __name__ == "__main__":
    unittest.main()
