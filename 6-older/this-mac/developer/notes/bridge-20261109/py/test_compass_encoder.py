"""Checks for COMPASS-ENCODER.md (theorems E1 to E10). Agent-written 2026-11-09.
Run: cd notes/bridge-20261109/py && /Users/wrm/Developer/boyd-jeff/.venv/bin/python -B -m unittest test_compass_encoder -v
Every record is simulated by the law; no likelihood is maximised."""
import math
import random
import unittest

import numpy as np

import compass_encoder as ce

N = 24
DEG = math.pi / 180


def random_perm(seed):
    rng = random.Random(seed)
    p = list(range(N))
    rng.shuffle(p)
    return p                                             # p[c] = the cell channel c really is


class E3SpectralRead(unittest.TestCase):
    def test_E3_eigenvalues_lie_on_the_ellipse_and_eigenvectors_are_fourier_modes(self):
        W = ce.ring_coupling(N, 1.0, 0.5)
        for k in range(N):
            v = np.exp(1j * ce.TWO_PI * k * np.arange(N) / N)
            self.assertTrue(np.allclose(W @ v, ce.symbol(k, N, 1.0, 0.5) * v))
        ang, lam, _ = ce.spectral_angles(W)
        self.assertAlmostEqual(lam.real, 2 * math.cos(15 * DEG))
        self.assertAlmostEqual(lam.imag, math.sin(15 * DEG))          # 2 wK sin(15 deg) with wK = 0.5
        d = np.mod(ang - ang[0], ce.TWO_PI)
        self.assertTrue(np.allclose(d, ce.TWO_PI * np.arange(N) / N))

    def test_E3_E4_E5_shuffled_channels_are_placed_and_the_direction_is_read(self):
        for seed in range(60):
            p = random_perm(seed)
            for chi in (0.5, -0.5, 0.2):
                J = ce.to_channels(ce.ring_coupling(N, 1.0, chi), p)
                a, b = p.index(0), p.index(18)                        # outer at 0 deg, input at 270 deg
                enc = ce.encode(J, a, 0.0, b, 270 * DEG)
                self.assertEqual(enc["cells"], p)
                self.assertEqual(enc["direction"], 1 if chi > 0 else -1)
                self.assertLess(enc["misfit_b"], 1e-8)
                self.assertGreater(enc["misfit_b_other"], 1.0)        # the reflected placement misses anchor b
                self.assertAlmostEqual(ce.circulation(J, enc["cells"]), 2 * N * chi)   # the second read of direction


class E4Anchors(unittest.TestCase):
    def test_E4_one_anchor_leaves_the_reflection(self):
        p = random_perm(1)
        J = ce.to_channels(ce.ring_coupling(N, 1.0, 0.5), p)
        ang, lam, _ = ce.spectral_angles(J)
        a = p.index(0)
        plain = np.mod(ang - ang[a], ce.TWO_PI)
        refl = np.mod(-(ang - ang[a]), ce.TWO_PI)
        self.assertEqual(ce.to_cells(plain), p)
        self.assertEqual(ce.to_cells(refl), [(-c) % N for c in p])    # both keep the anchor at 0 deg

    def test_E4_antipodal_anchors_do_not_break_the_reflection(self):
        p = random_perm(2)
        J = ce.to_channels(ce.ring_coupling(N, 1.0, 0.5), p)
        ang, _, _ = ce.spectral_angles(J)
        a, b = p.index(0), p.index(12)                                # outer at 0 deg, inner at 180 deg
        _, _, fit, alt = ce.anchor(ang, a, 0.0, b, math.pi)
        self.assertLess(fit, 1e-8)
        self.assertLess(alt, 1e-8)                                    # the reflected placement fits both anchors too
        for cell_b in range(1, N):
            if cell_b == 12:
                continue
            _, _, fit, alt = ce.anchor(ang, a, 0.0, p.index(cell_b), ce.TWO_PI * cell_b / N)
            self.assertLess(fit, 1e-8)
            self.assertGreater(alt, 0.5)                              # every other second anchor breaks it

    def test_E4_no_chiral_part_places_cells_but_reads_no_direction(self):
        for seed in range(10):
            p = random_perm(seed)
            J = ce.to_channels(ce.ring_coupling(N, 1.0, 0.0), p)
            enc = ce.encode(J, p.index(0), 0.0, p.index(18), 270 * DEG)
            self.assertEqual(enc["cells"], p)
            self.assertEqual(enc["direction"], 0)


class E6Stability(unittest.TestCase):
    def test_E6_guaranteed_tolerance_holds(self):
        tol = ce.guaranteed_tolerance(N, 1.0, 0.5)
        self.assertAlmostEqual(ce.spectral_gap(N, 1.0, 0.5), abs(ce.symbol(1) - ce.symbol(0)))
        rng = np.random.default_rng(0)
        for trial in range(200):
            p = random_perm(trial)
            J = ce.to_channels(ce.ring_coupling(N, 1.0, 0.5), p)
            E = rng.standard_normal((N, N))
            E *= 0.999 * tol / np.linalg.norm(E, 2)
            enc = ce.encode(J + E, p.index(0), 0.0, p.index(18), 270 * DEG)
            self.assertEqual(enc["cells"], p)
            self.assertEqual(enc["direction"], 1)

    def test_E6_sine_bound_on_the_eigenvector(self):
        W = ce.ring_coupling(N, 1.0, 0.5)
        delta = ce.spectral_gap(N, 1.0, 0.5)
        u = np.exp(1j * ce.TWO_PI * np.arange(N) / N) / math.sqrt(N)
        rng = np.random.default_rng(1)
        for trial in range(200):
            eps = delta * rng.uniform(0.01, 0.45)
            E = rng.standard_normal((N, N))
            E *= eps / np.linalg.norm(E, 2)
            vals, vecs = np.linalg.eig(W + E)
            k = int(np.argmin(np.abs(vals - ce.symbol(1))))
            self.assertLessEqual(abs(vals[k] - ce.symbol(1)), eps + 1e-12)          # Bauer-Fike, W normal
            v = vecs[:, k] / np.linalg.norm(vecs[:, k])
            sin = math.sqrt(max(0.0, 1 - abs(np.vdot(u, v)) ** 2))
            self.assertLessEqual(sin, eps / (delta - eps) + 1e-12)


class E7OrderRuler(unittest.TestCase):
    def test_E7_delays_give_the_ring_up_to_reflection_and_agree_with_the_spectrum(self):
        for seed in range(20):
            p = random_perm(seed)
            lagged = {lag: ce.to_channels(A, p) for lag, A in ce.lagged_order_couplings(N, 0.05).items()}
            D = ce.distances_from_lags(lagged)
            for c in range(N):
                for d in range(N):
                    x = abs(p[c] - p[d]) % N
                    self.assertEqual(D[c, d], min(x, N - x))
            order = ce.ring_order_from_distances(D)
            steps = {(p[order[k + 1]] - p[order[k]]) % N for k in range(N - 1)}
            self.assertIn(steps, ({1}, {N - 1}))                      # one direction or the other, never mixed
            self.assertTrue(np.allclose(D, D.T))                      # symmetric: it cannot see the direction

    def test_E7_lagged_form_is_the_simulators_retarded_read(self):
        from field_law import ring_dist
        from integrated_law import IntegratedField
        f = IntegratedField(n=N, chi=0.5, trigger=(3, 0, 2.0), beta=6.0, seed=4)
        for _ in range(80):
            f.step()
        M, K = np.array(f.history["M"]), np.array(f.history["K"])
        A = M + K
        lagged = ce.lagged_order_couplings(N, 1.0)
        for s in (40, 55, 70):
            direct = [sum(A[s - ring_dist(i, j, N), j] for j in range(N)) for i in range(N)]
            via = A[s] * 1.0                                           # distance 0: the cell's own firing
            for lag, L in lagged.items():
                via = via + L @ A[s + 1 - lag]
            self.assertTrue(np.allclose(direct, via))


class E1E9ThroughTheLikelihood(unittest.TestCase):
    def test_E1_rank_of_a_coding(self):
        quad = [0.0] * 6 + [90 * DEG] * 6 + [180 * DEG] * 6 + [270 * DEG] * 6
        self.assertEqual(ce.coding_rank(quad), 4)
        self.assertEqual(ce.coding_rank(ce.TWO_PI * np.arange(N) / N), 24)

    def test_E5_E9_exact_likelihood_through_the_encoder(self):
        """A shuffled channel record of the law, placed by the encoder, is scored with the theory track's exact
        likelihood (N2). The right placement scores as the law itself; the reflected placement scores the same only
        with the chiral weight negated (N5), so the anchors are what give the direction its sign."""
        import kinetic_ising as ki
        from integrated_law import IntegratedField
        beta, chi = 6.0, 0.5
        f = IntegratedField(n=N, chi=chi, trigger=(10, 0, 2.0), beta=beta, seed=8)
        for _ in range(300):
            f.step()
        p = random_perm(5)
        p[p.index(0)], p[0] = p[0], 0                                  # keep the trigger's channel as channel 0
        chan = {X: [[row[p[c]] for c in range(N)] for row in f.history[X]] for X in ("M", "K")}
        J = ce.to_channels(ce.ring_coupling(N, 1.0, chi), p)
        enc = ce.encode(J, 0, 0.0, p.index(18), 270 * DEG)
        self.assertEqual(enc["cells"], p)

        def placed(cells):
            inv = [cells.index(i) for i in range(N)]
            return {X: [[row[inv[i]] for i in range(N)] for row in chan[X]] for X in ("M", "K")}

        th = ki.natural_params(beta, chi, 0.0)
        th_flip = list(th)
        th_flip[1] = -th[1]
        truth = ki.loglik(th, ki.decisions(f.history, trigger=(10, 0, 2.0)))
        right = ki.loglik(th, ki.decisions(placed(enc["cells"]), trigger=(10, 0, 2.0)))
        mirror_cells = [(-c) % N for c in enc["cells"]]
        mirror = ki.decisions(placed(mirror_cells), trigger=(10, 0, 2.0))
        self.assertAlmostEqual(right, truth, places=8)
        self.assertAlmostEqual(ki.loglik(th_flip, mirror), truth, places=8)
        self.assertLess(ki.loglik(th, mirror), truth - 50)
        # a wrong placement (two channels swapped) scores worse at the truth
        wrong = list(enc["cells"])
        i, j = wrong.index(5), wrong.index(11)
        wrong[i], wrong[j] = wrong[j], wrong[i]
        self.assertLess(ki.loglik(th, ki.decisions(placed(wrong), trigger=(10, 0, 2.0))), truth - 20)


class E8MomentRoute(unittest.TestCase):
    def test_E8_deterministic_front_predictor_is_the_shift(self):
        X = np.zeros((240, N))
        for s in range(240):
            X[s, (-s) % N] = 1                                         # one front, loop order
        p = random_perm(3)
        K = ce.lag_predictor(X[:, p])
        enc = ce.encode(K, p.index(0), 0.0, p.index(18), 270 * DEG, skip_top=False)
        self.assertEqual(enc["cells"], p)
        self.assertEqual(enc["direction"], 1)
        self.assertAlmostEqual(abs(enc["eigenvalue"]), 1.0, places=6)
        self.assertAlmostEqual(math.atan2(enc["eigenvalue"].imag, enc["eigenvalue"].real), 15 * DEG, places=6)

    def test_E8_records_of_the_law_place_channels_without_any_fit(self):
        hits = total = dirs = 0
        for seed in range(6):
            for chi in (0.5, -0.5):
                X = ce.simulate_cells(10.0, chi, 3000, 0.01, seed)
                p = random_perm(100 + seed)
                enc = ce.encode(ce.lag_predictor(X[:, p]), p.index(0), 0.0, p.index(18), 270 * DEG, skip_top=False)
                hits += sum(1 for c in range(N) if enc["cells"][c] == p[c])
                total += N
                dirs += enc["direction"] == (1 if chi > 0 else -1)
        print("\nE8 moment route: channels placed %d of %d; direction right in %d of 12 records" % (hits, total, dirs))
        self.assertEqual(dirs, 12)
        self.assertGreaterEqual(hits / total, 0.95)

    def test_E10_calendar_buckets_keep_the_compass(self):
        """Summing moments into windows does not move the eigenvectors: the bucketed record still commutes with the
        shift. Only the eigenvalue's phase (cells per window) changes, and the direction survives while windows hold
        well under half a turn."""
        rng = random.Random(9)
        ok = dirs = 0
        for seed in range(6):
            X = ce.simulate_cells(10.0, 0.5, 9000, 0.01, seed)
            sizes, left = [], len(X)
            while left > 0:
                k = min(left, rng.choice([1, 2, 3, 4]))
                sizes.append(k)
                left -= k
            Y = ce.bucket(X, sizes)
            p = random_perm(200 + seed)
            enc = ce.encode(ce.lag_predictor(Y[:, p]), p.index(0), 0.0, p.index(18), 270 * DEG, skip_top=False)
            ok += sum(1 for c in range(N) if enc["cells"][c] == p[c]) / N
            dirs += enc["direction"] == 1
        print("\nE10 bucketed record: share of channels placed %.3f; direction right in %d of 6" % (ok / 6, dirs))
        self.assertEqual(dirs, 6)
        self.assertGreaterEqual(ok / 6, 0.9)


if __name__ == "__main__":
    unittest.main()
