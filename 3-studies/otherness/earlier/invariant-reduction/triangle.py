"""Numerical checks for exact three-label decoding with one phased edge.

Run from this directory:
/Users/will/Developer/obelisk-v2/lab/.venv-lab/bin/python -B triangle.py > triangle.log

All angles in code are radians. The displayed table uses degrees.
The samples check the pulse construction and inequalities. The proof of the
threshold uses every special-unitary equal-modulus matrix, not just this sample.
"""
import math
from math import asin, atan2, ceil, cos, degrees, pi, radians, remainder, sin, sqrt
import numpy as np


CHI = asin(1 / sqrt(3))
LAM = (5 / 2 - pi * sqrt(3) / 3) / (3 * sqrt(3) / 2 - pi / 3)
EPS = np.finfo(float).eps
TOL = 1e-10
N = 20000
SEED = 20261211
I = np.eye(3)
if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def err(x):
    return float(np.max(np.abs(x)))


def pulses(phi):
    """Return infinity for the real phases and guard exact integer ratios."""
    delta = abs(remainder(phi, pi))
    if delta == 0:
        return math.inf, 0.0
    near = round(CHI / delta)
    # For pi - CHI/j, forming the phase can perturb j*delta by O(j*ulp(pi)).
    if near > 0 and abs(near * delta - CHI) <= 8 * near * math.ulp(phi) + 8 * EPS:
        return near, delta
    return ceil(CHI / delta), delta


def rot(i, j, angle, phase=0.0):
    """One-based edge labels. Column vectors, rightmost gate acts first."""
    u = np.eye(3, dtype=complex)
    z = sin(angle) * np.exp(1j * phase)
    pair = [i - 1, j - 1]
    u[np.ix_(pair, pair)] = [[cos(angle), z], [-z.conjugate(), cos(angle)]]
    return u


def phased_word(phi, k):
    """k uses of edge 13. All real edge-13 rotations below use only 12, 23."""
    chi = CHI / k
    ratio = sin(chi) / sin(phi)
    assert abs(ratio) <= 1 + 16 * k * math.ulp(phi) / CHI + 16 * EPS
    t = asin(float(np.clip(ratio, -1, 1)))
    alpha = atan2(sin(t) * cos(phi), cos(t))
    swap = rot(1, 2, pi / 2)
    half = swap @ rot(2, 3, -alpha / 2) @ swap.T
    assert err(half - rot(1, 3, -alpha / 2)) < TOL
    pulse = half @ rot(1, 3, t, phi) @ half
    assert err(pulse - rot(1, 3, chi, pi / 2)) < TOL
    result = np.eye(3, dtype=complex)
    for _ in range(k):
        result = pulse @ result
    return rot(1, 2, pi / 4) @ result @ rot(2, 3, pi / 4)


def radius(u):
    """Two independent evaluations of the distance to the real subspace."""
    largest = np.linalg.svd(u.imag, compute_uv=False)[..., 0]
    r = np.arcsin(np.clip(largest, 0, 1))
    spectrum = np.linalg.eigvals(u.swapaxes(-1, -2) @ u)
    other = np.max(np.abs(np.angle(spectrum)), axis=-1) / 2
    # arcsin is ill-conditioned near one. Compare the sines there.
    assert err(largest - np.sin(other)) < TOL
    return r


def check_words():
    target = rot(1, 2, pi / 4) @ rot(1, 3, CHI, pi / 2) @ rot(2, 3, pi / 4)
    assert abs(radius(target) - CHI) < TOL
    assert err(np.sum(target**2) - 5 / 3) < TOL
    for phi in (0.0, pi, -pi, 2 * pi):
        assert math.isinf(pulses(phi)[0])
    print("Real phases 0, ±π, 2π excluded from the finite construction")
    print("     phi (deg)    delta (deg)     k     word error    old error   read error")
    samples = [(radians(d), k) for d, k in (
        (90, 1), (-90, 1), (60, 1), (36, 1), (35, 2), (20, 2),
        (-10, 4), (175, 8), (-179.9, 353), (180.01, 3527), (251, 1))]
    for j in (1, 2, 3, 7, 31, 127):
        samples.extend([(CHI / j, j), (-CHI / j, j), (pi - CHI / j, j)])
    samples += [(CHI / 7 - 1e-8, 8), (CHI / 7 + 1e-8, 7)]
    for phi, expected in samples:
        k, delta = pulses(phi)
        assert k == expected
        assert (k - 1) * delta < CHI <= k * delta + TOL
        unitary = phased_word(phi, k)
        assert err(unitary.conj().T @ unitary - I) < TOL
        assert abs(np.linalg.det(unitary) - 1) < TOL
        assert abs(radius(unitary) - CHI) < TOL
        # The columns of U* are the three preparations. A basis measurement
        # after U must read their labels with certainty.
        states = unitary.conj().T
        word = err(unitary - target)
        old = err(abs(states)**2 - 1 / 3)
        read = err(abs(unitary @ states)**2 - I)
        assert max(word, old, read) < TOL
        print(f"{degrees(phi):14.8f} {degrees(delta):14.8f} {k:5d} "
              f"   {word:10.2e}   {old:10.2e}   {read:10.2e}")
    print(f"{len(samples)} words passed, including both sides of the seven-pulse threshold")
    return target


def g(alpha):
    beta = pi / 6 - alpha / 2
    return np.cos(alpha) - LAM * np.sin(alpha) + 2 * (np.cos(beta) - LAM * np.sin(beta))


def tangent(alpha):
    return 5 / 2 - sqrt(3) * LAM / 2 + (LAM - sqrt(3)) / 2 * (alpha - pi / 3)


def check_lower(target):
    """Check the supporting line, permutation grouping and trace inequality."""
    grid = np.linspace(-pi / 3, pi, 20001)
    assert 0 < LAM < 1 / sqrt(3)
    assert np.max(g(grid) - tangent(grid)) < TOL
    assert err(g(grid[[10000, -1]]) - tangent(grid[[10000, -1]])) < TOL
    assert abs(2 * g(pi / 3) + g(pi) - 5) < TOL
    rng = np.random.default_rng(SEED)
    angles = rng.uniform(-pi, pi, (2, N, 3))
    angles[..., 2] = -angles[..., 0] - angles[..., 1]
    left, right = np.exp(1j * angles)
    indices = np.arange(3)
    fourier = np.exp(2j * pi * np.outer(indices, indices) / 3 + 1j * pi / 6) / sqrt(3)
    random = left[:, :, None] * fourier * right[:, None, :]
    assert err(np.linalg.det(random) - 1) < TOL
    assert err(abs(random)**2 - 1 / 3) < TOL
    radii = radius(random)
    assert np.min(radii) >= CHI - TOL
    # The even permutation j=i+e and odd permutation j=o-i intersect in
    # exactly one cell. Group the nine squared phases by these two labels.
    e, o = np.indices((3, 3))
    i = (2 * (o - e)) % 3
    j = (i + e) % 3
    array = np.angle(3 * random[:, i, j]**2)
    assert err(np.exp(1j * array.sum(2)) - np.exp(-1j * pi / 3)) < TOL
    assert err(np.exp(1j * array.sum(1)) - np.exp(1j * pi / 3)) < TOL
    flip = np.max(array.sum(2), axis=1) < 5 * pi / 3 - TOL
    array[flip] = -array[flip].transpose(0, 2, 1)
    chosen = np.argmax(array.sum(2), axis=1)
    alpha = array[np.arange(N), chosen]
    assert err(alpha.sum(1) - 5 * pi / 3) < TOL
    assert np.min(alpha) >= -pi / 3 - TOL
    cols = np.exp(1j * array).sum(1)
    assert np.max(cols.real - LAM * cols.imag - g(alpha)) < TOL
    assert np.max(g(alpha) - tangent(alpha)) < TOL
    assert err(tangent(alpha).sum(1) - 5) < TOL
    z = np.sum(random**2, axis=(1, 2))
    assert err(cols.sum(1) - 3 * np.where(flip, z.conj(), z)) < TOL
    bound = z.real - LAM * abs(z.imag)
    assert np.max(bound) <= 5 / 3 + TOL
    z0 = np.sum(target**2)
    assert abs(z0.real - LAM * abs(z0.imag) - 5 / 3) < TOL
    print(f"Supporting line passed at {len(grid)} grid points, including both contacts")
    print(f"{N} determinant-one Fourier rephasings passed, seed {SEED}")
    print(f"Smallest sampled radius {np.degrees(radii.min()):.8f} degrees")
    print(f"Largest sampled trace functional {bound.max():.10f}, sharp value {5/3:.10f}")


if __name__ == "__main__":
    print(f"NumPy {np.__version__}, tolerance {TOL:g}, chi* = {degrees(CHI):.10f} degrees")
    check_lower(check_words())
    print("All numerical checks passed.")

