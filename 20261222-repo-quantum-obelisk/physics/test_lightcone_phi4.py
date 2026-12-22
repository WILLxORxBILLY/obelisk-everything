import numpy as np
import pytest

from lightcone_phi4 import gaussian_goursat, scheme_residual, solve, stress_energy_residual


def run(h):
    bv, bu = gaussian_goursat(h)
    return solve(bv, bu, h, h)


def test_discrete_equation_solved_to_roundoff():
    phi = run(0.05)
    assert scheme_residual(phi, 0.05, 0.05) < 1e-9


def test_matches_cell_by_cell_scalar_solve():
    from scipy.optimize import brentq

    h, m2, lam = 0.1, 1.0, 0.5
    bv, bu = gaussian_goursat(h, L=3.0)
    ref = np.zeros((len(bu), len(bv)))
    ref[0, :], ref[:, 0] = bv, bu
    c = 2 / h**2
    for i in range(len(bu) - 1):
        for j in range(len(bv) - 1):
            p00, p10, p01 = ref[i, j], ref[i + 1, j], ref[i, j + 1]
            f = lambda x: c * (x - p10 - p01 + p00) + m2 * (a := (p00 + p10 + p01 + x) / 4) + lam * a**3
            g = p10 + p01 - p00
            ref[i + 1, j + 1] = brentq(f, g - 1, g + 1, xtol=1e-15)
    assert np.abs(solve(bv, bu, h, h) - ref).max() < 1e-12


def test_second_order_convergence():
    vals = [run(h)[int(5 / h), int(5 / h)] for h in (0.1, 0.05, 0.025)]
    order = np.log2(abs(vals[0] - vals[1]) / abs(vals[1] - vals[2]))
    assert order == pytest.approx(2.0, abs=0.1)


def test_stress_energy_residual_is_truncation_error():
    r = [stress_energy_residual(run(h), h, h) for h in (0.05, 0.025)]
    assert r[0] / r[1] == pytest.approx(4.0, rel=0.05)


def test_corner_mismatch_rejected():
    with pytest.raises(ValueError):
        solve([1.0, 0.0], [0.0, 0.0], 0.1, 0.1)
