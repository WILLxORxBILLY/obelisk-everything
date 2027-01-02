"""Two-setpoint resolvent on the unit cone. Run with NumPy and SciPy."""
from math import pi, sqrt
import numpy as np
from scipy.sparse import bmat, coo_matrix, csc_matrix
from scipy.sparse.linalg import splu
from scipy.special import ive

OMEGA = 2 * pi * (1 - 1 / sqrt(2))
KAPPA = 2.0  # z = -4
WIDTH = 0.1
ALPHAS = (0.0, 1.0)
# Cell coordinates are (radius, height); all four ports are constructed at theta=0.
CELLS = {"separated": (.75, .5), "coincident": (.5, .5)}
COMBINATIONS = np.array([[.5, 1.], [.5, -1.]])  # columns: mean and difference


def setpoints(r, h):
    return [(1-h, h), (r, 1-r)]


BARY = (np.ones((3, 3)) + 3*np.eye(3))/6


def mesh(n):
    # Meridional triangle in physical (r,h), including base and axis.
    nodes = [(i, j) for j in range(n + 1) for i in range(n + 1 - j)]
    idx = {point: k for k, point in enumerate(nodes)}
    triangles = []
    for j in range(n):
        for i in range(n - j):
            triangles.append([idx[i, j], idx[i+1, j], idx[i, j+1]])
            if i+j+2 <= n:
                triangles.append([idx[i+1, j], idx[i+1, j+1], idx[i, j+1]])
    return np.array(nodes)/n, np.array(triangles)


def assemble(n, kappa=KAPPA):
    nodes, tri = mesh(n)
    corners = nodes[tri]
    edges = corners[:, 1:] - corners[:, :1]
    grads = np.linalg.inv(edges) @ np.array([[-1., 1., 0.], [-1., 0., 1.]])
    area = .5 / n**2
    # Symmetric degree-two triangle quadrature. Nodes are strictly off-axis.
    r, h = np.moveaxis(BARY @ corners, -1, 0)
    vol = area * r / 3
    stiff = vol.sum(axis=1)[:, None, None] * (grads.transpose(0, 2, 1) @ grads)
    def matrix(local):
        shape = local.shape
        rows = np.broadcast_to(tri[:, :, None], shape).ravel()
        cols = np.broadcast_to(tri[:, None, :], shape).ravel()
        return coo_matrix((local.ravel(), (rows, cols)), shape=(len(nodes),)*2).tocsc()
    def mass(weight):
        return BARY.T @ (weight[:, :, None] * BARY)
    def load(samples):
        return np.bincount(tri.ravel(), weights=((samples*vol) @ BARY).ravel(),
                           minlength=len(nodes))
    regular = matrix(stiff + kappa**2 * mass(vol))
    angular = matrix(mass(vol/r**2))
    # g is the singular Yukawa function, v corrects its base flux.
    # Base load excludes the angular factor 2*pi throughout the weak solve.
    left = np.flatnonzero(nodes[:, 1] == 0)[:-1]
    xi, weights = np.polynomial.legendre.leggauss(8)
    t = (xi+1)/2
    base_r = nodes[left, 0, None] + t/n
    base_rho = np.hypot(1, base_r)
    base_g = np.exp(-kappa*base_rho)/(OMEGA*base_rho)
    flux = base_g*(kappa*base_rho+1)/base_rho**2
    weighted_flux = flux*base_r*weights/(2*n)
    base = np.zeros(len(nodes))
    base[left] += weighted_flux @ (1-t)
    base[left+1] += weighted_flux @ t
    base_g_load = 2*pi*np.sum(weighted_flux*base_g)
    rho = np.hypot(r, 1-h)
    g = np.exp(-kappa*rho)/(OMEGA*rho)
    return nodes, r, h, vol, load, regular, angular, base, base_g_load, g


def patch_spectra(r, h, vol):
    # Gaussian translated to each setpoint, restricted to I and normalized in dV.
    # ive gives the exact Fourier coefficients after cancelling the large exponential.
    anchors = [anchor for cell in CELLS.values() for anchor in setpoints(*cell)]
    args = [r*s/WIDTH**2 for s, _ in anchors]
    env = [np.exp(-((r-s)**2+(h-height)**2)/(2*WIDTH**2)) for s, height in anchors]
    norm = [2*pi*np.sum(vol*e*ive(0, a)) for e, a in zip(env, args)]
    return args, env, norm


def calculate(n, modes):
    nodes, r, h, vol, load, regular, angular, base, bg, g = assemble(n)
    args, env, norm = patch_spectra(r, h, vol)
    F = np.zeros((len(norm), len(norm)))
    direct = {}
    for m in range(modes+1):
        coeff = [e*ive(m, a)/v for e, a, v in zip(env, args, norm)]
        rhs = np.column_stack([load(f) for f in coeff])
        np.testing.assert_array_equal(rhs[:, 2], rhs[:, 3])  # independently formed control loads
        # Fourier coefficients use complex exponentials. +/-m are conjugate.
        if m == 0:
            solver = splu(regular)
            fields = solver.solve(rhs)
            v = solver.solve(base)
            M = -KAPPA/OMEGA + bg + 2*pi*(base @ v)
            singular_load = 2*pi*np.array([np.sum(vol*f*g) for f in coeff])
            overlap = singular_load + 2*pi*rhs.T @ v
            apex = np.argmax(nodes[:, 1])
            M_point = -KAPPA/OMEGA + v[apex]
            F_axis = 2*pi*(rhs.T @ fields)
            F += F_axis
            # Independent solve with singular coefficient retained as an unknown.
            boundary = csc_matrix((-2*pi*base)[:, None])
            extended_rhs = np.vstack((2*pi*rhs, singular_load))
            for alpha in ALPHAS:
                corner = csc_matrix([[alpha + KAPPA/OMEGA - bg]])
                operator = bmat([[2*pi*regular, boundary], [boundary.T, corner]], format="csc")
                solution = splu(operator).solve(extended_rhs)
                direct[alpha] = extended_rhs.T @ solution
        else:
            keep = nodes[:, 0] > 0  # regular nonzero harmonics vanish on axis
            op = (regular + m**2*angular)[keep][:, keep].tocsc()
            fields = splu(op).solve(rhs[keep])
            F += 4*pi*(rhs[keep].T @ fields)
    for alpha in ALPHAS:
        np.testing.assert_allclose(direct[alpha] + (F-F_axis),
                                   F + np.outer(overlap, overlap)/(alpha-M), atol=1e-10, rtol=1e-10)
    return M, M_point, overlap, F


def checks_and_report(n, modes):
    M, M_point, overlaps, F = calculate(n, modes)
    assert M < min(ALPHAS)
    assert np.allclose(F, F.T) and np.linalg.eigvalsh(F[:2, :2]).min() > 0
    print(f'n={n}, Fourier cutoff={modes}, M={M:.10f}, direct apex M={M_point:.10f}')
    assert abs(M - M_point) < 0.001
    for index, name in enumerate(CELLS):
        pair = slice(2*index, 2*index+2)
        single = overlaps[pair]
        block = F[pair, pair]
        g = COMBINATIONS.T @ single
        print(f'  {name}: g_r={single[0]:.10f}, g_v={single[1]:.10f}, '
              f'g_mean={g[0]:.10f}, g_diff={g[1]:.10f}')
        for alpha in ALPHAS:
            R = block + np.outer(single, single)/(alpha-M)
            readings = np.diag(COMBINATIONS.T @ R @ COMBINATIONS)
            independent = np.diag(COMBINATIONS.T @ block @ COMBINATIONS) + g**2/(alpha-M)
            np.testing.assert_allclose(readings, independent, rtol=1e-12)
            if name == 'coincident':
                assert readings[1] == g[1] == 0
            radial = R[0, 0]
            vertical = R[1, 1]
            print(f'    alpha={alpha:.0f} radial={radial:.10f} vertical={vertical:.10f} '
                  f'mean={readings[0]:.10f} diff={readings[1]:.10f}')


if __name__ == '__main__':
    for resolution, modes in [(32, 20), (64, 28), (128, 36), (256, 44)]:
        checks_and_report(resolution, modes)
