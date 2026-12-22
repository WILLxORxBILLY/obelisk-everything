"""Negative mode and its two-port spectral weight for the fixed alpha=0 cone."""
from math import pi, sqrt

import numpy as np
from scipy.integrate import quad
from scipy.optimize import brentq
from scipy.sparse.linalg import spsolve
from scipy.special import ive

from run import BARY, CELLS, COMBINATIONS, OMEGA, assemble, mesh, patch_spectra


def defect(n, energy, *, with_ports=False):
    """Evaluate the Weyl function for unit tip charge, optionally retaining the mode."""
    kappa = sqrt(-energy)
    nodes, r, h, vol, _, regular, _, base, bg, g = assemble(n, kappa)
    v = spsolve(regular, base)
    M = -kappa / OMEGA + bg + 2*pi*(base @ v)
    if not with_ports:
        return M

    _, triangles = mesh(n)
    v_at_quadrature = v[triangles] @ BARY.T
    field = g + v_at_quadrature
    # Integrate g^2 in spherical coordinates. Its volume Jacobian cancels
    # the singularity; the flat base cuts a ray at rho=1/cos(theta).
    angular_integral, _ = quad(lambda mu: -np.expm1(-2*kappa/mu), 1/sqrt(2), 1)
    g_norm_sq = pi * angular_integral / (kappa * OMEGA**2)
    norm_sq = g_norm_sq + 2*pi*np.sum(vol * v_at_quadrature * (2*g + v_at_quadrature))
    args, envelopes, norms = patch_spectra(r, h, vol)
    overlaps = np.array([2*pi*np.sum(vol * e * ive(0, a) * field)/z
                         for e, a, z in zip(envelopes, args, norms)])
    point_M = -kappa / OMEGA + v[np.argmax(nodes[:, 1])]
    return M, point_M, norm_sq, overlaps / sqrt(norm_sq)


def measure(n):
    # Negative energies lie in the resolvent set of the regular Neumann operator.
    left, right = -2., -.5
    signs = [defect(n, e) for e in (left, right)]
    assert signs[0] < 0 < signs[1]
    energy = brentq(lambda e: defect(n, e), left, right, xtol=2e-12)
    M, point_M, norm_sq, amplitudes = defect(n, energy, with_ports=True)
    assert abs(M) < 1e-9 and abs(point_M) < 1e-3
    # Green's identity gives M'(E)=||G_E||^2 independently of the port integrals.
    step = 1e-4
    slope = (defect(n, energy+step)-defect(n, energy-step))/(2*step)
    np.testing.assert_allclose(norm_sq, slope, rtol=1e-4)
    print(f'n={n} E={energy:.10f} M={M:.3e} nodal_M={point_M:.3e} '
          f'norm_sq={norm_sq:.10f} slope={slope:.10f} '
          f'bracket_M=({signs[0]:.8f}, {signs[1]:.8f})')
    for i, name in enumerate(CELLS):
        pair = amplitudes[2*i:2*i+2]
        matrix = np.outer(pair, pair)
        mean, diff = COMBINATIONS.T @ pair
        weights = np.diag(COMBINATIONS.T @ matrix @ COMBINATIONS)
        np.testing.assert_allclose(weights, [mean**2, diff**2], atol=1e-14)
        if name == 'coincident':
            assert pair[0] == pair[1] and diff == weights[1] == 0
        print(f'  {name} a_r={pair[0]:.10f} a_v={pair[1]:.10f} '
              f'rr={matrix[0,0]:.10f} rv={matrix[0,1]:.10f} '
              f'vr={matrix[1,0]:.10f} vv={matrix[1,1]:.10f} '
              f'mean_weight={weights[0]:.10f} diff_amplitude={diff:.10f} '
              f'diff_weight={weights[1]:.10f}')


if __name__ == '__main__':
    for resolution in (32, 64, 128, 256):
        measure(resolution)
