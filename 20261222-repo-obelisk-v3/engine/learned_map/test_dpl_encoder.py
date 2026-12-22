"""Unit tests for Projective Dictionary Pair Learning (DPL) encoder."""
from __future__ import annotations

import unittest

try:
    import numpy as np

    from engine.learned_map.dpl_encoder import ProjectiveDictionaryPair
    HAVE = True
except ImportError:  # pragma: no cover
    HAVE = False


@unittest.skipUnless(HAVE, "NumPy required")
class DPLEncoderTests(unittest.TestCase):
    def test_dpl_nulls_out_of_class_subspaces_and_classifies_held_out_samples(self) -> None:
        rng = np.random.default_rng(42)
        d_feat = 36
        n_classes = 4
        # Orthonormal class subspaces (4 dims per class) + shared background noise
        q_full, _ = np.linalg.qr(rng.normal(size=(d_feat, d_feat)))
        x_train, y_train = [], []
        x_test, y_test = [], []
        for k in range(n_classes):
            basis_k = q_full[:, 4 * k : 4 * (k + 1)]
            coeffs_tr = rng.normal(size=(60, 4))
            coeffs_te = rng.normal(size=(25, 4))
            x_train.append(coeffs_tr @ basis_k.T + 0.20 * rng.normal(size=(60, d_feat)))
            y_train.append(np.full(60, k, dtype=int))
            x_test.append(coeffs_te @ basis_k.T + 0.20 * rng.normal(size=(25, d_feat)))
            y_test.append(np.full(25, k, dtype=int))

        X_tr = np.vstack(x_train)
        Y_tr = np.concatenate(y_train)
        X_te = np.vstack(x_test)
        Y_te = np.concatenate(y_test)

        dpl = ProjectiveDictionaryPair.fit(
            X_tr, Y_tr, n_classes=n_classes, atoms_per_class=4, tau=0.05, lam=0.01, n_iter=12, seed=3
        )
        for d_k in dpl.synthesis_D:
            col_norms = np.linalg.norm(d_k, axis=0)
            self.assertTrue(np.all(col_norms <= 1.0 + 1e-10))

        leak_ratio = dpl.out_of_class_leakage_ratio(X_te, Y_te)
        self.assertLess(leak_ratio, 0.12)

        scored = dpl.project_scores(X_te)
        acc = float(np.mean(scored["predicted_class"] == Y_te))
        self.assertGreater(acc, 0.96)

        single = dpl.project_scores(X_te[0])
        self.assertEqual(int(single["predicted_class"]), int(Y_te[0]))


if __name__ == "__main__":
    unittest.main()
