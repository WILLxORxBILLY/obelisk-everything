"""Tests for the paired-code interface: Parseval cell readout, instruments lifted through W,
moving-frame transport C_Q, and field transfer with explicit erasure. NumPy and SciPy required."""
from __future__ import annotations

import math
import unittest

try:
    import numpy as np
    from scipy.linalg import expm

    from engine.coherent_bridge.bridge import _polar_from_b_numpy
    from engine.coherent_bridge.code_interface import (
        adj,
        cell_effects,
        cell_probabilities,
        field_transfer,
        instrument_branch,
        lift_kraus,
        moving_connection,
        moving_frame_generator,
        pairing_leakage,
        polar_derivative,
        polar_parts,
        sqrt_frechet,
        sqrt_gram_derivative,
        validate_instrument,
    )
    from engine.coherent_bridge.roughness import footprint_columns
    from engine.coherent_bridge.smooth_profiles import (
        SmoothCell,
        cone_quadrature,
        normalized_values,
        smooth_operators,
        smooth_ring,
    )

    HAS_NUMPY = True
except ImportError:
    HAS_NUMPY = False

ORDERS = (24, 20, 48)


def _cells(tangent: float = 0.16):
    return [SmoothCell(a, b, t, tangent_width=tangent)
            for a, b in ((0.42, 0.12), (0.68, 0.34)) for t in (0.0, 2.1, 4.2)]


def _random_state(m: int, rng, rank: int = 2) -> "np.ndarray":
    x = rng.normal(size=(m, rank)) + 1j * rng.normal(size=(m, rank))
    rho = x @ adj(x)
    return rho / np.trace(rho).real


@unittest.skipUnless(HAS_NUMPY, "NumPy and SciPy required")
class CellReadoutTests(unittest.TestCase):
    def setUp(self) -> None:
        self.ops = smooth_operators(_cells(), orders=ORDERS)
        self.b = footprint_columns(self.ops.G)
        self.pol = _polar_from_b_numpy(self.b)

    def test_effects_form_a_parseval_povm_and_read_whitened_amplitudes(self) -> None:
        effects = cell_effects(self.ops.G)
        np.testing.assert_allclose(sum(effects), self.pol["Pi_cell"], atol=1e-12)
        rng = np.random.default_rng(4)
        a = rng.normal(size=6) + 1j * rng.normal(size=6)
        a /= np.linalg.norm(a)
        p = cell_probabilities(np.outer(a, a.conj()), self.ops.G)
        np.testing.assert_allclose(p, np.abs(a) ** 2, atol=1e-12)
        self.assertAlmostEqual(float(p.sum()), 1.0, places=12)
        # Field side: psi_i = F^{+1/2} phi_i with F = B B^H gives the same probabilities.
        f = self.b @ self.b.T
        w, v = np.linalg.eigh(f)
        keep = w > 1e-10
        f_isqrt = (v[:, keep] / np.sqrt(w[keep])) @ v[:, keep].T
        psi = f_isqrt @ self.b
        x = self.pol["Q"] @ a
        np.testing.assert_allclose(np.abs(psi.T @ x) ** 2, np.abs(a) ** 2, atol=1e-10)

    def test_raw_native_returns_are_not_a_readout(self) -> None:
        a = np.ones(6) / np.sqrt(6)
        raw = self.pol["S"] @ a  # B^H x for x = Q a
        self.assertGreater(abs(float(np.sum(np.abs(raw) ** 2)) - 1.0), 1e-3)


@unittest.skipUnless(HAS_NUMPY, "NumPy and SciPy required")
class InstrumentTests(unittest.TestCase):
    def test_lifted_instrument_keeps_the_pairing(self) -> None:
        ops = smooth_operators(_cells(), orders=ORDERS)
        w = _polar_from_b_numpy(footprint_columns(ops.G))["W"]
        rng = np.random.default_rng(5)
        m = 6
        iso, _ = np.linalg.qr(rng.normal(size=(3 * m, m)) + 1j * rng.normal(size=(3 * m, m)))
        branches = [[iso[0:m]], [iso[m:2 * m], iso[2 * m:3 * m]]]
        validate_instrument(branches, m)
        rho = _random_state(m, rng)
        omega = w @ rho @ adj(w)
        total = 0.0
        for branch in branches:
            p, rho_y = instrument_branch(rho, branch)
            total += p
            lifted = sum(lift_kraus(k, w, w) @ omega @ adj(lift_kraus(k, w, w)) for k in branch) / p
            np.testing.assert_allclose(lifted, w @ rho_y @ adj(w), atol=1e-12)
            self.assertLess(pairing_leakage(lifted, w), 1e-12)
        self.assertAlmostEqual(total, 1.0, places=12)

    def test_same_effects_different_futures(self) -> None:
        zero, one = np.array([1.0, 0.0]), np.array([0.0, 1.0])
        plus = (zero + one) / np.sqrt(2)
        rho = np.outer(plus, plus)
        x_plus = np.outer(plus, plus)
        lueders = [[np.outer(zero, zero)], [np.outer(one, one)]]
        reset = [[np.outer(plus, zero)], [np.outer(plus, one)]]
        for inst in (lueders, reset):
            validate_instrument(inst, 2)
        next_plus = []
        for inst in (lueders, reset):
            firsts, nxt = [], 0.0
            for branch in inst:
                p, post = instrument_branch(rho, branch)
                firsts.append(p)
                nxt += p * float(np.trace(x_plus @ post).real)
            np.testing.assert_allclose(firsts, [0.5, 0.5], atol=1e-12)
            next_plus.append(nxt)
        self.assertAlmostEqual(next_plus[0], 0.5, places=12)
        self.assertAlmostEqual(next_plus[1], 1.0, places=12)

    def test_zero_likelihood_is_a_model_mismatch(self) -> None:
        with self.assertRaises(ValueError):
            instrument_branch(np.diag([1.0, 0.0]), [np.diag([0.0, 1.0])])


@unittest.skipUnless(HAS_NUMPY, "NumPy and SciPy required")
class MovingFrameTests(unittest.TestCase):
    def setUp(self) -> None:
        rng = np.random.default_rng(6)
        self.b0 = rng.normal(size=(7, 4))
        self.b1 = rng.normal(size=(7, 4))
        h = rng.normal(size=(4, 4)) + 1j * rng.normal(size=(4, 4))
        self.h = 0.5 * (h + adj(h))
        z = rng.normal(size=4) + 1j * rng.normal(size=4)
        self.z0 = z / np.linalg.norm(z)

    def test_connection_identities(self) -> None:
        b = self.b0 + 0.3 * self.b1
        der = polar_derivative(b, self.b1)
        eps = 1e-6
        fd = (polar_parts(b + eps * self.b1)["Q"] - polar_parts(b - eps * self.b1)["Q"]) / (2 * eps)
        np.testing.assert_allclose(der["Qdot"], fd, atol=1e-7)
        c = moving_connection(der["Q"], der["Qdot"])
        np.testing.assert_allclose(c, adj(c), atol=1e-12)
        np.testing.assert_allclose(c @ der["Q"], 1j * der["Qdot"], atol=1e-12)
        k = moving_frame_generator(b, self.b1, self.h)
        w = polar_parts(b)["W"]
        wdot = np.vstack([der["Qdot"], np.zeros((4, 4))]) / np.sqrt(2)
        np.testing.assert_allclose(k @ w, w @ self.h + 1j * wdot, atol=1e-12)

    def _evolve(self, with_connection: bool, steps: int = 800) -> float:
        def rhs(u, psi):
            return -1j * moving_frame_generator(self.b0 + u * self.b1, self.b1, self.h, with_connection) @ psi

        psi = polar_parts(self.b0)["W"] @ self.z0
        du = 1.0 / steps
        for n in range(steps):
            u = n * du
            k1 = rhs(u, psi)
            k2 = rhs(u + du / 2, psi + du / 2 * k1)
            k3 = rhs(u + du / 2, psi + du / 2 * k2)
            k4 = rhs(u + du, psi + du * k3)
            psi = psi + du / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        target = polar_parts(self.b0 + self.b1)["W"] @ expm(-1j * self.h) @ self.z0
        return float(np.linalg.norm(psi - target))

    def test_transport_keeps_pairing_and_its_absence_breaks_it(self) -> None:
        self.assertLess(self._evolve(True), 1e-8)
        self.assertGreater(self._evolve(False), 1e-2)


@unittest.skipUnless(HAS_NUMPY, "NumPy and SciPy required")
class FieldTransferTests(unittest.TestCase):
    def test_transfer_reports_loss_instead_of_renormalizing(self) -> None:
        pts, wts = cone_quadrature(*ORDERS)
        old = smooth_operators(_cells(), orders=ORDERS)
        rho = _random_state(6, np.random.default_rng(7))
        same = field_transfer(normalized_values(pts, old), old.G, normalized_values(pts, old), old.G, wts, rho)
        self.assertAlmostEqual(same["retained"], 1.0, places=9)
        new = smooth_operators(_cells(tangent=0.2), orders=ORDERS)
        out = field_transfer(normalized_values(pts, old), old.G, normalized_values(pts, new), new.G, wts, rho)
        self.assertGreater(out["lost"], 1e-6)
        self.assertLess(out["lost"], 0.2)
        self.assertGreaterEqual(out["contraction_defect_min"], -1e-8)
        self.assertAlmostEqual(float(np.trace(out["erasure_state"]).real), 1.0, places=12)
        cond = out["conditional_state"]
        self.assertAlmostEqual(float(np.trace(cond).real), 1.0, places=12)
        self.assertGreater(float(np.linalg.eigvalsh(cond).min()), -1e-12)


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class SqrtFrechetTests(unittest.TestCase):
    """d sqrt(G) by the Sylvester equation S dS + dS S = dG: finite on rings with repeated eigenvalues."""

    ORD = (16, 12, 32)
    H = 1e-5

    @staticmethod
    def _psd_sqrt(g):
        w, v = np.linalg.eigh(0.5 * (g + g.T))
        return (v * np.sqrt(np.clip(w, 0.0, None))) @ v.T

    def _ring_g(self, shift: float, n: int = 8):
        cells = list(smooth_ring(0.6, 0.3, n))
        cells[0] = SmoothCell(cells[0].a + shift, cells[0].b, cells[0].theta)
        return smooth_operators(cells, orders=self.ORD).G

    def test_symmetric_ring_matches_finite_differences(self) -> None:
        g0, gp, gm = self._ring_g(0.0), self._ring_g(self.H), self._ring_g(-self.H)
        w = np.sort(np.linalg.eigvalsh(g0))
        self.assertLess(float(np.min(np.diff(w))), 1e-12)  # exactly repeated pairs: an eigh derivative is unbounded
        dg = (gp - gm) / (2 * self.H)
        ds = sqrt_frechet(self._psd_sqrt(g0), dg)
        ds_fd = (self._psd_sqrt(gp) - self._psd_sqrt(gm)) / (2 * self.H)
        self.assertTrue(np.all(np.isfinite(ds)))
        self.assertLess(float(np.linalg.norm(ds - ds_fd) / np.linalg.norm(ds_fd)), 1e-7)
        self.assertLess(float(np.linalg.norm(ds - ds.T)), 1e-12)
        # The support wrapper agrees on a full-rank G
        wrap = sqrt_gram_derivative(g0, dg)
        self.assertEqual(wrap["rank"], 8)
        self.assertLess(float(np.linalg.norm(wrap["dS"] - ds)), 1e-10)
        self.assertLess(wrap["off_support"], 1e-10)

    def test_exact_on_a_random_positive_matrix(self) -> None:
        rng = np.random.default_rng(3)
        m = rng.normal(size=(6, 6))
        g = m @ m.T + 0.5 * np.eye(6)
        e = rng.normal(size=(6, 6))
        e = e + e.T
        ds = sqrt_frechet(self._psd_sqrt(g), e)
        ds_fd = (self._psd_sqrt(g + self.H * e) - self._psd_sqrt(g - self.H * e)) / (2 * self.H)
        self.assertLess(float(np.linalg.norm(ds - ds_fd) / np.linalg.norm(ds_fd)), 1e-7)

    def test_active_support_on_a_rank_deficient_split(self) -> None:
        # Duplicate every profile (exact split, w -> w/2): G = J G4 J^T has rank 4 of 8, with J^T J = I,
        # so sqrt(G) = J sqrt(G4) J^T exactly. The reference differentiates the full-rank G4 (a finite
        # difference of sqrt at the singular G itself is swamped by sqrt(roundoff) in the null block).
        jm = np.kron(np.eye(4), np.ones((2, 1))) / np.sqrt(2.0)
        g4 = {h: self._ring_g(h, n=4) for h in (0.0, self.H, -self.H)}
        g0 = jm @ g4[0.0] @ jm.T
        dg = jm @ ((g4[self.H] - g4[-self.H]) / (2 * self.H)) @ jm.T
        out = sqrt_gram_derivative(g0, dg)
        self.assertEqual(out["rank"], 4)
        self.assertLess(out["off_support"], 1e-9)  # the perturbation keeps the support
        ds_fd = jm @ ((self._psd_sqrt(g4[self.H]) - self._psd_sqrt(g4[-self.H])) / (2 * self.H)) @ jm.T
        # S is singular here, so the plain Sylvester equation S X + X S = dG is singular on the null block
        self.assertLess(float(np.linalg.eigvalsh(self._psd_sqrt(g0)).min()), 1e-6)
        self.assertLess(float(np.linalg.norm(out["dS"] - ds_fd) / np.linalg.norm(ds_fd)), 1e-7)

    def test_moving_support_rotating_rank_one(self) -> None:
        # G(t) = v v^T, v = (cos t, sin t): rank 1 throughout, sqrt(G) = G, d sqrt(G)/dt(0) = [[0,1],[1,0]].
        g0 = np.diag([1.0, 0.0])
        dg = np.array([[0.0, 1.0], [1.0, 0.0]])
        fixed = sqrt_gram_derivative(g0, dg)
        self.assertLess(float(np.linalg.norm(fixed["dS"])), 1e-14)  # the fixed-support contract misses it ...
        self.assertAlmostEqual(fixed["off_support"], math.sqrt(2.0), places=12)  # ... and reports it
        moving = sqrt_gram_derivative(g0, dg, support="moving")
        self.assertLess(float(np.linalg.norm(moving["dS"] - dg)), 1e-14)
        with self.assertRaises(ValueError):  # a rank-raising direction has no derivative
            sqrt_gram_derivative(g0, np.diag([0.0, 1.0]), support="moving")

    def test_moving_support_matches_a_rank_preserving_curve(self) -> None:
        rng = np.random.default_rng(5)
        lam = np.diag([2.0, 1.0, 1.0])  # repeated active eigenvalues, rank 3 of 5
        a_gen = rng.normal(size=(5, 5))
        a_gen = a_gen - a_gen.T

        def curve(t: float):
            from scipy.linalg import expm as _expm
            q = _expm(t * a_gen)[:, :3]
            return q @ lam @ q.T, q @ np.sqrt(lam) @ q.T  # G(t) and its exact square root

        h = 1e-5
        g0, _ = curve(0.0)
        dg = (curve(h)[0] - curve(-h)[0]) / (2 * h)
        ds_ref = (curve(h)[1] - curve(-h)[1]) / (2 * h)
        out = sqrt_gram_derivative(g0, dg, support="moving")
        self.assertEqual(out["rank"], 3)
        self.assertGreater(out["off_support"], 1e-2)  # the support really rotates
        self.assertLess(float(np.linalg.norm(out["dS"] - ds_ref) / np.linalg.norm(ds_ref)), 1e-7)


if __name__ == "__main__":
    unittest.main()
