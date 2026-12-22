"""The Bloch half-ball reading: numeric support for bloch-half-ball.md. Standard library only.

The (r, D) algebra is in Obelisk/Bridges/BlochHalfBall.lean. This script checks what Lean core cannot
integrate, and does not assume what it tests:

1. Jacobian. The reading n -> (r, theta, h) = (|n|, atan2(n_y, n_x), 1 - |n_z|) has unit Jacobian
   against the cylindrical volume r dr dtheta dh, on both open hemispheres off the polar axis.
2. Hilbert-Schmidt states. Density matrices rho = G G^dagger / tr(G G^dagger), with G a 2x2 complex
   Ginibre matrix, follow the Hilbert-Schmidt measure. Their Bloch vectors, read from the matrix
   entries, give E[r] = 3/4 and E[r^2] = 3/5, the uniform-cell values. A rotation-invariant control
   with r uniform must FAIL the E[r] test. The means of D/r and -log(D/r) are 1/2 and 1 for both
   laws: they cannot tell rotation-invariant laws apart, and the script checks that too.
3. Ledger. From each sampled matrix, the entropies of rho (from its trace and determinant) and of its
   dephasing (from its diagonal) give kept 1 - S(Delta rho), lost S(Delta rho) - S(rho) and absent
   S(rho). The lost part is nonnegative, and all three agree with the cell's f(D), f(r) - f(D) and
   1 - f(r), with f(s) = 1 - h2((1 + s)/2) and (r, D) read from the cell.

Run from the v5 root: python3 reviews/research-frontiers/bloch_half_ball.py
"""
import math
import random


def reading(nx, ny, nz):
    """Bloch vector -> cell coordinates (r, theta, h)."""
    return math.sqrt(nx * nx + ny * ny + nz * nz), math.atan2(ny, nx), 1.0 - abs(nz)


def jacobian_ratio(rho, pol, azi, eps=1e-6):
    """|det d(r, theta, h)/d(rho, pol, azi)| times the cylindrical density r over the ball density."""
    def f(a, b, c):
        return reading(a * math.sin(b) * math.cos(c), a * math.sin(b) * math.sin(c), a * math.cos(b))
    x0 = (rho, pol, azi)
    cols = []
    for i in range(3):
        xp, xm = list(x0), list(x0)
        xp[i] += eps
        xm[i] -= eps
        fp, fm = f(*xp), f(*xm)
        cols.append([(fp[k] - fm[k]) / (2 * eps) for k in range(3)])
    m = [[cols[j][i] for j in range(3)] for i in range(3)]
    det = (m[0][0] * (m[1][1] * m[2][2] - m[1][2] * m[2][1])
           - m[0][1] * (m[1][0] * m[2][2] - m[1][2] * m[2][0])
           + m[0][2] * (m[1][0] * m[2][1] - m[1][1] * m[2][0]))
    return abs(det) * rho / (rho * rho * math.sin(pol))


def entropy(p):
    """Shannon entropy in bits of the two-outcome distribution (p, 1 - p)."""
    return 0.0 if p <= 0 or p >= 1 else -(p * math.log2(p) + (1 - p) * math.log2(1 - p))


def f(s):
    return 1 - entropy((1 + s) / 2)


def hilbert_schmidt_state(rng):
    """Return (rho00, rho11, rho01) of G G^dagger / tr, G a 2x2 complex Ginibre matrix."""
    g = [[complex(rng.gauss(0, 1), rng.gauss(0, 1)) for _ in range(2)] for _ in range(2)]
    w00 = sum(abs(g[0][k]) ** 2 for k in range(2))
    w11 = sum(abs(g[1][k]) ** 2 for k in range(2))
    w01 = sum(g[0][k] * g[1][k].conjugate() for k in range(2))
    t = w00 + w11
    return w00 / t, w11 / t, w01 / t


def summary(vectors):
    rs, ratios = [], []
    for nx, ny, nz in vectors:
        r, _, h = reading(nx, ny, nz)
        rs.append(r)
        ratios.append((1 - h) / r)
    n = len(rs)
    return (sum(rs) / n, sum(r * r for r in rs) / n, sum(ratios) / n,
            sum(-math.log(u) for u in ratios) / n)


def main():
    rng = random.Random(7)

    # 1. Unit Jacobian on both hemispheres, away from the axis and the atan2 cut.
    worst_j = 0.0
    for _ in range(2000):
        rho, azi = rng.uniform(0.05, 1), rng.uniform(-3, 3)
        for pol in (rng.uniform(0.05, 1.5), rng.uniform(1.65, 3.09)):
            worst_j = max(worst_j, abs(jacobian_ratio(rho, pol, azi) - 1))
    assert worst_j < 1e-6, worst_j

    # 2 and 3. Hilbert-Schmidt states from Ginibre matrices; the ledger from each matrix.
    n, vectors, worst_ledger, min_lost = 200000, [], 0.0, 1.0
    for _ in range(n):
        a, d, b = hilbert_schmidt_state(rng)
        nx, ny, nz = 2 * b.real, -2 * b.imag, a - d          # rho = (I + n.sigma) / 2
        if nz == 0:
            continue
        vectors.append((nx, ny, nz))
        det = a * d - abs(b) ** 2
        lam = (1 + math.sqrt(max(0.0, 1 - 4 * det))) / 2    # larger eigenvalue, trace 1
        s_rho, s_deph = entropy(lam), entropy(a)
        kept, lost, absent = 1 - s_deph, s_deph - s_rho, s_rho
        min_lost = min(min_lost, lost)
        r, _, h = reading(nx, ny, nz)
        D = 1 - h
        assert 0 <= h < 1 and D <= r <= 1 + 1e-12, (r, h)
        worst_ledger = max(worst_ledger, abs(kept - f(D)), abs(lost - (f(r) - f(D))), abs(absent - (1 - f(r))))
    assert min_lost > -1e-12, min_lost
    assert worst_ledger < 1e-9, worst_ledger
    mean_r, mean_r2, mean_u, mean_l = summary(vectors)
    assert abs(mean_r - 0.75) < 3e-3 and abs(mean_r2 - 0.6) < 4e-3, (mean_r, mean_r2)
    assert abs(mean_u - 0.5) < 5e-3 and abs(mean_l - 1) < 1e-2, (mean_u, mean_l)

    # Control: rotation-invariant, r uniform on [0, 1]. Same hat-box statistics, wrong radial law.
    control = []
    while len(control) < n:
        x, y, z = (rng.gauss(0, 1) for _ in range(3))
        q = math.sqrt(x * x + y * y + z * z)
        r = rng.random()
        if q == 0 or z == 0 or r == 0:
            continue
        control.append((r * x / q, r * y / q, r * z / q))
    c_r, c_r2, c_u, c_l = summary(control)
    assert abs(c_r - 0.75) > 0.1, "the radial test failed to reject the uniform-r control"
    assert abs(c_u - 0.5) < 5e-3 and abs(c_l - 1) < 1e-2, (c_u, c_l)

    print(f"max |J - 1| = {worst_j:.1e}")
    print(f"Hilbert-Schmidt: E[r] = {mean_r:.4f} (3/4), E[r^2] = {mean_r2:.4f} (3/5), "
          f"E[D/r] = {mean_u:.4f}, E[-log(D/r)] = {mean_l:.4f}")
    print(f"uniform-r control: E[r] = {c_r:.4f} (rejected), E[D/r] = {c_u:.4f}, E[-log(D/r)] = {c_l:.4f}")
    print(f"ledger from the matrices matches the cell within {worst_ledger:.1e}; smallest lost part {min_lost:.2e}")
    print("PASS bloch half-ball")


if __name__ == "__main__":
    main()
