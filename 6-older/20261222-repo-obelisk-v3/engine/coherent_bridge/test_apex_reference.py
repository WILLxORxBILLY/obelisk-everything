"""Checks for apex_reference.py (theory/dynamics/apex-reference-extension.md). NumPy + SciPy.

Run: .venv/bin/python -m unittest engine.coherent_bridge.test_apex_reference
"""
from __future__ import annotations

import math
import unittest

try:
    import numpy as np
    import scipy.linalg as sl
    import scipy.optimize as so
    from numpy.polynomial import legendre as L
    from numpy.polynomial.legendre import leggauss

    from engine.coherent_bridge.apex_reference import (OMEGA_45, apex_channel, axisymmetric_parts, axisymmetric_spectrum,
                                                       extended_operators, lifted_projector, singular_distance,
                                                       validated_spectrum,
                                                       renormalized_energy, sector_quadrature, singular_mode)
    from engine.coherent_bridge.obelisk_system import ObeliskSystem
    from engine.coherent_bridge.smooth_profiles import cone_quadrature, profile_and_gradient, smooth_ring
    HAVE = True
except ImportError:  # pragma: no cover
    HAVE = False


# ----------------------------------------------------------------------------- 1. deficiency count at the apex


def _cap_neumann(m: int, beta: float, n: int = 600) -> np.ndarray:
    """Lowest eigenvalues of -(1/s)(s u')' + m^2/s^2 u on the cap [0, beta], Neumann at beta (finite volumes)."""
    x = np.linspace(0.0, beta, n + 1)
    h = x[1] - x[0]
    xc = 0.5 * (x[1:] + x[:-1])
    sf = np.sin(x)
    main = np.zeros(n)
    off = np.zeros(n - 1)
    for i in range(n - 1):
        c = sf[i + 1] / h
        main[i] += c
        main[i + 1] += c
        off[i] = -c
    K = np.diag(main) + np.diag(off, 1) + np.diag(off, -1) + np.diag(m * m / np.sin(xc) * h)
    M = np.diag(np.sin(xc) * h)
    return sl.eigh(K, M, eigvals_only=True, subset_by_index=[0, 2])


def _test_apex_deficiency_is_exactly_one():
    """3D conical point: a cap mode is limit-circle iff its eigenvalue < 3/4. Only the constant mode qualifies.

    Exact at 45 degrees: P_2^1(cos t) ~ sin 2t has derivative 2 cos 2t = 0 at t = pi/4, eigenvalue 2*3 = 6.
    """
    beta = math.pi / 4
    assert abs(_cap_neumann(0, beta)[0]) < 1e-8
    assert abs(_cap_neumann(1, beta)[0] - 6.0) < 1e-3
    second = min(_cap_neumann(0, beta)[1], _cap_neumann(1, beta)[0], _cap_neumann(2, beta)[0])
    assert second > 0.75


# ----------------------------------------------------------------------------- 2. exact s-wave check on the sector


def _sector_galerkin(alpha: float, n_poly: int = 16, r1: float = 0.0, r0: float = 1.0):
    """s-wave of the 45-degree cone's sector rho < 1, Neumann on the cone and on rho = 1; basis Legendre + g."""
    x, w = leggauss(500)
    rho, w = 0.5 * (x + 1.0), 0.5 * w
    g, dg, f = singular_mode(rho, r1, r0)
    P = [L.legval(2 * rho - 1, np.eye(n_poly)[k]) for k in range(n_poly)]
    dP = [2 * L.legval(2 * rho - 1, L.legder(np.eye(n_poly)[k])) for k in range(n_poly)]
    n = n_poly + 1
    M, K = np.zeros((n, n)), np.zeros((n, n))
    B = P + [g]
    for i in range(n):
        for j in range(n):
            M[i, j] = OMEGA_45 * np.sum(w * B[i] * B[j] * rho ** 2)
            if i < n_poly and j < n_poly:
                K[i, j] = OMEGA_45 * np.sum(w * dP[i] * dP[j] * rho ** 2)
    for i in range(n_poly):
        K[i, -1] = K[-1, i] = OMEGA_45 * np.sum(w * P[i] * f * rho ** 2)
    K[-1, -1] = renormalized_energy(r1, r0) + alpha
    return sl.eigh(K, M, eigvals_only=True)


def _sector_exact(alpha: float):
    """Roots of the exact s-wave problem: psi = f(k rho + delta)/rho, p = alpha q, psi'(1) = 0."""
    a = alpha * OMEGA_45
    pos = lambda k: math.sin(k + math.atan2(k, a)) - k * math.cos(k + math.atan2(k, a))  # noqa: E731
    ks = np.linspace(1e-4, 14.0, 140001)
    v = np.array([pos(k) for k in ks])
    out = [so.brentq(pos, ks[i], ks[i + 1]) ** 2 for i in np.where(v[:-1] * v[1:] < 0)[0]]

    def neg(kp):
        c = a / kp
        if abs(c) > 1:
            d = math.atanh(1 / c)
            return kp * math.cosh(kp + d) - math.sinh(kp + d)
        d = math.atanh(c)
        return kp * math.sinh(kp + d) - math.cosh(kp + d)

    ks = np.linspace(1e-4, 20.0, 200001)
    v = np.array([neg(k) for k in ks])
    for i in np.where(v[:-1] * v[1:] < 0)[0]:
        if abs(abs(a / ks[i]) - 1) > 1e-3:
            out.append(-so.brentq(neg, ks[i], ks[i + 1]) ** 2)
    return sorted(out)


def _test_closed_form_matches_exact_extension():
    for alpha in (-2.0, -0.5, 0.0, 0.3, 1.0):
        num = _sector_galerkin(alpha)[:4]
        ex = _sector_exact(alpha)[:4]
        assert np.allclose(num, ex, rtol=1e-6, atol=1e-6), (alpha, num, ex)
        assert ex[0] < 0.0 < ex[1]  # exactly one negative eigenvalue (the A-mode) for finite alpha


def _test_flux_identity_and_kappa():
    """int f_g dV = -1 exactly (flux of g through the apex), on the actual cone sector."""
    pts, wts, rho = sector_quadrature()
    _, _, f = singular_mode(rho)
    assert abs(float(np.sum(wts * f)) + 1.0) < 1e-10
    assert math.isfinite(renormalized_energy())


# ----------------------------------------------------------------------------- 3. the actual engine construction


_RING = None


def ring_system():
    global _RING
    if _RING is not None:
        return _RING
    cells = []
    for a, b, o in [(0.92, 0.80, 0.0), (0.80, 0.55, 0.5), (0.60, 0.30, 0.0), (0.40, 0.15, 0.5)]:
        cells += smooth_ring(a, b, 8, offset=o * 2 * math.pi / 8)
    S = ObeliskSystem("A: declared test reference", cells, placement_source="declared")
    _RING = (S, apex_channel(S))
    return _RING


def _invariant_split(X, n_cells):
    P = np.zeros((n_cells + 1, n_cells + 1))
    for i in range(n_cells):
        r = i // 8
        P[r * 8 + (i % 8 + 1) % 8, i] = 1.0
    P[n_cells, n_cells] = 1.0
    V = X["V"]
    P = P[: V.shape[0], : V.shape[0]]
    avg = sum(np.linalg.matrix_power(P, k) for k in range(8)) / 8.0
    inv = np.array([np.linalg.norm(avg @ V[:, j]) / np.linalg.norm(V[:, j]) for j in range(V.shape[1])]) > 0.5
    return X["E"][inv], X["E"][~inv]


def _test_only_rotation_invariant_sector_feels_A():
    """R-007: A carries no angular label. Every non-invariant energy is identical for all alpha."""
    S, ch = ring_system()
    _, ref = _invariant_split(extended_operators(S, None), S.n_cells)
    lows = []
    for alpha in (-2.0, -0.5, 0.5, 2.0):
        inv, non = _invariant_split(extended_operators(S, alpha, ch), S.n_cells)
        assert np.allclose(non, ref, atol=1e-8)
        lows.append(inv[0])
    assert all(x < y for x, y in zip(lows, lows[1:]))  # monotone in alpha


def _test_full_cone_exactly_one_negative_mode():
    """X4 on the full cone (resolved axisymmetric basis with the constant, no cells)."""
    alphas = [-5.0, -2.0, 0.0, 5.0, 50.0, 1000.0]
    out, fried = axisymmetric_spectrum(alphas, N=14)
    assert abs(fried[0]) < 1e-8 and fried[1] > 0  # Friedrichs: constant at 0, nothing negative
    lows = [out[a][0] for a in alphas]
    for a in alphas:
        assert int(np.sum(out[a] < -1e-9)) == 1, a
    assert all(x < y < 0 for x, y in zip(lows, lows[1:]))


def _test_alpha_is_intrinsic_not_a_cutoff_artifact():
    """Measured finite-resolution agreement: at N = 14 the two tested cutoffs give the same lowest energies to
    2e-3 (relative). The continuum statement (the cutoff does not enter H_alpha) is analytic, theory note X3."""
    o1, _ = axisymmetric_spectrum([-2.0, 0.0, 50.0], N=14, r1=0.45, r0=0.9)
    o2, _ = axisymmetric_spectrum([-2.0, 0.0, 50.0], N=14, r1=0.2, r0=0.6)
    for a in (-2.0, 0.0, 50.0):
        assert abs(o1[a][0] - o2[a][0]) < 2e-3 * abs(o1[a][0]), a


def _test_asymptotics():
    """alpha -> -inf: apex-bound, E_A ~ -(alpha Omega)^2 (free 3D point interaction in the cap's solid angle).
    alpha -> +inf: E_A ~ -1/(alpha vol I) = -3/(pi alpha) (first-order coupling to the constant)."""
    out, _ = axisymmetric_spectrum([-5.0, 1000.0], N=14)
    assert abs(out[-5.0][0] / (-(5.0 * OMEGA_45) ** 2) - 1.0) < 5e-3
    assert abs(out[1000.0][0] * 1000.0 / (-3.0 / math.pi) - 1.0) < 1e-2


def _test_cell_span_is_a_ritz_bound_and_engagement_deepens():
    """On the actual cells + constant + apex mode: one negative Ritz value, never below the resolved value
    (min-max), and a deeper A (more negative alpha) engages the near-apex ring more."""
    S, ch = ring_system()
    ref, _ = axisymmetric_spectrum([-5.0, -2.0], N=14)
    shares = []
    for a in (-2.0, -5.0):
        X = extended_operators(S, a, ch, include_constant=True)
        assert X["n_negative"] == 1
        assert X["E_A_ritz"] >= ref[a][0] - 1e-6
        e = X["engagement"]
        shares.append(e[:8].sum() / e.sum())
    assert shares[1] > shares[0]
    # without the constant the lowest Ritz value may stay positive: then no A-mode is reported
    assert "A_mode" not in extended_operators(S, 10.0, ch)


def _test_indefinite_gram_is_rejected():
    """A materially indefinite 'Gram' matrix must raise, not be silently rank-truncated."""
    try:
        validated_spectrum(np.array([[1.0, 1.1], [1.1, 1.0]]), np.eye(2))
    except ValueError:
        return
    raise AssertionError("indefinite Gram matrix was accepted")


def _test_stale_channel_is_rejected():
    S, ch = ring_system()
    T = ObeliskSystem("A: declared test reference", list(S.cells[:-1]), placement_source="declared")
    try:
        extended_operators(T, -2.0, ch)
    except ValueError:
        return
    raise AssertionError("an ApexChannel built for another layout was accepted")


def _test_schur_identity_and_divergent_imitation_norm():
    """||v||^2 = (G_ext^-1)_gg = 1/s with s = ||g - P_reg g||^2, and s -> 0 under refinement: an ordinary operator
    imitating a fixed alpha shift needs norm |d alpha| / s, which grows without bound."""
    dists = []
    for N in (2, 6, 10, 14):
        M, _, Mg, _, gg, _ = axisymmetric_parts(N)
        n = len(Mg)
        Ge = np.block([[M, Mg[:, None]], [Mg[None, :], np.array([[gg]])]])
        s = singular_distance(Ge, n)
        if N <= 6:  # cond(M) ~ 1e16 beyond this: the identity is exact, the inverse is not
            assert abs(s * np.linalg.inv(Ge)[n, n] - 1.0) < 1e-4
        dists.append(s)
    assert all(x > y > 0 for x, y in zip(dists, dists[1:]))
    assert dists[0] / dists[-1] > 10.0


def _test_bounded_native_operator_has_apex_entries():
    """The projector onto the constant field is bounded (norm 1) and leaves alpha alone, yet its weak matrix has
    a nonzero apex row, so 'freeze the apex row' cannot be the invariance rule."""
    M, _, Mg, _, gg, _ = axisymmetric_parts(6)
    n = len(Mg)
    Ge = np.block([[M, Mg[:, None]], [Mg[None, :], np.array([[gg]])]])
    P = lifted_projector(Ge, 0)  # basis function 0 is the constant
    vol = M[0, 0]
    assert abs(P[n, n] - Mg[0] ** 2 / vol) < 1e-12 and P[n, n] > 0.01


def _test_full_cone_resolution():
    """Ritz estimates of E_A(-2) move by < 5e-3 between N = 18 and 22 and decrease (upper bounds)."""
    e18 = axisymmetric_spectrum([-2.0], N=18)[0][-2.0][0]
    e22 = axisymmetric_spectrum([-2.0], N=22)[0][-2.0][0]
    assert e22 <= e18 + 1e-9 and abs(e22 - e18) < 5e-3


@unittest.skipUnless(HAVE, "NumPy and SciPy required")
class ApexReferenceTests(unittest.TestCase):
    def test_apex_deficiency_is_exactly_one(self):
        _test_apex_deficiency_is_exactly_one()

    def test_closed_form_matches_exact_extension(self):
        _test_closed_form_matches_exact_extension()

    def test_flux_identity_and_kappa(self):
        _test_flux_identity_and_kappa()

    def test_only_rotation_invariant_sector_feels_A(self):
        _test_only_rotation_invariant_sector_feels_A()

    def test_full_cone_exactly_one_negative_mode(self):
        _test_full_cone_exactly_one_negative_mode()

    def test_alpha_is_intrinsic_not_a_cutoff_artifact(self):
        _test_alpha_is_intrinsic_not_a_cutoff_artifact()

    def test_asymptotics(self):
        _test_asymptotics()

    def test_cell_span_is_a_ritz_bound_and_engagement_deepens(self):
        _test_cell_span_is_a_ritz_bound_and_engagement_deepens()

    def test_indefinite_gram_is_rejected(self):
        _test_indefinite_gram_is_rejected()

    def test_stale_channel_is_rejected(self):
        _test_stale_channel_is_rejected()

    def test_schur_identity_and_divergent_imitation_norm(self):
        _test_schur_identity_and_divergent_imitation_norm()

    def test_bounded_native_operator_has_apex_entries(self):
        _test_bounded_native_operator_has_apex_entries()

    def test_full_cone_resolution(self):
        _test_full_cone_resolution()


if __name__ == "__main__":
    unittest.main()
