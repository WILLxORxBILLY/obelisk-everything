"""Pure-stdlib checks for theory/dynamics/mediated-relations-and-reflection-memory.md.

Part 1 (mediated relations): the adaptive potential
    E(q1, q2, z) = (k0/2)(q1^2 + q2^2) - alpha tanh(z) q1 q2 + (z^2 - 1)^2 / 4
under unit-mobility gradient flow, the finite write condition
    eta = alpha a^2 sech^2(1) - 2/(3 sqrt 3) > 0, hold T > 1/eta,
return to (q1, q2) = (0, 0) with z settling at +1, and the cross-response sign flip
q2dot(0+) = alpha tanh(z) eps. Also the linear hidden-mediated stiffness correction
Sigma_hid = B H^-1 B^T, its sum rule, the returning-write response W(T), and exact Hankel ranks.

Part 2 (reflection memory): exact block involutions R^2 = I with expressed block Q and
hidden dimension rank(I - Q^2) (diagonalizable and non-diagonalizable Q), the lower bound on
random exact involutions, the write-return-read contrast (I - Q^2) x, the tolerance count m_eps,
the scale-dependent count m_eps(l) for Q_l = exp(-l L), and the Phi T_c = T_c Phi commutation.

These are numerical/exact checks of selected cases; they do not replace the hand proofs.
"""
from __future__ import annotations

import math
import random
import unittest
from fractions import Fraction

# ---------------------------------------------------------------------------
# Small exact / float matrix helpers (lists of lists)
# ---------------------------------------------------------------------------


def eye(n, one=Fraction(1)):
    zero = one - one
    return [[one if i == j else zero for j in range(n)] for i in range(n)]


def matmul(a, b):
    return [[sum(a[i][k] * b[k][j] for k in range(len(b))) for j in range(len(b[0]))] for i in range(len(a))]


def matvec(a, v):
    return [sum(a[i][k] * v[k] for k in range(len(v))) for i in range(len(a))]


def sub(a, b):
    return [[x - y for x, y in zip(ra, rb)] for ra, rb in zip(a, b)]


def transpose(a):
    return [list(col) for col in zip(*a)]


def rref(a):
    """Exact reduced row echelon form over Fractions; returns (matrix, pivot columns)."""
    m = [[Fraction(x) for x in row] for row in a]
    rows, cols = len(m), len(m[0]) if m else 0
    pivots = []
    r = 0
    for c in range(cols):
        p = next((i for i in range(r, rows) if m[i][c] != 0), None)
        if p is None:
            continue
        m[r], m[p] = m[p], m[r]
        inv = 1 / m[r][c]
        m[r] = [x * inv for x in m[r]]
        for i in range(rows):
            if i != r and m[i][c] != 0:
                f = m[i][c]
                m[i] = [x - f * y for x, y in zip(m[i], m[r])]
        pivots.append(c)
        r += 1
        if r == rows:
            break
    return m, pivots


def rank(a):
    if not a or not a[0]:
        return 0
    return len(rref(a)[1])


def inverse(a):
    n = len(a)
    aug = [list(row) + e for row, e in zip(a, eye(n))]
    red, piv = rref(aug)
    if piv[:n] != list(range(n)):
        raise ValueError("singular matrix")
    return [row[n:] for row in red]


def blocks(r, n):
    """Split a square (n+m) matrix into Q (n x n), B (n x m), C (m x n), F (m x m)."""
    q = [row[:n] for row in r[:n]]
    b = [row[n:] for row in r[:n]]
    c = [row[:n] for row in r[n:]]
    f = [row[n:] for row in r[n:]]
    return q, b, c, f


def assemble(q, b, c, f):
    top = [rq + rb for rq, rb in zip(q, b)]
    bot = [rc + rf for rc, rf in zip(c, f)]
    return top + bot


def minimal_involution(q):
    """Theorem 1 attainment: R(q, z) = (Qq + z, Dq - Qz) on E (+) im D, D = I - Q^2.

    The hidden space im D is coordinatized by P = pivot columns of D with the exact left
    inverse P^+ = (P^T P)^-1 P^T, so R = [[Q, P], [P^+ D, -P^+ Q P]] and dim H = rank D.
    """
    n = len(q)
    q = [[Fraction(x) for x in row] for row in q]
    d = sub(eye(n), matmul(q, q))
    _, piv = rref(d)
    m = len(piv)
    if m == 0:
        return q, 0
    p = [[d[i][j] for j in piv] for i in range(n)]
    pt = transpose(p)
    p_plus = matmul(inverse(matmul(pt, p)), pt)
    c = matmul(p_plus, d)
    f = [[-x for x in row] for row in matmul(p_plus, matmul(q, p))]
    return assemble(q, p, c, f), m


# ---------------------------------------------------------------------------
# Part 1 helpers: adaptive mediated potential (k0 > alpha > 0)
# ---------------------------------------------------------------------------

K0 = 2.0
ALPHA = 1.0
A_WRITE = 1.0


def sech2(z):
    return 1.0 / math.cosh(z) ** 2


def eta(alpha, a):
    return alpha * a * a * sech2(1.0) - 2.0 / (3.0 * math.sqrt(3.0))


def field(state, k0=K0, alpha=ALPHA):
    q1, q2, z = state
    c = alpha * math.tanh(z)
    return [
        -k0 * q1 + c * q2,
        -k0 * q2 + c * q1,
        z - z ** 3 + alpha * sech2(z) * q1 * q2,
    ]


def rk4(f, y, dt, steps):
    for _ in range(steps):
        k1 = f(y)
        k2 = f([yi + 0.5 * dt * ki for yi, ki in zip(y, k1)])
        k3 = f([yi + 0.5 * dt * ki for yi, ki in zip(y, k2)])
        k4 = f([yi + dt * ki for yi, ki in zip(y, k3)])
        y = [yi + dt / 6.0 * (a + 2 * b + 2 * c + d) for yi, a, b, c, d in zip(y, k1, k2, k3, k4)]
    return y


def clamped_hold(z0, q1, q2, hold, dt=1e-3, alpha=ALPHA, record_min_slack=None):
    """Hold (q1, q2) fixed and integrate only zdot = z - z^3 + alpha sech^2(z) q1 q2."""

    def fz(y):
        z = y[0]
        return [z - z ** 3 + alpha * sech2(z) * q1 * q2]

    y = [z0]
    steps = int(round(hold / dt))
    path = [z0]
    for _ in range(steps):
        y = rk4(fz, y, dt, 1)
        path.append(y[0])
    return y[0], path


def write_then_release(z0, q_clamp, hold, relax=40.0, dt=1e-3):
    z_written, _ = clamped_hold(z0, q_clamp[0], q_clamp[1], hold, dt=dt)
    state = rk4(field, [0.0, 0.0, z_written], 1e-2, int(round(relax / 1e-2)))
    return z_written, state


class TestMediatedAdaptiveWrite(unittest.TestCase):
    def test_potential_is_confining_and_both_wells_are_strict_minima(self):
        self.assertGreater(K0, ALPHA)
        c = ALPHA * math.tanh(1.0)
        # q-block eigenvalues k0 +- alpha tanh(1); z-block 3z^2 - 1 = 2 at z = +-1.
        self.assertGreater(K0 - c, 0.0)
        self.assertAlmostEqual(3 * 1.0 ** 2 - 1, 2.0)
        for zs in (-1.0, 1.0):
            self.assertEqual(field([0.0, 0.0, zs]), [0.0, 0.0, 0.0])

    def test_finite_write_condition_margin(self):
        e = eta(ALPHA, A_WRITE)
        self.assertGreater(e, 0.0)  # alpha a^2 sech^2(1) > 2/(3 sqrt 3)
        self.assertLess(1.0 / e, 30.0)  # the hold T = 30 satisfies T > 1/eta
        # The worst value of z - z^3 on [-1, 0] is -2/(3 sqrt 3), at z = -1/sqrt 3.
        worst = min(z - z ** 3 for z in [-1 + i / 10000 for i in range(10001)])
        self.assertAlmostEqual(worst, -2 / (3 * math.sqrt(3)), places=7)

    def test_differential_inequality_along_hold(self):
        e = eta(ALPHA, A_WRITE)
        dt = 1e-3
        _, path = clamped_hold(-1.0, A_WRITE, A_WRITE, 30.0, dt=dt)
        cross_index = None
        for i, z in enumerate(path):
            if cross_index is None and z >= 0.0:
                cross_index = i
            if cross_index is None:
                # Before crossing: z(t) >= -1 + eta t (scalar comparison principle).
                self.assertGreaterEqual(z, -1.0 + e * i * dt - 1e-9)
            else:
                # After crossing: the positive drive alpha a^2 at z = 0 forbids crossing back.
                self.assertGreaterEqual(z, 0.0)
        self.assertIsNotNone(cross_index)
        self.assertLessEqual(cross_index * dt, 1.0 / e)

    def test_write_returns_configuration_and_settles_at_plus_one(self):
        z_written, (q1, q2, z) = write_then_release(-1.0, (A_WRITE, A_WRITE), 30.0)
        self.assertGreater(z_written, 0.0)
        self.assertEqual((q1, q2), (0.0, 0.0))  # configuration returned exactly
        self.assertAlmostEqual(z, 1.0, places=9)
        # Unwritten reference stays exactly at the other well.
        ref = rk4(field, [0.0, 0.0, -1.0], 1e-2, 4000)
        self.assertEqual(ref, [0.0, 0.0, -1.0])

    def test_reverse_write_by_anticorrelated_clamp(self):
        z_written, (q1, q2, z) = write_then_release(1.0, (A_WRITE, -A_WRITE), 30.0)
        self.assertLess(z_written, 0.0)
        self.assertEqual((q1, q2), (0.0, 0.0))
        self.assertAlmostEqual(z, -1.0, places=9)

    def test_too_short_hold_does_not_write(self):
        # The threshold is sufficient, not automatic: a short hold leaves z in the old basin.
        z_written, (_, _, z) = write_then_release(-1.0, (A_WRITE, A_WRITE), 0.25)
        self.assertLess(z_written, 0.0)
        self.assertAlmostEqual(z, -1.0, places=9)

    def test_cross_response_sign_flip(self):
        eps = 1e-4
        _, (_, _, z_w) = write_then_release(-1.0, (A_WRITE, A_WRITE), 30.0)
        z_ref = -1.0
        for zs, sign in ((z_w, +1.0), (z_ref, -1.0)):
            q2dot = field([eps, 0.0, zs])[1]
            self.assertAlmostEqual(q2dot, ALPHA * math.tanh(zs) * eps, places=15)
            self.assertEqual(math.copysign(1.0, q2dot), sign)
            # Linear read response: q2(t)/eps = +- exp(-k0 t) sinh(c t), q1(t)/eps = exp(-k0 t) cosh(c t).
            c = ALPHA * math.tanh(1.0)
            t, dt = 0.5, 1e-3
            q1, q2, _ = rk4(field, [eps, 0.0, zs], dt, int(round(t / dt)))
            self.assertAlmostEqual(q2 / eps, sign * math.exp(-K0 * t) * math.sinh(c * t), places=6)
            self.assertAlmostEqual(q1 / eps, math.exp(-K0 * t) * math.cosh(c * t), places=6)

    def test_conditional_gibbs_covariance_sign(self):
        tau = 1.0
        for zs, sign in ((1.0, 1), (-1.0, -1)):
            c = ALPHA * math.tanh(zs)
            stiff = [[Fraction(K0), Fraction(-c)], [Fraction(-c), Fraction(K0)]]
            cov = inverse(stiff)
            pref = tau / (K0 ** 2 - c ** 2)
            self.assertAlmostEqual(float(cov[0][1]), pref * c, places=12)
            self.assertAlmostEqual(float(cov[0][0]), pref * K0, places=12)
            self.assertEqual(int(math.copysign(1, float(cov[0][1]))), sign)


class TestLinearHiddenMediation(unittest.TestCase):
    def test_schur_complement_covariance(self):
        # F (2x2), B (2x1), H (1x1): tau (F - B H^-1 B^T)^-1 equals the q-block of tau J^-1.
        f = [[Fraction(3), Fraction(0)], [Fraction(0), Fraction(2)]]
        b = [[Fraction(1)], [Fraction(1)]]
        h = [[Fraction(2)]]
        j = assemble(f, [[-x for x in r] for r in b], [[-x for x in r] for r in transpose(b)], h)
        sigma_hid = matmul(b, matmul(inverse(h), transpose(b)))
        self.assertEqual(sigma_hid, [[Fraction(1, 2), Fraction(1, 2)], [Fraction(1, 2), Fraction(1, 2)]])
        j_inv = inverse(j)
        q_block = [row[:2] for row in j_inv[:2]]
        self.assertEqual(q_block, inverse(sub(f, sigma_hid)))
        # The direct exterior stiffness is diagonal; the mediated correction couples q1 and q2.
        self.assertNotEqual(q_block[0][1], 0)

    def _scalar_model(self, rs, ws):
        lam = [-math.log(r) for r in rs]
        bs = [math.sqrt(l * w) for l, w in zip(lam, ws)]
        return lam, bs

    def test_sum_rule_and_returning_write_response(self):
        for rs, ws, w1 in (
            ([0.5], [1.0], Fraction(1, 2)),
            ([0.5, 1 / 3, 0.2], [1 / 6, 1 / 3, 1 / 2], Fraction(127, 180)),
        ):
            lam, bs = self._scalar_model(rs, ws)
            # Sigma_hid = sum B_i^2 / lambda_i = sum w_i = s = 1  (so Var(q) = tau/(f - s) = 1 at f = 2).
            self.assertAlmostEqual(sum(b * b / l for b, l in zip(bs, lam)), 1.0, places=12)
            # integral of M(t) = sum lambda_i w_i e^{-lambda_i t} over [0, inf) is s.
            self.assertAlmostEqual(sum(l * w / l for l, w in zip(lam, ws)), 1.0, places=12)

            # Write: clamp q = v = 1 for T = 1 from z = 0; read release velocity qdot(0+) = B z_T.
            def fz(z):
                return [-l * zi + b * 1.0 for l, zi, b in zip(lam, z, bs)]

            z_t = rk4(fz, [0.0] * len(lam), 1e-3, 1000)
            w_numeric = sum(b * zi for b, zi in zip(bs, z_t))
            self.assertAlmostEqual(w_numeric, float(w1), places=9)
            self.assertGreater(w_numeric, 0.0)  # collocated write/read positivity
            lo = (1 - math.exp(-min(lam))) * 1.0
            hi = (1 - math.exp(-max(lam))) * 1.0
            self.assertLessEqual(lo - 1e-12, w_numeric)
            self.assertLessEqual(w_numeric, hi + 1e-12)

    def test_positivity_iff_coupled_direction(self):
        # Two exterior coordinates, diagonal H; v in ker B^T gives exactly zero response.
        lam = [1.0, 2.0, 0.5]
        b = [[1.0, 0.0, 2.0], [1.0, 0.0, 2.0]]  # B^T v = 0 for v = (1, -1)
        t = 0.7
        g = [(1 - math.exp(-l * t)) / l for l in lam]
        w = [[sum(b[i][k] * g[k] * b[j][k] for k in range(3)) for j in range(2)] for i in range(2)]
        for v in ((1.0, 0.0), (0.3, 0.9), (1.0, -1.0)):
            quad = sum(v[i] * w[i][j] * v[j] for i in range(2) for j in range(2))
            btv = [sum(b[i][k] * v[i] for i in range(2)) for k in range(3)]
            if any(abs(x) > 1e-15 for x in btv):
                self.assertGreater(quad, 0.0)
            else:
                self.assertAlmostEqual(quad, 0.0, places=15)

    def test_exact_hankel_rank_counts_hidden_modes(self):
        for rs, ws, m in (
            ([Fraction(1, 2)], [Fraction(1)], 1),
            ([Fraction(1, 2), Fraction(1, 3), Fraction(1, 5)], [Fraction(1, 6), Fraction(1, 3), Fraction(1, 2)], 3),
        ):
            d = [sum(w * (1 - r) * r ** j for r, w in zip(rs, ws)) for j in range(8)]
            for p in (1, 2, 3, 4):
                hp = [[d[j + k] for k in range(p)] for j in range(p)]
                self.assertEqual(rank(hp), min(p, m))
            # Same static association (s = 1) for both, different W(1).
            self.assertEqual(sum(ws), 1)
            self.assertEqual(sum(w * (1 - r) for r, w in zip(rs, ws)), Fraction(1, 2) if m == 1 else Fraction(127, 180))


# ---------------------------------------------------------------------------
# Part 2: reflection memory
# ---------------------------------------------------------------------------

F = Fraction
Q_DIAG = [[F(1), F(0), F(0), F(0)], [F(0), F(3, 5), F(0), F(0)], [F(0), F(0), F(0), F(0)], [F(0), F(0), F(0), F(-1)]]
Q_JORDAN = [[F(1), F(1)], [F(0), F(1)]]  # non-diagonalizable, rank(I - Q^2) = 1
Q_TEST_CASES = [
    (Q_DIAG, 2),
    (Q_JORDAN, 1),
    ([[F(1, 2), F(1)], [F(0), F(1, 2)]], 2),  # Jordan block, eigenvalue 1/2
    ([[F(0), F(1)], [F(0), F(0)]], 2),  # nilpotent
    ([[F(-1), F(1)], [F(0), F(-1)]], 1),  # Jordan block, eigenvalue -1
    ([[F(1), F(2), F(0)], [F(0), F(-1), F(0)], [F(0), F(0), F(1)]], 0),  # Q^2 = I, nonsymmetric
]


class TestReflectionMemory(unittest.TestCase):
    def test_attainment_rank_formula_all_cases(self):
        for q, expected in Q_TEST_CASES:
            n = len(q)
            d = sub(eye(n), matmul(q, q))
            self.assertEqual(rank(d), expected)
            r, m = minimal_involution(q)
            self.assertEqual(m, expected)
            self.assertEqual(matmul(r, r), eye(n + m))
            self.assertEqual(blocks(r, n)[0], q)

    def test_attainment_random_nonsymmetric(self):
        rng = random.Random(20261116)
        for _ in range(25):
            n = rng.randint(1, 4)
            q = [[F(rng.randint(-3, 3), rng.randint(1, 4)) for _ in range(n)] for _ in range(n)]
            r, m = minimal_involution(q)
            self.assertEqual(m, rank(sub(eye(n), matmul(q, q))))
            self.assertEqual(matmul(r, r), eye(n + m))
            self.assertEqual(blocks(r, n)[0], q)

    def test_lower_bound_on_random_exact_involutions(self):
        rng = random.Random(7)
        checked = 0
        while checked < 30:
            n, m = rng.randint(1, 3), rng.randint(0, 3)
            size = n + m
            s = [[F(rng.randint(-2, 2)) for _ in range(size)] for _ in range(size)]
            if rank(s) < size:
                continue
            signs = [F(rng.choice((-1, 1))) for _ in range(size)]
            diag = [[signs[i] if i == j else F(0) for j in range(size)] for i in range(size)]
            r = matmul(s, matmul(diag, inverse(s)))
            self.assertEqual(matmul(r, r), eye(size))
            q, b, c, _ = blocks(r, n)
            defect = sub(eye(n), matmul(q, q))
            if m:
                self.assertEqual(matmul(b, c), defect)  # upper-left block of R^2 = I
            self.assertLessEqual(rank(defect), m)
            checked += 1

    def test_symmetric_contraction_orthogonal_dilation(self):
        # Q = diag(1, 3/5, 0, -1): hidden partners with couplings 4/5 and 1 (exact, rational).
        q_modes = [F(3, 5), F(0)]
        s_modes = [F(4, 5), F(1)]
        for k, s in zip(q_modes, s_modes):
            blk = [[k, s], [s, -k]]
            self.assertEqual(matmul(blk, blk), eye(2))
            self.assertEqual(matmul(transpose(blk), blk), eye(2))
            for v in ((F(1), F(2)), (F(-3), F(7, 2))):
                w = matvec(blk, list(v))
                self.assertEqual(sum(x * x for x in w), sum(x * x for x in v))

    def test_write_return_read_identity(self):
        rng = random.Random(3)
        for q, _ in Q_TEST_CASES:
            n = len(q)
            r, m = minimal_involution(q)
            o = [[F(rng.randint(-2, 2)) for _ in range(n)]]
            defect = sub(eye(n), matmul(q, q))
            for _ in range(4):
                x = [F(rng.randint(-5, 5), rng.randint(1, 3)) for _ in range(n)]
                qx = matvec(q, x)
                # Protocol A: (Qx, 0) -> displace (I - Q)x -> (x, 0) -> R -> (Qx, Cx).
                written = matvec(r, x + [F(0)] * m)
                self.assertEqual(written[:n], qx)  # configuration returns exactly
                reference = qx + [F(0)] * m
                out_w = matvec(r, written)[:n]
                out_r = matvec(r, reference)[:n]
                self.assertEqual(out_w, x)
                self.assertEqual(out_r, matvec(q, qx))
                dq = [a - b for a, b in zip(out_w, out_r)]
                self.assertEqual(dq, matvec(defect, x))
                self.assertEqual(matvec(o, dq), matvec(matmul(o, defect), x))
                # Protocol B (common preparation): (0,0) -> (x,0) -> R -> displace -Qx -> (0, Cx) -> R.
                st = matvec(r, x + [F(0)] * m)
                st = [a - b for a, b in zip(st[:n], qx)] + st[n:]
                self.assertEqual(st[:n], [F(0)] * n)
                self.assertEqual(matvec(r, st)[:n], matvec(defect, x))

    def test_tolerance_count_and_sharpness(self):
        ks = [F(1), F(3, 5), F(0), F(-1)]
        defects = [1 - k * k for k in ks]

        def approx_r(keep):
            # Exact 2x2 reflection block for kept modes, bare [k] otherwise; returns R^2 - I diagonal.
            out = []
            for k, dk, kept in zip(ks, defects, keep):
                if kept:
                    out.extend([F(0), F(0)])
                else:
                    out.append(k * k - 1)
            return max(abs(x) for x in out)

        for eps, expected in ((F(0), 2), (F(1, 2), 2), (F(16, 25), 1), (F(9, 10), 1), (F(1), 0), (F(2), 0)):
            keep = [dk > eps for dk in defects]
            self.assertEqual(sum(keep), expected)
            self.assertLessEqual(approx_r(keep), eps)
            # Dropping any kept partner violates the tolerance (strict inequality at thresholds).
            for i, kept in enumerate(keep):
                if kept:
                    fewer = list(keep)
                    fewer[i] = False
                    self.assertGreater(approx_r(fewer), eps)

    def test_estimation_robustness_bound(self):
        # ||Q^2 - Qhat^2|| <= 2 ||Q - Qhat|| for contractions (2x2 symmetric: op norm = max |eigenvalue|).
        def op_norm_sym2(a):
            tr, det = a[0][0] + a[1][1], a[0][0] * a[1][1] - a[0][1] * a[1][0]
            disc = math.sqrt(max(tr * tr / 4 - det, 0.0))
            return max(abs(tr / 2 + disc), abs(tr / 2 - disc))

        rng = random.Random(11)
        for _ in range(200):
            q = [[rng.uniform(-0.7, 0.7), 0.0], [0.0, rng.uniform(-0.7, 0.7)]]
            p = rng.uniform(-0.2, 0.2)
            qh = [[q[0][0] + rng.uniform(-0.2, 0.2), p], [p, q[1][1] + rng.uniform(-0.2, 0.2)]]
            self.assertLessEqual(op_norm_sym2(qh), 1.0)
            delta = op_norm_sym2(sub(q, qh))
            # Q and Qhat are symmetric, so Q^2 - Qhat^2 is symmetric too.
            self.assertLessEqual(op_norm_sym2(sub(matmul(q, q), matmul(qh, qh))), 2 * delta + 1e-12)

    def test_scale_dependent_count(self):
        # L = U diag(lam) U^T with U = Hadamard/2 (orthogonal); Q_l = exp(-l L).
        u = [[0.5, 0.5, 0.5, 0.5], [0.5, -0.5, 0.5, -0.5], [0.5, 0.5, -0.5, -0.5], [0.5, -0.5, -0.5, 0.5]]
        lam = [0.0, 0.25, 1.0, 3.0]
        cols = [[u[i][j] for i in range(4)] for j in range(4)]

        def q_of(ell):
            d = [math.exp(-ell * x) for x in lam]
            return [[sum(u[i][k] * d[k] * u[j][k] for k in range(4)) for j in range(4)] for i in range(4)]

        def m_eps(ell, eps):
            return sum(1 for x in lam if 1 - math.exp(-2 * ell * x) > eps)

        # Exterior cells (r + h >= 1) give l = log(r / (1 - h)) >= 0.
        cells = [(0.5, 0.5), (0.6, 0.5), (0.9, 0.3), (0.99, 0.7), (1.0, 0.95)]
        ells = sorted(math.log(r / (1 - h)) for r, h in cells)
        self.assertEqual(ells[0], 0.0)
        for eps in (0.0, 0.1, 0.5, 0.9):
            counts = [m_eps(ell, eps) for ell in ells]
            self.assertEqual(counts[0], 0)  # l = 0: Q = I, no hidden state needed
            self.assertEqual(counts, sorted(counts))  # nondecreasing in l
            for ell, cnt in zip(ells, counts):
                if ell > 0:
                    thr = -math.log(1 - eps) / (2 * ell)
                    self.assertEqual(cnt, sum(1 for x in lam if x > thr))
                    if eps == 0.0:
                        self.assertEqual(cnt, 3)  # rank L
        # Write-return-read along eigenmode i gives contrast d_i(l) u_i, via a full orthogonal dilation.
        ell = ells[2]
        q = q_of(ell)
        dvals = [1 - math.exp(-2 * ell * x) for x in lam]
        s = [[sum(u[i][k] * math.sqrt(dvals[k]) * u[j][k] for k in range(4)) for j in range(4)] for i in range(4)]
        r = assemble(q, s, s, [[-x for x in row] for row in q])
        r2 = matmul(r, r)
        for i in range(8):
            for j in range(8):
                self.assertAlmostEqual(r2[i][j], 1.0 if i == j else 0.0, places=12)
        for i, col in enumerate(cols):
            qx = matvec(q, col)
            written = matvec(r, col + [0.0] * 4)
            for a, b in zip(written[:4], qx):
                self.assertAlmostEqual(a, b, places=12)
            dq = [a - b for a, b in zip(matvec(r, written)[:4], matvec(q, qx))]
            for a, b in zip(dq, col):
                self.assertAlmostEqual(a, dvals[i] * b, places=12)


class TestGeometryDoesNotForceMemory(unittest.TestCase):
    def test_swap_commutes_with_contraction(self):
        def t_c(s, ell, c):
            return s - math.log(c), ell

        def phi(s, ell):
            return s - ell, -ell

        for s, ell in ((0.3, -0.2), (1.2, 0.7), (2.0, 2.0), (0.0, -1.5)):
            for c in (1.0, 0.8, 0.3):
                a = phi(*t_c(s, ell, c))
                b = t_c(*phi(s, ell), c)
                self.assertAlmostEqual(a[0], b[0], places=12)
                self.assertAlmostEqual(a[1], b[1], places=12)
            # u = s - l/2 is fixed by Phi; only the signed separation l flips.
            s2, l2 = phi(s, ell)
            self.assertAlmostEqual(s2 - l2 / 2, s - ell / 2, places=12)
        # In (r, D): Phi swaps, T_c scales both; J_Phi = D / r = exp(-l) matches canon J_3D = (1-h)/r.
        r, h = 0.8, 0.6
        dd = 1 - h
        self.assertAlmostEqual(dd / r, math.exp(-math.log(r / dd)), places=12)

    def test_memoryless_dissipative_countermodel(self):
        # Two sites x two components; R swaps sites; Q_t = Pi + e^{-t}(I - Pi) acts sitewise.
        def q_t(t):
            e = math.exp(-t)
            blk = [[0.5 + 0.5 * e, 0.5 - 0.5 * e], [0.5 - 0.5 * e, 0.5 + 0.5 * e]]
            z = [[0.0, 0.0], [0.0, 0.0]]
            return assemble(blk, z, z, blk)

        swap = assemble(
            [[0.0, 0.0], [0.0, 0.0]], [[1.0, 0.0], [0.0, 1.0]], [[1.0, 0.0], [0.0, 1.0]], [[0.0, 0.0], [0.0, 0.0]]
        )
        self.assertEqual(matmul(swap, swap), eye(4, 1.0))
        for t in (0.0, 0.4, 3.0, 50.0):
            qt = q_t(t)
            self.assertEqual(matmul(swap, qt), matmul(qt, swap))
            for blk_cols in ((0, 1), (2, 3)):
                for c in blk_cols:
                    self.assertAlmostEqual(sum(qt[i][c] for i in blk_cols), 1.0, places=12)  # stochastic
        a, b = q_t(0.3), q_t(0.9)
        ab = matmul(a, b)
        target = q_t(1.2)
        for i in range(4):
            for j in range(4):
                self.assertAlmostEqual(ab[i][j], target[i][j], places=12)  # semigroup, no hidden state


# ---------------------------------------------------------------------------
# Part 3: write -> retention -> changed response -> readout (candidate contract)
# ---------------------------------------------------------------------------

BETA = 1.5  # mediator stiffness scale, beta > alpha


def c_of(z):
    return ALPHA * math.tanh(z)


def dc_of(z):
    return ALPHA * sech2(z)


def u_pot(z):
    return (z * z - 1.0) ** 2 / 4.0


def du_pot(z):
    return z ** 3 - z


def sigma_med(z):
    c = c_of(z)
    return [[BETA, c], [c, BETA]]


def inv2(m):
    det = m[0][0] * m[1][1] - m[0][1] * m[1][0]
    return [[m[1][1] / det, -m[0][1] / det], [-m[1][0] / det, m[0][0] / det]]


def h_med(z):
    return inv2(sigma_med(z))


def mediated_energy(q, x, z):
    """(k0 + beta)/2 |q|^2 - q^T x + 1/2 x^T H(z) x + U(z): no direct q1 q2 term."""
    h = h_med(z)
    qq = q[0] ** 2 + q[1] ** 2
    hx = matvec(h, x)
    return 0.5 * (K0 + BETA) * qq - (q[0] * x[0] + q[1] * x[1]) + 0.5 * (x[0] * hx[0] + x[1] * hx[1]) + u_pot(z)


def toy_energy(q, z):
    return 0.5 * K0 * (q[0] ** 2 + q[1] ** 2) - c_of(z) * q[0] * q[1] + u_pot(z)


def sigma_toy(s):
    return [s[0], -s[1], -s[2]]


class TestMediatorRealization(unittest.TestCase):
    def test_sigma_and_h_uniformly_positive(self):
        for z in [-5 + i / 10 for i in range(101)]:
            c = c_of(z)
            lo, hi = BETA - abs(c), BETA + abs(c)  # eigenvalues of beta I + c X
            self.assertGreaterEqual(lo, BETA - ALPHA)
            self.assertGreater(BETA - ALPHA, 0.0)
            # H = Sigma^-1 has eigenvalues 1/(beta +- c) in [1/(beta+alpha), 1/(beta-alpha)].
            h = h_med(z)
            tr, det = h[0][0] + h[1][1], h[0][0] * h[1][1] - h[0][1] ** 2
            self.assertAlmostEqual(tr, 1 / lo + 1 / hi, places=12)
            self.assertAlmostEqual(det, 1 / (lo * hi), places=12)

    def test_static_elimination_reproduces_adaptive_potential(self):
        rng = random.Random(5)
        for _ in range(50):
            q = [rng.uniform(-2, 2), rng.uniform(-2, 2)]
            z = rng.uniform(-2, 2)
            x_star = matvec(sigma_med(z), q)
            # Stationarity: -q + H x* = 0.
            grad = [a - b for a, b in zip(matvec(h_med(z), x_star), q)]
            self.assertLess(max(abs(g) for g in grad), 1e-12)
            self.assertAlmostEqual(mediated_energy(q, x_star, z), toy_energy(q, z), places=11)
            for _ in range(3):
                d = [rng.uniform(-0.5, 0.5), rng.uniform(-0.5, 0.5)]
                self.assertGreater(mediated_energy(q, [x_star[0] + d[0], x_star[1] + d[1]], z), toy_energy(q, z))

    def test_constitutive_force_from_interior_stiffness(self):
        rng = random.Random(6)
        hstep = 1e-6
        for _ in range(30):
            q = [rng.uniform(-2, 2), rng.uniform(-2, 2)]
            z = rng.uniform(-2, 2)
            # H' = -H Sigma' H, Sigma' = c'(z) X.
            hp_fd = sub(h_med(z + hstep), h_med(z - hstep))
            hp_fd = [[v / (2 * hstep) for v in row] for row in hp_fd]
            dsig = [[0.0, dc_of(z)], [dc_of(z), 0.0]]
            hp = [[-v for v in row] for row in matmul(h_med(z), matmul(dsig, h_med(z)))]
            for i in range(2):
                for j in range(2):
                    self.assertAlmostEqual(hp_fd[i][j], hp[i][j], places=7)
            # Force on the minimizing interior state: -dE/dz at x* = -U' + c'(z) q1 q2.
            x_star = matvec(sigma_med(z), q)
            dz_fd = (mediated_energy(q, x_star, z + hstep) - mediated_energy(q, x_star, z - hstep)) / (2 * hstep)
            self.assertAlmostEqual(-dz_fd, -du_pot(z) + dc_of(z) * q[0] * q[1], places=6)
            self.assertAlmostEqual(-dz_fd, field([q[0], q[1], z])[2], places=6)

    def test_finite_speed_mediator_has_no_immediate_cross_slope(self):
        nu, eps = 3.0, 1e-3
        for zs in (1.0, -1.0):
            h = h_med(zs)
            c = c_of(zs)

            def f(y):
                q1, q2, x1, x2 = y
                return [
                    -(K0 + BETA) * q1 + x1,
                    -(K0 + BETA) * q2 + x2,
                    nu * (q1 - h[0][0] * x1 - h[0][1] * x2),
                    nu * (q2 - h[1][0] * x1 - h[1][1] * x2),
                ]

            y0 = [eps, 0.0, 0.0, 0.0]  # read from a relaxed mediator x = 0
            self.assertEqual(f(y0)[1], 0.0)  # no immediate cross-slope, unlike A4
            t = 0.002
            q2 = rk4(f, y0, 1e-6, int(round(t / 1e-6)))[1]
            lead = nu ** 2 * c * eps * t ** 3 / (6 * (BETA ** 2 - c ** 2))
            self.assertEqual(math.copysign(1.0, q2), math.copysign(1.0, c))
            self.assertAlmostEqual(q2 / lead, 1.0, delta=0.01)

    def test_resetting_q_does_not_reset_x(self):
        nu = 3.0
        h = h_med(-1.0)

        def f(y, clamp):
            q1, q2, x1, x2 = y
            dq = [0.0, 0.0] if clamp else [-(K0 + BETA) * q1 + x1, -(K0 + BETA) * q2 + x2]
            return dq + [nu * (q1 - h[0][0] * x1 - h[0][1] * x2), nu * (q2 - h[1][0] * x1 - h[1][1] * x2)]

        y = rk4(lambda s: f(s, True), [1.0, 1.0, 0.0, 0.0], 1e-3, 5000)
        target = matvec(sigma_med(-1.0), [1.0, 1.0])  # quasi-static x = Sigma q
        self.assertAlmostEqual(y[2], target[0], places=6)
        y = [0.0, 0.0, y[2], y[3]]  # reset q only
        self.assertGreater(abs(y[2]), 0.1)  # retained mediator state
        self.assertNotEqual(f(y, False)[0], 0.0)  # it immediately drives q again


class TestReadoutAccess(unittest.TestCase):
    def test_vector_field_is_equivariant(self):
        rng = random.Random(8)
        for _ in range(100):
            s = [rng.uniform(-2, 2), rng.uniform(-2, 2), rng.uniform(-2, 2)]
            self.assertEqual(field(sigma_toy(s)), sigma_toy(field(s)))

    def test_intensity_blindness_is_exact_even_when_read_moves_z(self):
        eps, dt, steps = 1.0, 1e-3, 1500  # a strong read: z is visibly perturbed
        plus = rk4(field, [eps, 0.0, 1.0], dt, steps)
        minus = rk4(field, [eps, 0.0, -1.0], dt, steps)
        self.assertGreater(abs(plus[2] - 1.0), 1e-3)
        self.assertEqual(minus, sigma_toy(plus))
        self.assertEqual(plus[0] ** 2, minus[0] ** 2)
        self.assertEqual(plus[1] ** 2, minus[1] ** 2)
        self.assertNotEqual(plus[1], minus[1])

    def test_interference_port_contrast(self):
        eps = 1e-3

        def i_plus(s):
            return 0.5 * (s[0] + s[1]) ** 2

        for t in (1e-3, 0.3):
            plus = rk4(field, [eps, 0.0, 1.0], 1e-4, int(round(t / 1e-4)))
            minus = rk4(field, [eps, 0.0, -1.0], 1e-4, int(round(t / 1e-4)))
            self.assertAlmostEqual(i_plus(plus) - i_plus(minus), 2 * plus[0] * plus[1], places=18)
        t = 1e-4
        plus = rk4(field, [eps, 0.0, 1.0], 1e-5, 10)
        minus = rk4(field, [eps, 0.0, -1.0], 1e-5, 10)
        slope = (i_plus(plus) - i_plus(minus)) / t
        self.assertAlmostEqual(slope / (2 * ALPHA * math.tanh(1.0) * eps ** 2), 1.0, delta=1e-3)

    def test_adaptive_policy_cannot_separate_symmetric_menu(self):
        # Menu: drive u1 on q1 only (commutes with sigma), wait; observe (q1, q2^2) (sigma-invariant).
        def run(z0):
            s, transcript = [0.0, 0.0, z0], []
            for _ in range(6):
                obs = (s[0], s[1] ** 2)
                transcript.append(obs)
                u1 = 0.2 + 3.0 * obs[1] - 0.5 * obs[0]  # adaptive: depends on the whole history so far
                s = rk4(lambda y: [a + b for a, b in zip(field(y), [u1, 0.0, 0.0])], s, 1e-3, 200)
            return transcript

        self.assertEqual(run(1.0), run(-1.0))

    def test_additive_echo_versus_changed_susceptibility(self):
        # Reflection echo: R is fixed and linear, so the response to an added input is independent of the
        # retained hidden state (additive echo).
        r, m = minimal_involution(Q_DIAG)
        delta = [F(1), F(2), F(-1), F(1, 2)] + [F(0)] * m
        for hidden in ([F(0)] * m, [F(3), F(-2)]):
            s = [F(1), F(0), F(2), F(0)] + hidden
            resp = [a - b for a, b in zip(matvec(r, [x + d for x, d in zip(s, delta)]), matvec(r, s))]
            self.assertEqual(resp, matvec(r, delta))
        # Adaptive potential: the local cross-susceptibility d qdot2 / d q1 = alpha tanh z changes sign.
        h = 1e-6
        for zs in (1.0, -1.0):
            chi = (field([h, 0.0, zs])[1] - field([-h, 0.0, zs])[1]) / (2 * h)
            self.assertAlmostEqual(chi, ALPHA * math.tanh(zs), places=9)

    def test_intensity_susceptibility_tracks_residual_under_fixed_generator(self):
        # Fixed generator K and fixed preparation f; only the retained residual field r differs.
        k_mat = [[2.0, -0.6], [-0.6, 2.0]]
        t = 0.4
        prop = rk4(lambda v: [-sum(k_mat[i][j] * v[j] for j in range(2)) for i in range(2)], [1.0, 0.0], 1e-4, 4000)
        prop2 = rk4(lambda v: [-sum(k_mat[i][j] * v[j] for j in range(2)) for i in range(2)], [0.0, 1.0], 1e-4, 4000)
        e_kt = [[prop[0], prop2[0]], [prop[1], prop2[1]]]
        o = [0.0, 1.0]
        f = [1.0, 0.0]

        def lin(v):
            return sum(oi * wi for oi, wi in zip(o, matvec(e_kt, v)))

        chis_lin, chis_int = [], []
        for res in ([0.0, 0.0], [0.0, 0.5], [0.3, -0.2]):
            hstep = 1e-6
            plus = [a + hstep * b for a, b in zip(res, f)]
            minus = [a - hstep * b for a, b in zip(res, f)]
            chis_lin.append((lin(plus) - lin(minus)) / (2 * hstep))
            chis_int.append((lin(plus) ** 2 - lin(minus) ** 2) / (2 * hstep))
        self.assertAlmostEqual(max(chis_lin) - min(chis_lin), 0.0, places=8)  # linear read: generator only
        self.assertAlmostEqual(chis_int[0], 0.0, places=9)  # intensity read with zero residual
        self.assertGreater(max(abs(c) for c in chis_int[1:]), 1e-2)  # residual makes it history dependent


# Native pair template on two non-orthogonal unit port vectors in a 3D logical space.
def unit(v):
    n = math.sqrt(sum(abs(x) ** 2 for x in v))
    return [x / n for x in v]


def inner(a, b):
    """a^dagger b."""
    return sum(x.conjugate() * y for x, y in zip(a, b)) if isinstance(a[0], complex) else sum(x * y for x, y in zip(a, b))


def outer(a, b):
    return [[x * (y.conjugate() if isinstance(y, complex) else y) for y in b] for x in a]


def template(b1, b2):
    o12, o21 = outer(b1, b2), outer(b2, b1)
    return [[o12[i][j] + o21[i][j] for j in range(len(b1))] for i in range(len(b1))]


def k_native(z, b1, b2, k0=K0):
    t = template(b1, b2)
    n = len(b1)
    return [[(k0 if i == j else 0.0) - c_of(z) * t[i][j] for j in range(n)] for i in range(n)]


def free_energy(rmat, z, b1, b2):
    k = k_native(z, b1, b2)
    """F(R, z) = 1/2 Tr[R K(z)] + U(z)."""
    tr = sum(rmat[i][j] * k[j][i] for i in range(len(b1)) for j in range(len(b1)))
    return 0.5 * complex(tr).real + u_pot(z)


def coactivity(b1, rmat, b2):
    return inner(b1, matvec(rmat, b2))


GAMMA = 0.4
B1 = unit([1.0, 0.0, 0.0])
B2 = [GAMMA, math.sqrt(1 - GAMMA ** 2), 0.0]


class TestNativePairTemplate(unittest.TestCase):
    def test_template_spectrum_and_positivity_bound(self):
        t = template(B1, B2)
        up = [a + b for a, b in zip(B1, B2)]
        um = [a - b for a, b in zip(B1, B2)]
        for v, lam in ((up, GAMMA + 1), (um, GAMMA - 1), ([0.0, 0.0, 1.0], 0.0)):
            tv = matvec(t, v)
            for a, b in zip(tv, v):
                self.assertAlmostEqual(a, lam * b, places=12)
        self.assertGreater(K0, ALPHA * (1 + GAMMA))  # sum |g|_inf ||T|| < k0 => K(z) >= (k0 - alpha(1+gamma)) I

    def test_reduces_to_committed_potential(self):
        e1, e2 = [1.0, 0.0, 0.0], [0.0, 1.0, 0.0]
        rng = random.Random(9)
        for _ in range(20):
            q = [rng.uniform(-2, 2), rng.uniform(-2, 2), 0.0]
            z = rng.uniform(-2, 2)
            rmat = outer(q, q)
            self.assertAlmostEqual(free_energy(rmat, z, e1, e2), toy_energy(q, z), places=12)
            zdot = -du_pot(z) + dc_of(z) * coactivity(e1, rmat, e2)
            self.assertAlmostEqual(zdot, field([q[0], q[1], z])[2], places=12)

    def test_shared_potential_gradient(self):
        rng = random.Random(10)
        for _ in range(20):
            vs = [[rng.uniform(-1, 1) for _ in range(3)] for _ in range(3)]
            rmat = [[sum(v[i] * v[j] for v in vs) for j in range(3)] for i in range(3)]  # PSD
            z = rng.uniform(-2, 2)
            h = 1e-6
            fd = (free_energy(rmat, z + h, B1, B2) - free_energy(rmat, z - h, B1, B2)) / (2 * h)
            self.assertAlmostEqual(-fd, -du_pot(z) + dc_of(z) * coactivity(B1, rmat, B2), places=6)

    def test_coactivity_bound_and_activity_silence(self):
        rng = random.Random(11)
        for _ in range(50):
            vs = [[complex(rng.uniform(-1, 1), rng.uniform(-1, 1)) for _ in range(3)] for _ in range(2)]
            rmat = [[sum(v[i] * v[j].conjugate() for v in vs) for j in range(3)] for i in range(3)]
            b1c, b2c = [complex(x) for x in B1], [complex(x) for x in B2]
            i1, i2 = coactivity(b1c, rmat, b1c).real, coactivity(b2c, rmat, b2c).real
            self.assertLessEqual(abs(coactivity(b1c, rmat, b2c)) ** 2, i1 * i2 + 1e-12)
        # Port 1 silent (field orthogonal to b1): the activity-driven write vanishes; relaxation continues.
        v = [0.0, 0.3, 0.7]
        rmat = outer(v, v)
        self.assertEqual(coactivity(B1, rmat, B1), 0.0)
        self.assertEqual(coactivity(B1, rmat, B2), 0.0)
        z = 0.5
        zdot = -du_pot(z) + dc_of(z) * coactivity(B1, rmat, B2)
        self.assertAlmostEqual(zdot, z - z ** 3, places=15)
        self.assertNotEqual(zdot, 0.0)

    def test_phase_invariance_and_coherent_write(self):
        m = [complex(0.6, 0.2), complex(-0.1, 0.5), complex(0.3, -0.4)]
        b1c, b2c = [complex(x) for x in B1], [complex(x) for x in B2]
        base = coactivity(b1c, outer(m, m), b2c)
        for phi in (0.3, 1.7, math.pi):
            mp = [x * complex(math.cos(phi), math.sin(phi)) for x in m]
            self.assertAlmostEqual(abs(coactivity(b1c, outer(mp, mp), b2c) - base), 0.0, places=12)
        # Coactivity is q1 conj(q2): relative phase is retained, and a quadrature offset kills the write.
        q1, q2 = inner(b1c, m), inner(b2c, m)
        self.assertAlmostEqual(abs(base - q1 * q2.conjugate()), 0.0, places=12)
        e1, e2 = [complex(1), complex(0), complex(0)], [complex(0), complex(1), complex(0)]
        mq = [complex(0.5), complex(0, 0.5), complex(0)]
        self.assertAlmostEqual(coactivity(e1, outer(mq, mq), e2).real, 0.0, places=15)
        # A known coherent field: centered C = R - m m^dagger = 0, but the write term is nonzero.
        mr = [0.5, 0.5, 0.0]
        r_c = outer(mr, mr)
        self.assertEqual(sub(r_c, outer(mr, mr)), [[0.0] * 3] * 3)
        self.assertGreater(coactivity(B1, r_c, B2), 0.0)

    def test_lyapunov_decrease_along_gradient_flow(self):
        def flow(y):
            m, z = y[:3], y[3]
            k = k_native(z, B1, B2)
            dm = [-v for v in matvec(k, m)]
            dz = -du_pot(z) + dc_of(z) * inner(B1, m) * inner(B2, m)
            return dm + [dz]

        def energy(y):
            m, z = y[:3], y[3]
            return free_energy(outer(m, m), z, B1, B2)

        y = [0.8, 0.9, 0.2, -0.9]
        prev = energy(y)
        dt = 1e-3
        for _ in range(400):
            m, z = y[:3], y[3]
            k = k_native(z, B1, B2)
            km = matvec(k, m)
            dz = flow(y)[3]
            predicted = -sum(v * v for v in km) - dz * dz  # -Tr(R K^2) - |grad_z F|^2
            nxt = rk4(flow, y, dt, 1)
            self.assertAlmostEqual((energy(nxt) - prev) / dt, predicted, delta=5e-3 * (1 + abs(predicted)))
            self.assertLessEqual(energy(nxt), prev + 1e-15)
            y, prev = nxt, energy(nxt)

    def test_nonorthogonal_native_ports_break_intensity_blindness(self):
        eps = 1e-3
        c1 = eps / (1 - GAMMA ** 2)
        f = [c1 * a - GAMMA * c1 * b for a, b in zip(B1, B2)]  # dual preparation: b1.f = eps, b2.f = 0
        self.assertAlmostEqual(inner(B1, f), eps, places=15)
        self.assertAlmostEqual(inner(B2, f), 0.0, places=15)
        t = 0.5
        out = {}
        for zs in (1.0, -1.0):
            k = k_native(zs, B1, B2)
            m = rk4(lambda v: [-x for x in matvec(k, v)], f, 1e-4, int(round(t / 1e-4)))
            s = c_of(zs) * t
            q1, q2 = inner(B1, m), inner(B2, m)
            self.assertAlmostEqual(q1 / eps, math.exp(-K0 * t) * math.exp(GAMMA * s) * math.cosh(s), places=9)
            self.assertAlmostEqual(q2 / eps, math.exp(-K0 * t) * math.exp(GAMMA * s) * math.sinh(s), places=9)
            out[zs] = (q1, q2)
        s = c_of(1.0) * t
        contrast = out[1.0][0] ** 2 - out[-1.0][0] ** 2
        self.assertAlmostEqual(
            contrast / eps ** 2, 2 * math.exp(-2 * K0 * t) * math.cosh(s) ** 2 * math.sinh(2 * GAMMA * s), places=8
        )
        self.assertGreater(contrast, 0.0)  # port-1 intensity distinguishes the stored states
        # Initial slope of the port-1 contrast is 4 gamma g eps^2.
        tt = 1e-5
        s = c_of(1.0) * tt
        early = 2 * math.exp(-2 * K0 * tt) * math.cosh(s) ** 2 * math.sinh(2 * GAMMA * s) / tt
        self.assertAlmostEqual(early / (4 * GAMMA * c_of(1.0)), 1.0, places=4)

    def test_closure_counterexample(self):
        # z = +-1 with prob 1/2, perfectly correlated with the coactivity q1 q2 = z.
        lhs = 0.5 * (math.tanh(1.0) * 1.0 + math.tanh(-1.0) * -1.0)
        rhs = math.tanh(0.0) * 0.0
        self.assertAlmostEqual(lhs, math.tanh(1.0), places=15)
        self.assertNotEqual(lhs, rhs)

    def test_sign_definite_local_plasticity_carries_self_terms(self):
        rng = random.Random(12)
        for _ in range(200):
            bmat = [[rng.uniform(0, 1) for _ in range(2)] for _ in range(4)]  # nonnegative native profiles
            g = [rng.uniform(0, 1) for _ in range(4)]
            m = [[sum(g[x] * bmat[x][i] * bmat[x][j] for x in range(4)) for j in range(2)] for i in range(2)]
            if m[0][1] > 1e-12:
                self.assertGreater(m[0][0], 0.0)
                self.assertGreater(m[1][1], 0.0)
        # Signed multipliers tied to one z can cancel the self-terms and leave a pure coincidence template.
        bmat = [[1.0, 1.0], [1.0, 0.0], [0.0, 1.0]]
        g = [1.0, -1.0, -1.0]
        m = [[sum(g[x] * bmat[x][i] * bmat[x][j] for x in range(3)) for j in range(2)] for i in range(2)]
        self.assertEqual(m, [[0.0, 1.0], [1.0, 0.0]])
        # A sign-definite local write is driven by local intensity even with a single active cell.
        a = [0.7, 0.0]
        local_int = [(bmat[x][0] * a[0] + bmat[x][1] * a[1]) ** 2 for x in range(3)]
        self.assertGreater(sum(local_int), 0.0)


class TestReflectionQuantumCorollaries(unittest.TestCase):
    def test_orthogonal_completion_column_identity(self):
        n = 4
        s_full = [[F(0)] * n for _ in range(n)]
        s_full[1][1], s_full[2][2] = F(4, 5), F(1)
        r = assemble(Q_DIAG, s_full, s_full, [[-x for x in row] for row in Q_DIAG])
        self.assertEqual(matmul(transpose(r), r), eye(2 * n))
        q, _, v, _ = blocks(r, n)
        self.assertEqual(
            [[a + b for a, b in zip(ra, rb)] for ra, rb in zip(matmul(transpose(q), q), matmul(transpose(v), v))],
            eye(n),
        )
        self.assertEqual(rank(sub(eye(n), matmul(transpose(q), q))), 2)

    def test_nonorthogonal_involution_does_not_conserve_norm(self):
        r, m = minimal_involution(Q_JORDAN)
        self.assertEqual(matmul(r, r), eye(2 + m))
        self.assertNotEqual(matmul(transpose(r), r), eye(2 + m))
        v = [F(0), F(1), F(0)]
        w = matvec(r, v)
        self.assertNotEqual(sum(x * x for x in w), sum(x * x for x in v))

    def test_unbounded_stiffness_has_unbounded_count(self):
        ell, eps = 0.1, 0.5
        counts = []
        for n in (5, 50, 500):
            lam = list(range(1, n + 1))  # lambda_i -> infinity
            counts.append(sum(1 for x in lam if 1 - math.exp(-2 * ell * x) > eps))
        self.assertEqual(counts, sorted(counts))
        self.assertEqual(counts[2] - counts[1], 450)  # every added stiff mode needs a partner


if __name__ == "__main__":
    unittest.main()
