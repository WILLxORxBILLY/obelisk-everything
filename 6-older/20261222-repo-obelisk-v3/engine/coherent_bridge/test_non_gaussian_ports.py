"""Verification for theory/dynamics/non-gaussian-coherent-mixtures-and-active-ports.md.

Checks, numerically and against independent quadrature / Monte Carlo:
  * photon counting at a passive port: n = 0 is an exact Gaussian contraction, n >= 1 is an exact
    polynomial-tilted Gaussian (ring for an unknown phase), Laguerre / Robbins / energy identities,
    and exact R-026 silence across every component of a K-component mixture;
  * order-3 parity: (m, P_cl) and every phase-insensitive readout are blind, phase-referenced
    3-port homodyne recovers it; the angular "harmonic ladder";
  * active port / phase / tap selection: EIG-optimal port, open-loop optimality of Gaussian design,
    the zeta information-scheduling identity, and the staircase-under-energy-accounting bound;
  * mixture reduction: moment-matched merges keep (m, P_cl), silence and V_phys >= I/2, with the
    Runnalls KL bound and the W2 coupling bound; ring reductions; signed truncation breaks V_phys.

Run: PYTHONPATH=. .venv/bin/python -m unittest engine/coherent_bridge/test_non_gaussian_ports.py
"""
from __future__ import annotations

import math
import unittest
from fractions import Fraction
from math import comb, factorial

try:
    import numpy as np
    from numpy.polynomial.hermite_e import hermegauss
    from scipy.special import digamma, eval_genlaguerre, eval_laguerre, gammaln
    from scipy.stats import norm

    HAS_NUMPY = True
except ImportError:  # pragma: no cover
    HAS_NUMPY = False

if HAS_NUMPY:
    from engine.coherent_bridge.obelisk_system import (
        ObeliskSystem,
        anomalous_covariance,
        complex_covariance,
        from_quadratures,
        real_rep,
    )
    from engine.coherent_bridge.smooth_profiles import SmoothCell


# ----------------------------------------------------------------------
# Exact counting-port update on a Gaussian component (theory note §1)
# ----------------------------------------------------------------------
# xi = sqrt(2)(Re alpha, Im alpha). For a unit port b and retained power zeta, the rows
# H = sqrt(1 - zeta) [u; v], u = (Re b, Im b), v = (-Im b, Re b) give H xi = sqrt(2)(Re beta, Im beta),
# beta = sqrt(1 - zeta) b^H alpha, and the count intensity is q = |beta|^2 = |H xi|^2 / 2.


def port_rows(b, zeta):
    b = np.asarray(b, dtype=complex)
    u = np.concatenate([b.real, b.imag])
    v = np.concatenate([-b.imag, b.real])
    return math.sqrt(1.0 - zeta) * np.vstack([u, v])


def tap_real(b, zeta):
    b = np.asarray(b, dtype=complex)
    T = np.eye(b.size, dtype=complex) + (math.sqrt(zeta) - 1.0) * np.outer(b, b.conj())
    return real_rep(T)


def no_click(mu, P, H):
    """Exact n = 0 update: likelihood exp(-|H xi|^2 / 2) is a Gaussian factor (heterodyne at 0)."""
    S = np.eye(2) + H @ P @ H.T
    K = P @ H.T @ np.linalg.inv(S)
    r = H @ mu
    mu0 = mu - K @ r
    P0 = P - K @ S @ K.T
    P0 = 0.5 * (P0 + P0.T)
    log_z = -0.5 * math.log(np.linalg.det(S)) - 0.5 * float(r @ np.linalg.solve(S, r))
    return mu0, P0, log_z


def _psd_sqrt(S):
    lam, V = np.linalg.eigh(0.5 * (S + S.T))
    return V @ np.diag(np.sqrt(np.clip(lam, 0.0, None)))


def gh_moments(c, Sig, n, extra=3):
    """Exact E[q^n], E[w q^n], E[w w^T q^n] for w ~ N(c, Sig) in R^2, q = |w|^2 / 2 (Gauss-Hermite)."""
    x, wt = hermegauss(n + extra)
    wt = wt / math.sqrt(2.0 * math.pi)
    Z1, Z2 = np.meshgrid(x, x, indexing="ij")
    W = np.outer(wt, wt).ravel()
    Z = np.vstack([Z1.ravel(), Z2.ravel()])
    pts = c[:, None] + _psd_sqrt(Sig) @ Z
    q = 0.5 * np.sum(pts ** 2, axis=0)
    f = W * q ** n
    return float(f.sum()), pts @ f, (pts * f) @ pts.T


def count_update(mu, P, H, n):
    """Exact posterior mean / covariance of xi and log evidence log p(n) for one Gaussian component."""
    mu0, P0, log_z0 = no_click(mu, P, H)
    if n == 0:
        return mu0, P0, log_z0
    c = H @ mu0
    Sig = H @ P0 @ H.T
    e0, ew, eww = gh_moments(c, Sig, n)
    if e0 <= 0.0:
        # p(n) = 0 under this component (e.g. tap off, zeta = 1, or an exactly silent component):
        # conditioning on a null event is undefined, so no posterior is returned.
        return None, None, -math.inf
    ewn = ew / e0
    cww = eww / e0 - np.outer(ewn, ewn)
    G = P0 @ H.T @ np.linalg.pinv(Sig, rcond=1e-13)
    mu_n = mu0 + G @ (ewn - c)
    P_n = P0 - G @ Sig @ G.T + G @ cww @ G.T
    return mu_n, 0.5 * (P_n + P_n.T), log_z0 + math.log(e0) - float(gammaln(n + 1))


def q_series_counts(c, Sig, nmax):
    """E0[q^n] / n! for n <= nmax from the closed-form cumulant series of q (no quadrature)."""
    lam, V = np.linalg.eigh(Sig)
    cr = V.T @ c
    a = np.zeros(nmax + 1)
    for k in range(1, nmax + 1):  # log M(t) = sum_k a_k t^k
        a[k] = sum(l ** k / (2.0 * k) + 0.5 * ci ** 2 * l ** (k - 1) for l, ci in zip(lam, cr))
    m = np.zeros(nmax + 1)
    m[0] = 1.0
    for j in range(1, nmax + 1):
        m[j] = sum(k * a[k] * m[j - k] for k in range(1, j + 1)) / j
    return m  # m_n = E0[q^n] / n!


def mixture_count_update(comps, b, zeta, n):
    """K-component update: per-component exact update, weights ~ w_k p_k(n), then the tap T_e."""
    H = port_rows(b, zeta)
    Tr = tap_real(b, zeta)
    out, logs = [], []
    for w, mu, P in comps:
        mu_n, P_n, lz = count_update(mu, P, H, n)
        out.append((mu_n, P_n))
        logs.append(math.log(w) + lz if w > 0 else -np.inf)
    logs = np.array(logs)
    if not np.any(np.isfinite(logs)):
        return None, 0.0  # zero-probability outcome for the whole mixture: no posterior
    keep = np.isfinite(logs)
    out = [o for o, k in zip(out, keep) if k]
    logs = logs[keep]
    top = float(np.max(logs))
    p_n = math.exp(top) * float(np.sum(np.exp(logs - top)))
    wn = np.exp(logs - top)
    wn = wn / wn.sum()
    return [(float(wk), Tr @ mu_n, Tr @ P_n @ Tr.T) for wk, (mu_n, P_n) in zip(wn, out)], p_n


def mixture_moments(comps):
    """(m, R, Z, P_cl) of a Gaussian mixture in quadrature form (the Gaussian filter's whole view)."""
    mbar = sum(w * mu for w, mu, _ in comps)
    Pbar = sum(w * (P + np.outer(mu - mbar, mu - mbar)) for w, mu, P in comps)
    m = from_quadratures(mbar)
    return m, np.outer(m, m.conj()) + complex_covariance(Pbar), anomalous_covariance(Pbar), Pbar


def gauss_logpdf(x, mu, P):
    d = x - mu[:, None]
    sol = np.linalg.solve(P, d)
    return -0.5 * np.sum(d * sol, axis=0) - 0.5 * math.log(np.linalg.det(2.0 * math.pi * P))


def random_unit(rng, n):
    z = rng.normal(size=n) + 1j * rng.normal(size=n)
    return z / np.linalg.norm(z)


def random_psd(rng, d, scale=1.0):
    X = rng.normal(size=(d, d))
    return scale * (X @ X.T) / d


# ----------------------------------------------------------------------
# Exact rational arithmetic (no floating point) for the series identities of Prop 1.4
# ----------------------------------------------------------------------


def _gauss_raw_moment(c, var, k):
    """E[(c + sqrt(var) z)^k], z ~ N(0,1), exactly: only even powers of sqrt(var) survive."""
    tot = Fraction(0)
    for j in range(0, k + 1, 2):
        dfact = 1
        for t in range(j - 1, 0, -2):
            dfact *= t
        tot += comb(k, j) * c ** (k - j) * var ** (j // 2) * dfact
    return tot


def exact_q_moment(c, sig, n, extra=(0, 0)):
    """E[w1^e1 w2^e2 q^n], q = (w1^2 + w2^2)/2, w ~ N(c, diag(sig)), all Fractions."""
    e1, e2 = extra
    tot = Fraction(0)
    for a in range(n + 1):
        tot += comb(n, a) * _gauss_raw_moment(c[0], sig[0], 2 * a + e1) * _gauss_raw_moment(c[1], sig[1], 2 * (n - a) + e2)
    return tot / 2 ** n


def exact_series(c, sig, nmax):
    """m_n from the cumulant recurrence of Prop 1.4, a_k = sum_i sig_i^k/(2k) + c_i^2 sig_i^(k-1)/2."""
    a = [Fraction(0)] + [sum(Fraction(si) ** k / (2 * k) + Fraction(ci) ** 2 * Fraction(si) ** (k - 1) / 2 for ci, si in zip(c, sig)) for k in range(1, nmax + 1)]
    m = [Fraction(1)]
    for j in range(1, nmax + 1):
        m.append(sum(k * a[k] * m[j - k] for k in range(1, j + 1)) / j)
    return m


def exact_laguerre(n, alpha, x):
    return sum(Fraction((-1) ** k * comb(n + alpha, n - k)) * x ** k / factorial(k) for k in range(n + 1))


CELLS4 = [
    (0.90, 0.20, 0.0),
    (0.88, 0.25, math.pi / 2.0),
    (0.68, 0.30, math.pi),
    (0.45, 0.15, 3.0 * math.pi / 2.0),
]
ORDERS = (16, 12, 32)


def engine_system(k):
    cells = [SmoothCell(a=a, b=bb, theta=t) for a, bb, t in CELLS4[:k]]
    return ObeliskSystem(axiom="Non-Gaussian ports axiom A", cells=cells, orders=ORDERS)


# ----------------------------------------------------------------------
# 1. Photon counting at a passive port
# ----------------------------------------------------------------------


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class CountingPortTests(unittest.TestCase):
    def _prior(self, seed=11):
        rng = np.random.default_rng(seed)
        mu = rng.normal(size=4) * 0.8
        P = random_psd(rng, 4, 1.5) + 0.2 * np.eye(4)  # non-circular (Z != 0)
        return rng, mu, P, random_unit(rng, 2)

    def test_no_click_is_exact_gaussian_contraction(self) -> None:
        rng, mu, P, b = self._prior()
        zeta = 0.3
        H = port_rows(b, zeta)
        mu0, P0, log_z = no_click(mu, P, H)
        # Independent Monte Carlo in the full 4D quadrature space, weights exp(-q)
        L = np.linalg.cholesky(P)
        xs = mu[:, None] + L @ rng.normal(size=(4, 400_000))
        wts = np.exp(-0.5 * np.sum((H @ xs) ** 2, axis=0))
        z_mc = wts.mean()
        m_mc = (xs * wts).sum(axis=1) / wts.sum()
        d = xs - m_mc[:, None]
        C_mc = (d * wts) @ d.T / wts.sum()
        self.assertAlmostEqual(z_mc, math.exp(log_z), delta=3e-3)
        self.assertLess(float(np.max(np.abs(m_mc - mu0))), 1.5e-2)
        self.assertLess(float(np.max(np.abs(C_mc - P0))), 2.5e-2)
        # Contraction in the Loewner order, still PSD: V_phys = I/2 + P0 >= I/2
        self.assertGreaterEqual(float(np.linalg.eigvalsh(P - P0).min()), -1e-12)
        self.assertGreaterEqual(float(np.linalg.eigvalsh(P0).min()), -1e-12)
        # log p(xi | n=0) - log p(xi) + q(xi) is a constant: the update is exactly Gaussian
        probe = mu[:, None] + rng.normal(size=(4, 7))
        resid = gauss_logpdf(probe, mu0, P0) - gauss_logpdf(probe, mu, P) + 0.5 * np.sum((H @ probe) ** 2, axis=0)
        self.assertLess(float(np.ptp(resid)), 1e-10)
        self.assertAlmostEqual(float(resid[0]), -log_z, places=10)

    def test_click_posterior_closed_forms(self) -> None:
        # (a) Circular in the port plane: displaced-thermal Laguerre law, checked on a fine grid
        bp, sp = 0.7 + 0.4j, 0.9
        g = np.linspace(-12.0, 12.0, 1201)
        dx = g[1] - g[0]
        X, Y = np.meshgrid(g, g)
        B = X + 1j * Y
        q = np.abs(B) ** 2
        prior = np.exp(-np.abs(B - bp) ** 2 / sp) / (math.pi * sp)
        s, c = sp / (1 + sp), bp / (1 + sp)
        x = abs(c) ** 2 / s
        p0 = math.exp(-abs(bp) ** 2 / (1 + sp)) / (1 + sp)
        for n in range(6):
            post = prior * np.exp(-q) * q ** n / math.factorial(n)
            pn = post.sum() * dx * dx
            post /= pn
            self.assertAlmostEqual(pn, p0 * s ** n * eval_laguerre(n, -x), places=11)
            eb = (post * B).sum() * dx * dx
            self.assertLess(abs(eb - c * eval_genlaguerre(n, 1, -x) / eval_laguerre(n, -x)), 1e-11)
            eq = (post * q).sum() * dx * dx
            self.assertAlmostEqual(eq, (n + 1) * s * eval_laguerre(n + 1, -x) / eval_laguerre(n, -x), places=10)

        # (b) Non-circular port plane: Gauss-Hermite moments == grid == cumulant series
        cw = np.array([0.9, -0.4])
        Sw = np.array([[0.8, 0.3], [0.3, 0.25]])
        Wg = np.vstack([X.ravel(), Y.ravel()])
        dens = np.exp(gauss_logpdf(Wg, cw, Sw))
        qg = 0.5 * np.sum(Wg ** 2, axis=0)
        series = q_series_counts(cw, Sw, 6)
        for n in range(1, 6):
            e0, ew, eww = gh_moments(cw, Sw, n)
            f = dens * qg ** n * dx * dx
            self.assertAlmostEqual(e0, f.sum(), places=9)
            self.assertLess(float(np.max(np.abs(ew - Wg @ f))), 1e-9)
            self.assertLess(float(np.max(np.abs(eww - (Wg * f) @ Wg.T))), 1e-9)
            self.assertAlmostEqual(e0 / math.factorial(n), series[n], places=11)

        # (c) The full 4D lift of the count posterior matches importance-weighted Monte Carlo
        rng, mu, P, b = self._prior(23)
        H = port_rows(b, 0.2)
        xs = mu[:, None] + np.linalg.cholesky(P) @ rng.normal(size=(4, 400_000))
        qs = 0.5 * np.sum((H @ xs) ** 2, axis=0)
        for n in (1, 3):
            mu_n, P_n, lz = count_update(mu, P, H, n)
            wts = np.exp(-qs + n * np.log(qs) - gammaln(n + 1))
            self.assertAlmostEqual(wts.mean(), math.exp(lz), delta=4e-3)
            m_mc = (xs * wts).sum(axis=1) / wts.sum()
            d = xs - m_mc[:, None]
            self.assertLess(float(np.max(np.abs(m_mc - mu_n))), 3e-2)
            self.assertLess(float(np.max(np.abs((d * wts) @ d.T / wts.sum() - P_n))), 5e-2)
            self.assertGreaterEqual(float(np.linalg.eigvalsh(P_n).min()), -1e-12)  # V_phys >= I/2

    def test_click_posterior_is_not_gaussian_ring(self) -> None:
        # Unknown phase (c = 0, circular): posterior |beta|^{2n} e^{-|beta|^2 / s} is a ring
        s = 0.7
        g = np.linspace(-9.0, 9.0, 1801)
        dx = g[1] - g[0]
        X, Y = np.meshgrid(g, g)
        q = X ** 2 + Y ** 2
        for n in range(0, 5):
            post = q ** n * np.exp(-q / s)
            post /= post.sum() * dx * dx
            m2 = (post * q).sum() * dx * dx
            m4 = (post * q ** 2).sum() * dx * dx
            self.assertAlmostEqual(m2, (n + 1) * s, places=9)
            # E|b|^4 / (E|b|^2)^2 = (n+2)/(n+1); a zero-mean circular Gaussian has exactly 2
            self.assertAlmostEqual(m4 / m2 ** 2, (n + 2) / (n + 1), places=8)
            mm = np.exp(-q / m2) / (math.pi * m2)  # moment-matched Gaussian: same m (=0), same R
            mask = post > 1e-300
            kl = float(np.sum(post[mask] * np.log(post[mask] / mm[mask])) * dx * dx)
            kl_cf = n * digamma(n + 1) - n - gammaln(n + 1) + math.log(n + 1)
            self.assertAlmostEqual(kl, kl_cf, places=6)
            if n >= 1:
                self.assertEqual(float(post[900, 900]), 0.0)  # exactly zero at beta = 0
                self.assertGreater(float(mm[900, 900]), 0.05)  # the Gaussian puts its peak there
        self.assertAlmostEqual(1 * digamma(2) - 1 + math.log(2), 0.115932, places=6)

    def test_robbins_identity_and_energy_bookkeeping_for_K_mixture(self) -> None:
        rng = np.random.default_rng(7)
        comps = [(w, rng.normal(size=4) * 0.9, random_psd(rng, 4, 0.8) + 0.05 * np.eye(4)) for w in (0.5, 0.3, 0.2)]
        b, zeta = random_unit(rng, 2), 0.35
        m, R, _, _ = mixture_moments(comps)
        eta = float(np.trace(R).real)
        I_e = (1 - zeta) * float(np.real(np.vdot(b, R @ b)))
        nmax = 60
        p = np.zeros(nmax + 2)
        eta_after = np.zeros(nmax + 2)
        for n in range(nmax + 2):
            post, p[n] = mixture_count_update(comps, b, zeta, n)
            eta_after[n] = float(np.trace(mixture_moments(post)[1]).real)
            for _, _, Pk in post:
                self.assertGreaterEqual(float(np.linalg.eigvalsh(Pk).min()), -1e-10)
        self.assertAlmostEqual(float(p.sum()), 1.0, places=12)
        self.assertAlmostEqual(float(np.sum(p * np.arange(nmax + 2))), I_e, places=10)
        # Mean retained energy = eta - mean count, exactly
        self.assertAlmostEqual(float(np.sum(p * eta_after)), eta - I_e, places=10)
        # Robbins: E[|beta|^2 | n] = (n+1) p(n+1) / p(n), for any prior (here a 3-component mixture)
        H = port_rows(b, zeta)
        for n in range(5):
            num = den = 0.0
            for w, mu, P in comps:
                mu0, P0, lz0 = no_click(mu, P, H)
                e_n = gh_moments(H @ mu0, H @ P0 @ H.T, n)[0]
                e_n1 = gh_moments(H @ mu0, H @ P0 @ H.T, n + 1)[0]
                num += w * math.exp(lz0) * e_n1
                den += w * math.exp(lz0) * e_n
            self.assertAlmostEqual(num / den, (n + 1) * p[n + 1] / p[n], places=10)

    def test_exact_silence_across_all_K_components(self) -> None:
        rng = np.random.default_rng(3)
        n_modes = 3
        b = random_unit(rng, n_modes)
        Pr = real_rep(np.eye(n_modes) - np.outer(b, b.conj()))  # kills the real span of {b, ib}

        def silent_component(w):
            mu = Pr @ rng.normal(size=2 * n_modes)
            return (w, mu, Pr @ random_psd(rng, 2 * n_modes) @ Pr.T)

        comps = [silent_component(w) for w in (0.2, 0.5, 0.3)]
        R = mixture_moments(comps)[1]
        self.assertLess(abs(np.vdot(b, R @ b)), 1e-14)
        post, p0 = mixture_count_update(comps, b, 0.4, 0)
        self.assertAlmostEqual(p0, 1.0, places=13)  # no click with certainty
        for (w, mu, P), (w2, mu2, P2) in zip(comps, post):
            self.assertAlmostEqual(w, w2, places=13)
            self.assertLess(float(np.max(np.abs(mu - mu2))), 1e-13)
            self.assertLess(float(np.max(np.abs(P - P2))), 1e-13)
        for n in (1, 2, 5):
            self.assertLess(mixture_count_update(comps, b, 0.4, n)[1], 1e-15)  # clicks impossible (float rounding)

        # Silence is a property of the whole mixture: one live component reweights the silent ones
        live = (0.3, comps[2][1] + 1.5 * np.concatenate([b.real, b.imag]) * math.sqrt(2.0), comps[2][2])
        mixed = [comps[0], comps[1], live]
        post, p0 = mixture_count_update(mixed, b, 0.4, 0)
        self.assertLess(p0, 0.99)
        self.assertLess(float(np.max(np.abs(post[0][1] - comps[0][1]))), 1e-13)  # own (mu, P) untouched
        self.assertLess(float(np.max(np.abs(post[0][2] - comps[0][2]))), 1e-13)
        self.assertGreater(post[0][0], comps[0][0] + 1e-3)  # ... but its weight rises after a no-click

    def test_exact_rational_series_identities(self) -> None:
        # Cumulant recurrence == direct Gaussian moment expansion, exactly, for n <= 10
        c, sig = (Fraction(3, 4), Fraction(-2, 5)), (Fraction(7, 10), Fraction(1, 3))
        m = exact_series(c, sig, 10)
        for n in range(11):
            self.assertEqual(exact_q_moment(c, sig, n) / factorial(n), m[n])
        # Circular plane (sig1 = sig2 = s): E[q^n]/n! = s^n L_n(-x), E[w q^n]/n! = c s^n L_n^(1)(-x),
        # x = |c_w|^2/(2 s) = |c_beta|^2 / s, exactly
        s_ = Fraction(5, 7)
        c = (Fraction(2, 3), Fraction(-1, 4))
        x = (c[0] ** 2 + c[1] ** 2) / (2 * s_)
        for n in range(9):
            self.assertEqual(exact_q_moment(c, (s_, s_), n) / factorial(n), s_ ** n * exact_laguerre(n, 0, -x))
            self.assertEqual(exact_q_moment(c, (s_, s_), n, (1, 0)) / factorial(n), c[0] * s_ ** n * exact_laguerre(n, 1, -x))
            self.assertEqual(exact_q_moment(c, (s_, s_), n, (0, 1)) / factorial(n), c[1] * s_ ** n * exact_laguerre(n, 1, -x))
        # Click gain L_n^(1)(-x) / L_n(-x) >= 1, since L_n^(1) = sum_{k<=n} L_k and L_k(-x) > 0 for x >= 0
        for n in range(1, 9):
            self.assertEqual(exact_laguerre(n, 1, -x), sum(exact_laguerre(k, 0, -x) for k in range(n + 1)))
            self.assertGreater(exact_laguerre(n, 1, -x), exact_laguerre(n, 0, -x))

    def test_kennedy_displaced_counting_as_count_update(self) -> None:
        # Two known coherent amplitudes (P = 0 components); displace by -alpha_1, then count
        for delta in (1.0, 2.0):
            comps = [(0.5, np.zeros(2), np.zeros((2, 2))), (0.5, np.array([math.sqrt(2.0) * delta, 0.0]), np.zeros((2, 2)))]
            H = port_rows(np.array([1.0 + 0j]), 0.0)
            p_click_given_2 = 1.0 - math.exp(no_click(comps[1][1], comps[1][2], H)[2])
            p_click_given_1 = 1.0 - math.exp(no_click(comps[0][1], comps[0][2], H)[2])
            self.assertAlmostEqual(p_click_given_1, 0.0, places=14)
            kennedy = 0.5 * (1.0 - p_click_given_2)
            self.assertAlmostEqual(kennedy, 0.5 * math.exp(-delta ** 2), places=14)
            homodyne = float(norm.sf(delta))
            helstrom = 0.5 * (1.0 - math.sqrt(1.0 - math.exp(-delta ** 2)))
            self.assertLessEqual(helstrom, min(kennedy, homodyne))
        self.assertLess(0.5 * math.exp(-4.0), float(norm.sf(2.0)))  # Kennedy beats homodyne at |D| = 2
        self.assertGreater(0.5 * math.exp(-1.0), float(norm.sf(1.0)))  # ... but not at |D| = 1


# ----------------------------------------------------------------------
# 2. Order-3 parity
# ----------------------------------------------------------------------


def parity_mixture(chi, a):
    """Uniform law on {x in {+-1}^3 : x1 x2 x3 = chi}, amplitude alpha = a x (real)."""
    pts = [np.array(x, dtype=float) for x in np.ndindex(2, 2, 2)]
    pts = [2 * x - 1 for x in pts]
    return [a * x for x in pts if np.prod(x) == chi]


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class Order3ParityTests(unittest.TestCase):
    a = 1.3

    def test_moments_and_every_phase_insensitive_readout_are_blind(self) -> None:
        mixes = {chi: parity_mixture(chi, self.a) for chi in (1, -1)}
        comps = {chi: [(0.25, math.sqrt(2.0) * np.concatenate([x, 0 * x]), np.zeros((6, 6))) for x in mixes[chi]] for chi in (1, -1)}
        mp, Rp, Zp, Pp = mixture_moments(comps[1])
        mm, Rm, Zm, Pm = mixture_moments(comps[-1])
        for u, v in ((mp, mm), (Rp, Rm), (Zp, Zm), (Pp, Pm)):
            self.assertLess(float(np.max(np.abs(u - v))), 1e-14)
        self.assertLess(float(np.max(np.abs(Pp - np.diag([2 * self.a ** 2] * 3 + [0.0] * 3)))), 1e-13)
        # Triple correlation differs: E[x1 x2 x3] = chi
        for chi in (1, -1):
            self.assertAlmostEqual(float(np.mean([np.prod(x) for x in mixes[chi]])) / self.a ** 3, chi, places=13)

        rng = np.random.default_rng(1)
        # Any passive interferometer U followed by counting on every output: joint law identical
        Z = rng.normal(size=(3, 3)) + 1j * rng.normal(size=(3, 3))
        U, _ = np.linalg.qr(Z)
        def joint_counts(chi):
            tab = np.zeros((4, 4, 4))
            for x in mixes[chi]:
                lam = np.abs(U @ x) ** 2
                pk = [np.exp(-l) * l ** np.arange(4) / np.array([1, 1, 2, 6]) for l in lam]
                tab += 0.25 * np.einsum("i,j,k->ijk", *pk)
            return tab
        self.assertLess(float(np.max(np.abs(joint_counts(1) - joint_counts(-1)))), 1e-15)
        # 2-copy SWAP / purity Tr(sigma^2) = sum p p' exp(-|alpha - alpha'|^2): identical
        def purity(chi):
            xs = mixes[chi]
            return sum(0.0625 * math.exp(-float(np.sum((x - y) ** 2))) for x in xs for y in xs)
        self.assertAlmostEqual(purity(1), purity(-1), places=15)

    def test_phase_referenced_three_port_homodyne_recovers_parity(self) -> None:
        zeta = 0.5
        amp = math.sqrt(2.0 * (1.0 - zeta)) * self.a
        mixes = {chi: parity_mixture(chi, self.a) for chi in (1, -1)}
        # (a) one port touching all three cells: third cumulant of y is 6 c1 c2 c3 chi amp^3
        for cvec, expect_zero in ((np.array([1.0, 1.0, 1.0]) / math.sqrt(3.0), False), (np.array([1.0, 1.0, 0.0]) / math.sqrt(2.0), True)):
            for chi in (1, -1):
                lin = [amp * float(cvec @ (x / self.a)) for x in mixes[chi]]
                mu1 = np.mean(lin)
                k3 = np.mean([(v - mu1) ** 3 for v in lin])  # vacuum noise adds no 3rd cumulant
                target = 0.0 if expect_zero else 6.0 * float(np.prod(cvec)) * chi * amp ** 3
                self.assertAlmostEqual(k3, target, places=12)
        # (b) three orthogonal cell ports, read in sequence: E[y1 y2 y3] = chi amp^3 exactly
        for chi in (1, -1):
            self.assertAlmostEqual(float(np.mean([np.prod(amp * x / self.a) for x in mixes[chi]])), chi * amp ** 3, places=12)

        # (c) Exact Bayes over the 4-point mixtures learns chi from ONE 3-port shot at a = 3;
        #     the Gaussian filter in the engine cannot, at any amplitude
        a_big = 3.0
        amp = math.sqrt(2.0 * (1.0 - zeta)) * a_big
        mixes = {chi: parity_mixture(chi, a_big) for chi in (1, -1)}
        rng = np.random.default_rng(4)
        x_true = np.array([1.0, -1.0, -1.0])  # chi = +1
        ys = amp * x_true[None, :] + math.sqrt(0.5) * rng.normal(size=(1, 3))
        def loglik(chi):
            ll = [float(np.sum(norm.logpdf(ys[0], amp * x / a_big, math.sqrt(0.5)))) for x in mixes[chi]]
            top = max(ll)
            return top + math.log(0.25 * sum(math.exp(v - top) for v in ll))
        self.assertGreater(loglik(1) - loglik(-1), 3.0)
        sysA, sysB = engine_system(3), engine_system(3)
        if sysA.rank != 3:
            self.skipTest("3-cell layout not full rank")
        P_cl = np.diag([2 * a_big ** 2] * 3 + [0.0] * 3)  # identical for chi = +1 and chi = -1
        lls = []
        for sys in (sysA, sysB):
            sys.set_gaussian_state(np.zeros(3), P_cl)
            lls.append(sum(sys.passive_port_observe(np.eye(3)[k], y_obs=float(ys[0, k]), zeta=zeta)["log_likelihood"] for k in range(3)))
        self.assertEqual(lls[0], lls[1])  # likelihood ratio exactly 1, for any data

    def test_noisy_sign_reading_is_blind_to_every_even_harmonic(self) -> None:
        # With the vacuum included, P(y > 0 | theta) = Phi(2 A cos(theta - v)): not an indicator,
        # but Phi(z) - 1/2 is odd in z, so its Fourier series has odd harmonics only.
        A, a = 1.7, 0.6
        th = np.linspace(0.0, 2.0 * math.pi, 4096, endpoint=False)
        dth = th[1] - th[0]
        for v in np.linspace(0.0, math.pi, 5):
            g = norm.cdf(2.0 * A * np.cos(th - v))
            for m in (2, 4, 6):
                d = np.sum((2 * a * np.cos(m * th) / (2 * math.pi)) * g) * dth
                self.assertLess(abs(d), 1e-12)
        mult = [abs(np.sum((norm.cdf(2.0 * A * np.cos(th)) - 0.5) * np.cos(n * th)) * dth / math.pi) for n in range(1, 7)]
        for n in (2, 4, 6):
            self.assertLess(mult[n - 1], 1e-13)
        for n in (1, 3, 5):
            self.assertGreater(mult[n - 1], 1e-3)  # nonzero at A = 1.7: odd harmonics are seen

    def test_harmonic_ladder(self) -> None:
        A, a = 1.7, 0.6
        th = np.linspace(0.0, 2.0 * math.pi, 4096, endpoint=False)
        dth = th[1] - th[0]
        def stats(m, sgn):
            f = (1.0 + sgn * a * np.cos(m * th)) / (2.0 * math.pi)
            alpha = A * np.exp(1j * th)
            mean = np.sum(f * alpha) * dth
            C = np.sum(f * np.abs(alpha - mean) ** 2) * dth
            Zs = np.sum(f * (alpha - mean) ** 2) * dth
            # half-circle law p(v) = int_{v-pi/2}^{v+pi/2} f: exact antiderivative of the trig polynomial
            half = [0.5 + sgn * a / (2 * math.pi) * (2.0 / m) * math.sin(m * math.pi / 2) * math.cos(m * v)
                    for v in np.linspace(0, math.pi, 7)]
            y = math.sqrt(2.0) * A * np.cos(th)  # homodyne signal at phase 0 (vacuum adds no k>=3 cumulant)
            mu = np.sum(f * y) * dth
            k3 = np.sum(f * (y - mu) ** 3) * dth
            v2 = np.sum(f * (y - mu) ** 2) * dth
            k4 = np.sum(f * (y - mu) ** 4) * dth - 3.0 * v2 ** 2
            return dict(mean=mean, C=C, Z=Zs, half=np.array(half), k3=k3, k4=k4, I=A ** 2)
        diff = {}
        for m in (2, 3, 4):
            sp, sm = stats(m, 1), stats(m, -1)
            diff[m] = {k: float(np.max(np.abs(np.asarray(sp[k]) - np.asarray(sm[k])))) for k in sp}
        # m = 2: half-circle blind, (m, C) blind, Z sees it (= +-A^2 a / 2)
        self.assertLess(diff[2]["half"], 1e-12)
        self.assertAlmostEqual(diff[2]["Z"], A ** 2 * a, places=10)
        # m = 3: all of (m, C, Z) blind; half-circle sees it (m_3 = -2/3); third cumulant sees it
        for k in ("mean", "C", "Z"):
            self.assertLess(diff[3][k], 1e-12)
        self.assertGreater(diff[3]["half"], 1e-2)
        self.assertGreater(diff[3]["k3"], 1e-2)
        # m = 4: (m, C, Z) AND half-circle blind; only 4th-order phase-referenced statistics see it
        for k in ("mean", "C", "Z", "half", "k3"):
            self.assertLess(diff[4][k], 1e-11)
        self.assertGreater(diff[4]["k4"], 1e-2)
        for m in (2, 3, 4):
            self.assertEqual(diff[m]["I"], 0.0)  # intensity |alpha|^2 = A^2: blind to every harmonic


# ----------------------------------------------------------------------
# 3. Active port / phase / tap selection
# ----------------------------------------------------------------------


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class ActivePortTests(unittest.TestCase):
    def test_eig_optimal_port_is_top_eigenvector_of_P_cl(self) -> None:
        sys = engine_system(4)
        if sys.rank != 4:
            self.skipTest("4-cell layout not full rank")
        rng = np.random.default_rng(9)
        P = random_psd(rng, 8, 1.2)
        sys.set_gaussian_state(rng.normal(size=4) + 1j * rng.normal(size=4), P)
        zeta, obs = 0.25, 0.1
        nu = 0.5 + obs
        lam, V = np.linalg.eigh(sys.P_cl)
        g = V[:, -1]
        b_star = g[:4] + 1j * g[4:]
        best = sys.predict_port_reading(b_star, zeta=zeta, obs_var=obs, phase=0.0)["predictive_var"]
        self.assertAlmostEqual(best, (1 - zeta) * lam[-1] + nu, places=10)
        eig_star = 0.5 * math.log(best / nu)
        a_star = (1 - zeta) * lam[-1] ** 2 / ((1 - zeta) * lam[-1] + nu)  # trace reduction
        for _ in range(3000):
            bb = random_unit(rng, 4)
            ph = float(rng.uniform(0, 2 * math.pi))
            s = sys.predict_port_reading(bb, zeta=zeta, obs_var=obs, phase=ph)["predictive_var"]
            self.assertLessEqual(0.5 * math.log(s / nu), eig_star + 1e-12)
            gg = np.exp(1j * ph) * bb
            h = math.sqrt(1 - zeta) * np.concatenate([gg.real, gg.imag])
            self.assertLessEqual(float((P @ h) @ (P @ h)) / s, a_star + 1e-12)

    def test_declared_port_optimum_is_top_eigenvector_of_its_2x2_block(self) -> None:
        # Ports are declared (cell or native directions). For a fixed unit b the phase rotates
        # g(v) = cos v u + sin v v inside V_b, so the best phase is the top eigenvector of
        # B_b = [u v]^T P [u v] and the best declared port maximizes lambda_max(B_b).
        sys = engine_system(4)
        if sys.rank != 4:
            self.skipTest("4-cell layout not full rank")
        rng = np.random.default_rng(21)
        sys.set_gaussian_state(np.zeros(4), random_psd(rng, 8, 1.3))
        zeta, nu = 0.3, 0.5
        best = []
        for j in range(4):
            b = sys.cell_port(j)
            u = np.concatenate([b.real, b.imag])
            v = np.concatenate([-b.imag, b.real])
            Bb = np.vstack([u, v]) @ sys.P_cl @ np.vstack([u, v]).T
            lam, vec = np.linalg.eigh(Bb)
            vstar = math.atan2(vec[1, -1], vec[0, -1])
            s_star = sys.predict_port_reading(b, zeta, phase=vstar)["predictive_var"]
            self.assertAlmostEqual(s_star, (1 - zeta) * lam[-1] + nu, places=10)
            grid = [sys.predict_port_reading(b, zeta, phase=float(t))["predictive_var"] for t in np.linspace(0, 2 * math.pi, 721)]
            self.assertLessEqual(max(grid), s_star + 1e-12)
            best.append(lam[-1])
        self.assertLessEqual(max(best), float(np.linalg.eigvalsh(sys.P_cl)[-1]) + 1e-12)  # declared <= free optimum

    def test_gaussian_homodyne_design_is_open_loop(self) -> None:
        sysA, sysB = engine_system(4), engine_system(4)
        rng = np.random.default_rng(12)
        m0 = rng.normal(size=4) + 1j * rng.normal(size=4)
        P0 = random_psd(rng, 8, 0.6)
        H = sysA.build_hamiltonian(poly_coeffs=(0.1, 1.0))
        for sys in (sysA, sysB):
            sys.set_gaussian_state(m0, P0)
        for step in range(12):
            port = sysA.cell_port(step % 4)
            ph, z = 0.4 * step, 0.3 + 0.05 * (step % 3)
            sA = sysA.passive_port_observe(port, y_obs=float(rng.normal()), zeta=z, obs_var=0.05, phase=ph)
            sB = sysB.passive_port_observe(port, y_obs=float(5 * rng.normal()), zeta=z, obs_var=0.05, phase=ph)
            self.assertAlmostEqual(sA["predictive_var"], sB["predictive_var"], places=12)
            for sys in (sysA, sysB):
                sys.evolve(u=0.3, H=H, gamma=0.02)
        self.assertLess(float(np.max(np.abs(sysA.P_cl - sysB.P_cl))), 1e-12)  # covariance path ignores data
        self.assertGreater(float(np.max(np.abs(sysA.mean - sysB.mean))), 1e-2)  # the mean does not

    def test_zeta_schedules_parallel_information_and_destroys_conjugate_information(self) -> None:
        p_par, p_perp, nu = 2.0, 1.0, 0.5
        for zeta in (0.1, 0.4, 0.7, 0.95):
            # parallel: tap at phase 0, then a full read at phase 0 of what was retained
            s1 = engine_system(1)
            s1.set_gaussian_state(np.zeros(1), np.diag([p_par, p_perp]))
            r1 = s1.passive_port_observe(np.array([1.0]), y_obs=0.3, zeta=zeta, phase=0.0)
            r2 = s1.passive_port_observe(np.array([1.0]), y_obs=-0.2, zeta=0.0, phase=0.0)
            i_now, i_later = 0.5 * math.log(r1["predictive_var"] / nu), 0.5 * math.log(r2["predictive_var"] / nu)
            self.assertAlmostEqual(i_now, 0.5 * math.log(1 + (1 - zeta) * p_par / nu), places=12)
            self.assertAlmostEqual(i_now + i_later, 0.5 * math.log(1 + p_par / nu), places=12)  # conserved
            # conjugate: tap at phase 0, then a full read at phase pi/2 of the retained field
            s2 = engine_system(1)
            s2.set_gaussian_state(np.zeros(1), np.diag([p_par, p_perp]))
            s2.passive_port_observe(np.array([1.0]), y_obs=0.3, zeta=zeta, phase=0.0)
            r3 = s2.passive_port_observe(np.array([1.0]), y_obs=0.1, zeta=0.0, phase=math.pi / 2)
            i_perp = 0.5 * math.log(r3["predictive_var"] / nu)
            self.assertAlmostEqual(i_perp, 0.5 * math.log(1 + zeta * p_perp / nu), places=12)
        # Optimal zeta for I_par + w I_perp (concave): closed form vs grid
        for p, pp, w in ((2.0, 1.0, 1.5), (1.0, 1.0, 1.0), (3.0, 0.5, 0.2)):
            zs = np.linspace(0.0, 1.0, 200001)
            f = 0.5 * np.log(1 + (1 - zs) * p / nu) + w * 0.5 * np.log(1 + zs * pp / nu)
            z_cf = min(1.0, max(0.0, (w * pp * (nu + p) - p * nu) / ((1 + w) * p * pp)))
            self.assertAlmostEqual(float(zs[np.argmax(f)]), z_cf, places=4)
        # Homodyne energy bookkeeping: E_y[eta'] = eta - I_e (eta' is quadratic in y: 2-point rule exact)
        sys = engine_system(4)
        rng = np.random.default_rng(2)
        m0, P0 = rng.normal(size=4) + 1j * rng.normal(size=4), random_psd(rng, 8)
        sys.set_gaussian_state(m0, P0)
        b, zeta = sys.cell_port(1), 0.3
        I_e, eta = sys.port_intensity(b, zeta), sys.eta
        pr = sys.predict_port_reading(b, zeta, obs_var=0.1, phase=0.7)
        etas = []
        for sgn in (1, -1):
            probe = engine_system(4)
            probe.set_gaussian_state(m0, P0)
            probe.passive_port_observe(b, y_obs=pr["y_pred"] + sgn * math.sqrt(pr["predictive_var"]), zeta=zeta, obs_var=0.1, phase=0.7)
            etas.append(probe.eta)
        self.assertAlmostEqual(0.5 * sum(etas), eta - I_e, places=10)

    def test_staircase_does_not_transfer_under_energy_accounting(self) -> None:
        N, delta, k = 16, 1e-3, 4
        s = math.sin(math.pi / N)
        E_het = math.log(1 / delta) / s ** 2  # sufficient: one nonadaptive heterodyne
        E_lb = math.log(1 / (4 * delta)) / (4 * s ** 2)  # necessary: Helstrom on adjacent pair, any strategy
        A0sq = math.log(k / (2 * delta)) / (2 * s ** 2)  # per-read energy for sign-bisection
        E_bis = k * A0sq
        self.assertAlmostEqual(E_het, 181.495, places=2)
        self.assertAlmostEqual(E_lb, 36.268, places=2)
        self.assertAlmostEqual(E_bis, 399.414, places=2)
        self.assertLess(E_lb, E_het)
        self.assertLess(E_het, E_bis)
        rng = np.random.default_rng(0)
        trials = 20000
        thetas = 2 * math.pi * np.arange(N) / N
        z = rng.integers(0, N, size=trials)
        # Nonadaptive heterodyne at total energy E_het
        A = math.sqrt(E_het)
        gam = A * np.exp(1j * thetas[z]) + math.sqrt(0.5) * (rng.normal(size=trials) + 1j * rng.normal(size=trials))
        zhat = np.argmax(np.real(np.conj(gam)[:, None] * np.exp(1j * thetas)[None, :]), axis=1)
        self.assertLess(float(np.mean(zhat != z)), delta)
        # Adaptive half-circle bisection by homodyne sign on fresh copies of energy A0sq (total E_bis)
        A0 = math.sqrt(A0sq)
        errs = 0
        for t in range(trials):
            lo, M = 0, N
            while M > 1:
                bstar = lo + M / 2 - 0.5
                vart = 2 * math.pi * (bstar - N / 4) / N  # half-circle (bstar - N/2, bstar) in index units
                y = math.sqrt(2) * A0 * math.cos(thetas[z[t]] - vart) + math.sqrt(0.5) * rng.normal()
                M //= 2
                if y <= 0:
                    lo += M
            errs += int(lo % N != z[t])
        self.assertLess(errs / trials, delta)


# ----------------------------------------------------------------------
# 4. Mixture reduction
# ----------------------------------------------------------------------


def merge(w1, mu1, P1, w2, mu2, P2):
    w = w1 + w2
    mu = (w1 * mu1 + w2 * mu2) / w
    P = (w1 * (P1 + np.outer(mu1 - mu, mu1 - mu)) + w2 * (P2 + np.outer(mu2 - mu, mu2 - mu))) / w
    return w, mu, P


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class MixtureReductionTests(unittest.TestCase):
    def test_moment_matched_merge_keeps_visible_moments_silence_floor_and_runnalls_bound(self) -> None:
        rng = np.random.default_rng(5)
        comps = [(0.4, np.array([1.2, -0.3]), np.array([[0.3, 0.1], [0.1, 0.2]])),
                 (0.35, np.array([-0.4, 0.9]), np.array([[0.15, -0.05], [-0.05, 0.4]])),
                 (0.25, np.array([0.2, -1.5]), np.array([[0.5, 0.0], [0.0, 0.1]]))]
        wm, mum, Pm = merge(*comps[0], *comps[1])
        merged = [(wm, mum, Pm), comps[2]]
        for u, v in zip(mixture_moments(comps), mixture_moments(merged)):
            self.assertLess(float(np.max(np.abs(u - v))), 1e-14)  # m, R, Z, P_cl all exact
        self.assertGreater(float(np.linalg.eigvalsh(Pm).min()), 0.0)
        # KL(original || merged) on a grid vs the Runnalls bound
        g = np.linspace(-6, 6, 901)
        dx = g[1] - g[0]
        X, Y = np.meshgrid(g, g)
        pts = np.vstack([X.ravel(), Y.ravel()])
        f = sum(w * np.exp(gauss_logpdf(pts, mu, P)) for w, mu, P in comps)
        fm = sum(w * np.exp(gauss_logpdf(pts, mu, P)) for w, mu, P in merged)
        kl = float(np.sum(f * np.log(f / fm)) * dx * dx)
        (w1, _, P1), (w2, _, P2) = comps[0], comps[1]
        bound = 0.5 * (wm * math.log(np.linalg.det(Pm)) - w1 * math.log(np.linalg.det(P1)) - w2 * math.log(np.linalg.det(P2)))
        self.assertGreater(kl, 1e-3)
        self.assertLess(kl, bound)
        # Merging two silent components (no support on the port plane) keeps exact silence
        b = random_unit(rng, 3)
        Pr = real_rep(np.eye(3) - np.outer(b, b.conj()))
        sc = [(w, Pr @ rng.normal(size=6), Pr @ random_psd(rng, 6) @ Pr.T) for w in (0.6, 0.4)]
        w, mu, P = merge(*sc[0], *sc[1])
        H = port_rows(b, 0.2)
        self.assertLess(float(np.max(np.abs(H @ mu))), 1e-14)
        self.assertLess(float(np.max(np.abs(H @ P @ H.T))), 1e-14)

    def test_w2_coupling_bound_1d(self) -> None:
        comps = [(0.5, -1.0, 0.4), (0.3, 0.8, 0.7), (0.2, 2.5, 0.3)]
        w12 = comps[0][0] + comps[1][0]
        mu_m = (comps[0][0] * comps[0][1] + comps[1][0] * comps[1][1]) / w12
        var_m = sum(w * (s ** 2 + (m - mu_m) ** 2) for w, m, s in comps[:2]) / w12
        merged = [(w12, mu_m, math.sqrt(var_m)), comps[2]]
        x = np.linspace(-9, 9, 400001)
        def cdf(cs):
            return sum(w * norm.cdf(x, m, s) for w, m, s in cs)
        u = np.linspace(1e-7, 1 - 1e-7, 200001)
        q1 = np.interp(u, cdf(comps), x)
        q2 = np.interp(u, cdf(merged), x)
        w2sq = float(np.trapezoid((q1 - q2) ** 2, u)) if hasattr(np, "trapezoid") else float(np.trapz((q1 - q2) ** 2, u))
        bound = sum(w * ((m - mu_m) ** 2 + (s - math.sqrt(var_m)) ** 2) for w, m, s in comps[:2])
        self.assertGreater(w2sq, 1e-3)
        self.assertLess(w2sq, bound)

    def test_ring_reductions_and_signed_truncation(self) -> None:
        r, v = 1.4, 0.3  # radius and per-component circular variance
        x, wt = hermegauss(12)
        wt = wt / math.sqrt(2 * math.pi)
        Z1, Z2 = np.meshgrid(x, x, indexing="ij")
        W = np.outer(wt, wt).ravel()
        dz = math.sqrt(v / 2) * (Z1.ravel() + 1j * Z2.ravel())
        def moment(K, p, qq):
            return sum((1 / K) * np.sum(W * (r * np.exp(2j * math.pi * j / K) + dz) ** p * np.conj(r * np.exp(2j * math.pi * j / K) + dz) ** qq) for j in range(K))
        for K in (2, 3, 4, 5):
            for p in range(0, 6):
                for qq in range(0, 6):
                    d = abs(p - qq)
                    val = abs(moment(K, p, qq))
                    if 0 < d < K:
                        self.assertLess(val, 1e-12)
            self.assertAlmostEqual(abs(moment(K, K, 0)), r ** K, places=10)  # harmonic K is fabricated
        # K = 2 fabricates Z (the +-s mixture); K = 3 fabricates a third-order moment; K = 4 does neither
        self.assertGreater(abs(moment(2, 2, 0)), 1.0)
        self.assertGreater(abs(moment(3, 3, 0)), 1.0)
        self.assertLess(abs(moment(4, 3, 0)), 1e-12)
        # Signed truncation: (1+e) N(0, p1) - e N(0, p2) integrates to 1 but has quadrature variance
        # p1 + e (p1 - p2) < 0, so V_phys = 1/2 + Var < 1/2: a sub-vacuum state no passive op could make
        e, p1, p2 = 0.2, 0.1, 1.0
        var = (1 + e) * p1 - e * p2
        self.assertAlmostEqual(var, -0.08, places=12)
        self.assertLess(0.5 + var, 0.5)


# ----------------------------------------------------------------------
# 5. Correction pass (2026-11-22, third pass): regression tests for the narrowed claims
# ----------------------------------------------------------------------


def _logsumexp(v):
    v = np.asarray(v, dtype=float)
    t = float(np.max(v))
    return t + math.log(float(np.sum(np.exp(v - t))))


@unittest.skipUnless(HAS_NUMPY, "NumPy/SciPy required")
class CorrectionPassTests(unittest.TestCase):
    a = 1.3

    # -- 1. Gaussian blindness is about the prepared priors, not about filter states fed real data --
    def test_gaussian_filter_states_fed_real_data_carry_parity(self) -> None:
        nu = 0.7
        # (a) Abstract counterexample: y_i = x_i + eps_i, prior N(0, I), m_i = y_i / (1 + nu)
        rng = np.random.default_rng(31)
        for chi in (1, -1):
            pts = np.array([x / self.a for x in parity_mixture(chi, self.a)])
            X = pts[rng.integers(0, 4, size=400_000)]
            Y = X + math.sqrt(nu) * rng.normal(size=X.shape)
            M = Y / (1 + nu)
            est = float(np.mean(np.prod(M, axis=1)))
            self.assertAlmostEqual(est, chi / (1 + nu) ** 3, delta=6e-3)
        signal = 1.0 / (1.0 + nu) ** 3
        variance = signal - signal ** 2
        # Cantelli: P(mean <= 0) <= variance / (variance + n * signal^2) <= 1/20.
        price = math.ceil(19.0 * variance / signal ** 2)
        self.assertEqual(price, 75)
        self.assertLessEqual(variance / (variance + price * signal ** 2), 0.05)
        # (b) In the engine: the retained means are a fixed linear map of the readings, so the class
        #     average of their cubic (noise-free readings; independent zero-mean noise averages out)
        #     is (sqrt(zeta) K amp)^3 chi, nonzero, although the Gaussian prior is the same for both.
        sys = engine_system(3)
        if sys.rank != 3:
            self.skipTest("3-cell layout not full rank")
        zeta, a = 0.5, self.a
        P0 = np.diag([2 * a ** 2] * 3 + [0.0] * 3)
        amp = math.sqrt(2 * (1 - zeta)) * a
        h = math.sqrt(1 - zeta)
        K = 2 * a ** 2 * h / (h ** 2 * 2 * a ** 2 + 0.5)
        for chi in (1, -1):
            prods = []
            for x in parity_mixture(chi, a):
                sys.set_gaussian_state(np.zeros(3), P0)
                for k in range(3):
                    sys.passive_port_observe(np.eye(3)[k], y_obs=float(amp * x[k] / a), zeta=zeta)
                mu = math.sqrt(2.0) * sys.mean.real  # real quadratures of the retained means
                prods.append(float(np.prod(mu)))
            self.assertAlmostEqual(float(np.mean(prods)), chi * (math.sqrt(zeta) * K * amp) ** 3, places=10)

    def test_observation_kl_does_not_grow(self) -> None:
        """Chain rule: expected posterior KL is at most the prior KL."""
        rng = np.random.default_rng(7)
        mu = rng.dirichlet(np.ones(4))
        nu = rng.dirichlet(np.ones(4))
        kernel = rng.dirichlet(np.ones(3), size=4)  # kernel[x, y]

        def kl(p, q):
            return float(np.sum(np.where(p > 0, p * np.log(p / np.maximum(q, 1e-300)), 0.0)))

        prior = kl(mu, nu)
        m_mu = mu @ kernel
        m_nu = nu @ kernel
        expected = 0.0
        for y in range(3):
            if m_mu[y] < 1e-15:
                continue
            post_mu = mu * kernel[:, y] / m_mu[y]
            post_nu = nu * kernel[:, y] / max(m_nu[y], 1e-300)
            expected += m_mu[y] * kl(post_mu, post_nu)
        self.assertAlmostEqual(expected + kl(m_mu, m_nu), prior, places=10)
        self.assertLessEqual(expected, prior + 1e-12)

    def test_parallel_schedule_uses_only_the_measured_variance(self) -> None:
        rng = np.random.default_rng(0)
        raw = rng.normal(size=(2, 2))
        sigma = raw @ raw.T
        evals, evecs = np.linalg.eigh(sigma)
        self.assertTrue(np.allclose(evecs @ np.diag(evals) @ evecs.T, sigma))
        direction = np.array([0.6, 0.8])
        variance = float(direction @ sigma @ direction)
        noise, zeta = 0.3, 0.4
        after_tap = variance * noise / (noise + (1.0 - zeta) * variance)
        both = after_tap * noise / (noise + zeta * after_tap)
        self.assertAlmostEqual(both, variance * noise / (noise + variance), places=12)

    def test_gaussian_filter_state_is_sufficient_under_linear_gaussian_reads(self) -> None:
        # The (m, P_cl) state of the filter run with the moment-matched prior determines the Gaussian
        # likelihood on the prior's support, so the exact mixture likelihood ratio is recoverable from it.
        sys = engine_system(3)
        if sys.rank != 3:
            self.skipTest("3-cell layout not full rank")
        zeta, a = 0.5, self.a
        amp = math.sqrt(2 * (1 - zeta)) * a
        P0 = 2 * a ** 2 * np.eye(3)
        rng = np.random.default_rng(8)
        for trial in range(5):
            x_true = parity_mixture(1 if trial % 2 else -1, a)[trial % 4] / a
            ys = amp * x_true + math.sqrt(0.5) * rng.normal(size=3)
            sys.set_gaussian_state(np.zeros(3), np.diag([2 * a ** 2] * 3 + [0.0] * 3))
            for k in range(3):
                sys.passive_port_observe(np.eye(3)[k], y_obs=float(ys[k]), zeta=zeta)
            mu_ret = math.sqrt(2.0) * sys.mean.real
            P_ret = sys.P_cl[:3, :3]
            mu_pre, P_pre = mu_ret / math.sqrt(zeta), P_ret / zeta  # undo T_r = sqrt(zeta) on each read coordinate
            J = np.linalg.inv(P_pre) - np.linalg.inv(P0)
            jv = np.linalg.solve(P_pre, mu_pre)
            def from_state(chi):
                return _logsumexp([float(jv @ (math.sqrt(2) * x) - 0.5 * (math.sqrt(2) * x) @ J @ (math.sqrt(2) * x)) for x in parity_mixture(chi, a)])
            def direct(chi):
                return _logsumexp([float(np.sum(norm.logpdf(ys, amp * x / a, math.sqrt(0.5)))) for x in parity_mixture(chi, a)])
            self.assertAlmostEqual(from_state(1) - from_state(-1), direct(1) - direct(-1), places=9)

    # -- 2. Declared ports: EIG and pre-tap trace reduction choose different phases --
    def test_declared_port_eig_and_trace_objectives_differ(self) -> None:
        from scipy.linalg import eigh
        P = np.array([[2.0, 0, 0, 0], [0, 1, 0, 0], [0, 0, 1, 3], [0, 0, 3, 10]])  # order (q1, q2, p1, p2)
        u, v = np.array([1.0, 0, 0, 0]), np.array([0, 0, 1.0, 0])  # port b = e_1: plane (q1, p1)
        B = np.vstack([u, v]).T
        zeta, nu = 0.5, 0.5
        c = nu / (1 - zeta)
        self.assertAlmostEqual(c, 1.0)
        ts = np.linspace(0.0, math.pi, 3601)
        eig, tr = [], []
        for t in ts:
            g = math.cos(t) * u + math.sin(t) * v
            s = (1 - zeta) * g @ P @ g + nu
            eig.append(0.5 * math.log(s / nu))
            hvec = math.sqrt(1 - zeta) * g
            P_post = P - np.outer(P @ hvec, P @ hvec) / s
            tr.append(float(np.trace(P) - np.trace(P_post)))
        self.assertAlmostEqual(float(ts[int(np.argmax(eig))]), 0.0, places=6)  # EIG: q1
        self.assertAlmostEqual(float(ts[int(np.argmax(tr))]), math.pi / 2, places=3)  # trace: p1
        self.assertAlmostEqual(tr[0], 4.0 / 3.0, places=12)
        self.assertAlmostEqual(max(tr), 5.0, places=10)
        lam_e, vec_e = np.linalg.eigh(B.T @ P @ B)
        self.assertLess(abs(vec_e[1, -1]), 1e-12)  # EIG direction (1, 0)
        lam_t, vec_t = eigh(B.T @ P @ P @ B, B.T @ P @ B + c * np.eye(2))
        self.assertAlmostEqual(float(lam_t[-1]), 5.0, places=12)
        self.assertLess(abs(vec_t[0, -1]), 1e-12)  # trace direction (0, 1)
        sys = engine_system(2)
        if sys.rank == 2:
            sys.set_gaussian_state(np.zeros(2), P)
            s0 = sys.predict_port_reading(np.array([1.0, 0.0]), zeta, phase=0.0)["predictive_var"]
            s1 = sys.predict_port_reading(np.array([1.0, 0.0]), zeta, phase=math.pi / 2)["predictive_var"]
            self.assertAlmostEqual(s0, 1.5, places=12)
            self.assertAlmostEqual(s1, 1.0, places=12)

    # -- 3. Mixture EIG: both terms depend on data through the weights; count sums need a tail --
    def test_mixture_eig_weights_and_count_truncation_certificate(self) -> None:
        # (a) the within-component term sum_k w_k 1/2 log(s_k/nu) moves with the posterior weights
        nu = 0.5
        s_k = np.array([0.5 + 0.2, 0.5 + 3.0])
        mus = np.array([-1.0, 1.0])
        def weights_after(y):
            ll = norm.logpdf(y, mus, np.sqrt(s_k)) + np.log([0.5, 0.5])
            return np.exp(ll - _logsumexp(ll))
        within = [float(np.sum(weights_after(y) * 0.5 * np.log(s_k / nu))) for y in (-1.5, 2.5)]
        self.assertGreater(abs(within[0] - within[1]), 0.1)
        # (b) I(k; N) is an infinite sum; truncating to N~ = min(N, M + 1) (tail category) is certified by
        #     0 <= I(k;N) - I(k;N~) <= tau H(k | N > M) <= tau log K
        w = np.array([0.5, 0.3, 0.2])
        bp = np.array([0.3, 1.2, 2.0 * np.exp(1j)])
        sp = np.array([0.5, 0.2, 0.8])
        nmax = 90
        pk = np.zeros((3, nmax + 1))
        for k in range(3):
            s, c = sp[k] / (1 + sp[k]), bp[k] / (1 + sp[k])
            p0 = math.exp(-abs(bp[k]) ** 2 / (1 + sp[k])) / (1 + sp[k])
            pk[k] = [p0 * s ** n * eval_laguerre(n, -abs(c) ** 2 / s) for n in range(nmax + 1)]
        self.assertLess(float(np.max(np.abs(pk.sum(axis=1) - 1.0))), 1e-12)
        def mutual_info(joint):
            pn = joint.sum(axis=0)
            m = joint > 0
            return float(np.sum(joint[m] * np.log(joint[m] / (w[:, None] * pn[None, :])[m])))
        I_full = mutual_info(w[:, None] * pk)
        for M in (1, 3, 6, 10):
            joint_t = np.hstack([w[:, None] * pk[:, :M + 1], (w * pk[:, M + 1:].sum(axis=1))[:, None]])
            I_trunc = mutual_info(joint_t)
            tau = float(joint_t[:, -1].sum())
            post_tail = joint_t[:, -1] / tau
            H_tail = float(-np.sum(post_tail * np.log(post_tail)))
            gap = I_full - I_trunc
            self.assertGreaterEqual(gap, -1e-13)
            self.assertLessEqual(gap, tau * H_tail + 1e-13)
            self.assertLessEqual(tau * H_tail, tau * math.log(3) + 1e-15)

    # -- 4. Reduction assumptions --
    def test_runnalls_needs_positive_definite_components_predictive_bound_does_not(self) -> None:
        # Two atoms (P = 0): KL(atoms || merged Gaussian) is infinite (no density), and the latent
        # Runnalls bound is +inf too (log det 0). The homodyne predictive laws include the vacuum
        # nu > 0, so the Runnalls bound applied to the predictive mixture is finite and holds.
        w1, w2 = 0.6, 0.4
        mu1, mu2 = np.array([1.0, 0.0]), np.array([-0.5, 0.8])
        W, mum, Pm = merge(w1, mu1, np.zeros((2, 2)), w2, mu2, np.zeros((2, 2)))
        # det P_1 = det P_2 = 0 and the merge of two atoms is rank 1 (det P_m = 0): the latent bound
        # 1/2[W log det P_m - w1 log det P_1 - w2 log det P_2] is the undefined form inf - inf.
        self.assertEqual(np.linalg.matrix_rank(Pm), 1)
        self.assertLess(abs(float(np.linalg.det(Pm))), 1e-15)
        h, nu = np.array([math.sqrt(0.6), 0.0]), 0.5
        s1 = s2 = nu
        sm = float(h @ Pm @ h) + nu
        d1, d2, dm = float(h @ mu1), float(h @ mu2), float(h @ mum)
        self.assertAlmostEqual(sm, (w1 * (s1 + (d1 - dm) ** 2) + w2 * (s2 + (d2 - dm) ** 2)) / W, places=13)
        y = np.linspace(-10, 10, 400001)
        dy = y[1] - y[0]
        f = w1 * norm.pdf(y, d1, math.sqrt(s1)) + w2 * norm.pdf(y, d2, math.sqrt(s2))
        g = norm.pdf(y, dm, math.sqrt(sm))
        kl_pred = float(np.sum(f * np.log(f / g)) * dy)
        pred_bound = 0.5 * (W * math.log(sm) - w1 * math.log(s1) - w2 * math.log(s2))
        self.assertGreater(kl_pred, 1e-3)
        self.assertLess(kl_pred, pred_bound)
        self.assertTrue(np.isfinite(pred_bound))

    def test_merge_keeps_first_two_moments_but_not_the_cubic_signal(self) -> None:
        a = self.a
        comps = [(0.25, math.sqrt(2) * x, np.zeros((3, 3))) for x in parity_mixture(1, a)]
        def cubic(cs):  # E[xi1 xi2 xi3] for a Gaussian mixture (Isserlis per component)
            return sum(w * (mu[0] * mu[1] * mu[2] + mu[0] * P[1, 2] + mu[1] * P[0, 2] + mu[2] * P[0, 1]) for w, mu, P in cs)
        def moments(cs):
            mbar = sum(w * mu for w, mu, _ in cs)
            S = sum(w * (P + np.outer(mu, mu)) for w, mu, P in cs)
            return mbar, S
        full = (math.sqrt(2) * a) ** 3
        self.assertAlmostEqual(cubic(comps), full, places=12)
        # equal-weight symmetric pair: cubic preserved (two-point laws have the Gaussian third moment)
        pair = [merge(*comps[0], *comps[1])] + comps[2:]
        self.assertAlmostEqual(cubic(pair), full, places=12)
        # three components merged: first and second moments exact, cubic changes
        tri = [merge(*merge(*comps[0], *comps[1]), *comps[2]), comps[3]]
        for u, v in zip(moments(comps), moments(tri)):
            self.assertLess(float(np.max(np.abs(u - v))), 1e-12)
        self.assertGreater(abs(cubic(tri) - full), 0.1)
        # everything merged into one Gaussian: the parity signal is erased
        one = [merge(*tri[0], *tri[1])]
        self.assertLess(abs(cubic(one)), 1e-12)

    # -- 5. Closure and access scope --
    def test_tap_off_and_zero_probability_count_outcomes(self) -> None:
        rng = np.random.default_rng(13)
        mu, P = rng.normal(size=4), random_psd(rng, 4) + 0.1 * np.eye(4)
        b = random_unit(rng, 2)
        H = port_rows(b, 1.0)  # zeta = 1: nothing is tapped
        self.assertEqual(float(np.max(np.abs(H))), 0.0)
        mu0, P0, lz = no_click(mu, P, H)
        self.assertEqual(lz, 0.0)
        self.assertTrue(np.array_equal(mu0, mu))
        self.assertTrue(np.allclose(P0, P, atol=0, rtol=0))
        for n in (1, 2):
            post, pn = mixture_count_update([(1.0, mu, P)], b, 1.0, n)
            self.assertIsNone(post)
            self.assertEqual(pn, 0.0)
        # exactly silent component (support orthogonal to the port plane): p(n >= 1) = 0, no posterior
        Psil = np.zeros((4, 4))
        Psil[1, 1] = Psil[3, 3] = 1.0
        musil = np.array([0.0, 0.7, 0.0, -0.4])
        post, pn = mixture_count_update([(1.0, musil, Psil)], np.array([1.0, 0.0]), 0.3, 1)
        self.assertIsNone(post)
        self.assertEqual(pn, 0.0)

    def test_zeta_zero_retained_field_differs_from_pre_tap_posterior(self) -> None:
        s1 = engine_system(1)
        s1.set_gaussian_state(np.zeros(1), np.diag([2.0, 1.0]))
        r = s1.passive_port_observe(np.array([1.0]), y_obs=0.8, zeta=0.0)
        self.assertGreater(r["predictive_var"], 0.5)  # the reading was informative about the pre-tap field
        self.assertLess(float(np.max(np.abs(s1.P_cl))), 1e-15)  # but the retained port mode is vacuum
        self.assertLess(abs(s1.mean[0]), 1e-15)

    def test_polynomial_factor_lives_on_transported_observation_rank(self) -> None:
        # Same port, evolution in between: the rows H, H U_r, H U_r^2 span more than 2 dimensions.
        rng = np.random.default_rng(17)
        Z = rng.normal(size=(2, 2)) + 1j * rng.normal(size=(2, 2))
        U, _ = np.linalg.qr(Z)
        Ur = real_rep(U)
        H = port_rows(np.array([1.0, 0.0]), 0.4)
        rows = np.vstack([H, H @ Ur, H @ Ur @ Ur])
        self.assertEqual(np.linalg.matrix_rank(np.vstack([H, H])), 2)  # no evolution: rank 2
        self.assertEqual(np.linalg.matrix_rank(rows), 4)  # one physical port, rank 2n = 4

    # -- Native-port accessibility for the cubic witness --
    def test_native_port_triple_product_is_chi_times_permanent(self) -> None:
        sys = engine_system(3)
        if sys.rank != 3:
            self.skipTest("3-cell layout not full rank")
        zeta, a = 0.5, self.a
        ports = [sys.native_port(j) for j in range(3)]
        def readings(alpha):
            sys.set_gaussian_state(np.asarray(alpha, dtype=complex), np.zeros((6, 6)))
            out = []
            for b in ports:  # P = 0: no update, only the taps T_e act
                out.append(sys.predict_port_reading(b, zeta)["y_pred"])
                sys.passive_port_observe(b, y_obs=0.0, zeta=zeta)
            return np.array(out)
        M = np.column_stack([readings(a * np.eye(3)[i]) for i in range(3)])
        perm = (M[0, 0] * M[1, 1] * M[2, 2] + M[0, 0] * M[1, 2] * M[2, 1] + M[0, 1] * M[1, 0] * M[2, 2]
                + M[0, 1] * M[1, 2] * M[2, 0] + M[0, 2] * M[1, 0] * M[2, 1] + M[0, 2] * M[1, 1] * M[2, 0])
        for chi in (1, -1):
            ys = [readings(x) for x in parity_mixture(chi, a)]
            for x, yv in zip(parity_mixture(chi, a), ys):
                self.assertLess(float(np.max(np.abs(yv - M @ (x / a)))), 1e-12)  # readings linear in x
            self.assertAlmostEqual(float(np.mean([np.prod(yv) for yv in ys])), chi * perm, places=12)
        self.assertGreater(abs(perm), 1e-3)  # accessible on this layout


if __name__ == "__main__":
    unittest.main()
