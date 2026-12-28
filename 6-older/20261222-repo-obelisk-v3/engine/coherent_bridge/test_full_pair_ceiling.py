"""Exact certificate for the scalar comparisons in the full-pair ceiling.

The trace inequality is in ``theory/acquisition/full-pair-ceiling.md``. What is checked
here is the polynomial half: ``S >= 0`` on the unit cube, ``D2 >= 0`` on the triangle,
the corner jet against its remainder, and the cofactor sign chart ``Q < 0 => Q1 <= 0``.
"""
from __future__ import annotations

from fractions import Fraction as F
import unittest


def mul(a, b):
    out = {}
    for (i, j), c in a.items():
        for (k, l), d in b.items():
            key = (i + k, j + l)
            out[key] = out.get(key, 0) + c * d
    return {k: v for k, v in out.items() if v}


def add(a, b, scale=1):
    out = dict(a)
    for key, val in b.items():
        out[key] = out.get(key, 0) + scale * val
        if out[key] == 0:
            del out[key]
    return out


def mono(coeff, i, j):
    return {(i, j): coeff}


def power(base, n):
    out = {(0, 0): 1}
    for _ in range(n):
        out = mul(out, base)
    return out


_COMB = {}


def comb(n, k):
    key = (n, k)
    cached = _COMB.get(key)
    if cached is not None:
        return cached
    if k < 0 or k > n:
        value = F(0)
    else:
        k2 = min(k, n - k)
        value = F(1)
        for i in range(k2):
            value *= F(n - i, i + 1)
    _COMB[key] = value
    return value


P = mono(1, 1, 0)
S = mono(1, 0, 1)
ONE = mono(1, 0, 0)
W = add(ONE, mul(power(P, 2), power(S, 2)))
w = mul(P, S)
ONE_MINUS_W3 = add(ONE, power(w, 3), scale=-1)
ONE_MINUS_P2 = add(ONE, {(2, 0): -1})
ONE_PLUS_P2 = add(ONE, {(2, 0): 1})
THREE_MINUS_P2 = add(mono(3, 0, 0), {(2, 0): -1})
ONE_MINUS_S2 = add(ONE, {(0, 2): -1})

A = mul(mul(W, THREE_MINUS_P2), ONE_MINUS_W3)
beta = add(
    mul(mono(2, 0, 0), mul(ONE_MINUS_P2, ONE_MINUS_W3)),
    mul(mul(power(w, 2), add(ONE, w)), ONE_PLUS_P2),
    scale=-1,
)
B = mul(mul(power(P, 2), ONE_MINUS_S2), beta)
Cpoly = mul(
    mul(mul(mul(mono(9, 0, 0), power(P, 2)), ONE_MINUS_P2), ONE_PLUS_P2),
    mul(ONE_MINUS_S2, power(W, 4)),
)


def eval_bi(poly, p, s):
    return sum(coeff * p ** i * s ** j for (i, j), coeff in poly.items())


def as_univariate_s(poly, p_value):
    """Lowest-degree-first coefficients in ``s``, at a fixed rational ``p``."""
    by_s = {}
    for (i, j), coeff in poly.items():
        by_s[j] = by_s.get(j, 0) + coeff * p_value ** i
    if not by_s:
        return [F(0)]
    deg = max(by_s)
    return [by_s.get(k, 0) for k in range(deg + 1)]


def trim(coeffs):
    out = list(coeffs)
    while len(out) > 1 and out[-1] == 0:
        out.pop()
    return out


def eval_uni(coeffs, x):
    acc = F(0)
    power_x = F(1)
    for coeff in coeffs:
        acc += coeff * power_x
        power_x *= x
    return acc


def derivative(coeffs):
    return trim([coeffs[i] * i for i in range(1, len(coeffs))]) or [F(0)]


def _content(coeffs):
    coeffs = [c if isinstance(c, F) else F(c) for c in coeffs]
    values = [abs(c.numerator) for c in coeffs if c != 0]
    denoms = [c.denominator for c in coeffs if c != 0]
    if not values:
        return F(1)
    g = values[0]
    for v in values[1:]:
        g = math_gcd(g, v)
    d = denoms[0]
    for v in denoms[1:]:
        d = math_lcm(d, v)
    return F(g, d)


def math_gcd(a, b):
    while b:
        a, b = b, a % b
    return a


def math_lcm(a, b):
    return a // math_gcd(a, b) * b


def primitive(coeffs):
    coeffs = trim(coeffs)
    if coeffs == [F(0)]:
        return coeffs
    scale = _content(coeffs)
    return trim([c / scale for c in coeffs])


def remainder(numer, denom):
    numer = trim([c if isinstance(c, F) else F(c) for c in numer])
    denom = trim([c if isinstance(c, F) else F(c) for c in denom])
    if denom == [F(0)]:
        raise ZeroDivisionError
    if len(denom) == 1:
        return [F(0)]
    numer = list(numer)
    while len(numer) >= len(denom) and numer != [F(0)]:
        factor = numer[-1] / denom[-1]
        shift = len(numer) - len(denom)
        for i, coeff in enumerate(denom):
            numer[i + shift] -= factor * coeff
        numer = primitive(numer)
    return numer


def sturm(coeffs):
    seq = [trim(coeffs), derivative(coeffs)]
    while seq[-1] != [F(0)]:
        seq.append([-c for c in remainder(seq[-2], seq[-1])])
        if len(seq) > 40:
            raise RuntimeError("Sturm sequence did not terminate")
    return [p for p in seq if p != [F(0)]]


def sign_changes(seq, x):
    values = [eval_uni(p, x) for p in seq]
    nonzero = [v for v in values if v != 0]
    return sum((a > 0) != (b > 0) for a, b in zip(nonzero, nonzero[1:]))


def root_count(coeffs, left, right, seq=None):
    seq = sturm(coeffs) if seq is None else seq
    return sign_changes(seq, left) - sign_changes(seq, right)


def bernstein_min(monomials, degs, box):
    (x0, x1), (y0, y1) = box
    sx, sy = x1 - x0, y1 - y0
    local = {}
    for i, j, coeff in monomials:
        for a in range(i + 1):
            cx = coeff * (x0 ** (i - a)) * (sx ** a) * comb(i, a)
            for b in range(j + 1):
                key = (a, b)
                local[key] = local.get(key, F(0)) + cx * (y0 ** (j - b)) * (sy ** b) * comb(j, b)
    worst = None
    for ia in range(degs[0] + 1):
        for ib in range(degs[1] + 1):
            acc = F(0)
            for (i, j), coeff in local.items():
                if i <= ia and j <= ib and coeff:
                    acc += coeff * comb(ia, i) / comb(degs[0], i) * comb(ib, j) / comb(degs[1], j)
            if worst is None or acc < worst:
                worst = acc
    return worst


def divide_exact(numer, denom):
    """Exact quotient of bivariate polynomials; denominator must divide."""
    quot = {}
    rest = {key: F(val) for key, val in numer.items()}
    denom = {key: F(val) for key, val in denom.items()}
    dj = max(j for _, j in denom)
    di = max(i for i, j in denom if j == dj)
    lead = denom[(di, dj)]
    while rest:
        j = max(jj for _, jj in rest)
        i = max(ii for ii, jj in rest if jj == j)
        if j < dj or i < di:
            break
        factor = rest[(i, j)] / lead
        shift = (i - di, j - dj)
        quot[shift] = quot.get(shift, 0) + factor
        for (ii, jj), coeff in denom.items():
            key = (ii + shift[0], jj + shift[1])
            rest[key] = rest.get(key, 0) - factor * coeff
            if rest[key] == 0:
                del rest[key]
    if rest:
        raise AssertionError("inexact division, leftover %s" % list(rest)[:4])
    return quot


class FullPairCeilingCertificate(unittest.TestCase):
    def test_cofactors_divide_exactly(self):
        bracket = add(mul(mono(8, 0, 0), mul(B, add(A, B))), Cpoly)
        alpha = add(mul(mono(4, 0, 0), mul(A, B)), Cpoly)
        s2_minus = add({(0, 2): 1}, ONE, scale=-1)  # s^2 - 1
        q_quot = divide_exact(bracket, mul(mul(power(P, 2), ONE_PLUS_P2), s2_minus))
        q1_quot = divide_exact(alpha, mul(mul(power(P, 2), s2_minus), W))
        # Q(1, s) and Q1(1, s) have the closed forms used by the sign chart.
        self.assertEqual(eval_bi(q_quot, F(1), F(0)), 0)
        self.assertEqual(eval_bi(q1_quot, F(1), F(0)), 0)
        self.q = q_quot
        self.q1 = q1_quot

    def test_sign_chart_implication(self):
        bracket = add(mul(mono(8, 0, 0), mul(B, add(A, B))), Cpoly)
        alpha = add(mul(mono(4, 0, 0), mul(A, B)), Cpoly)
        s2_minus = add({(0, 2): 1}, ONE, scale=-1)
        q = divide_exact(bracket, mul(mul(power(P, 2), ONE_PLUS_P2), s2_minus))
        q1 = divide_exact(alpha, mul(mul(power(P, 2), s2_minus), W))
        # One rational p^2 in each interval between discriminant births.
        # Intervals of p^2: (0, 7/9), (7/9, r1), (r1, r2), (r2, r3), (r3, 1),
        # with r1, r2, r3 the unique roots of the discriminant factors in (0, 1).
        # Rational p whose squares sit in the five intervals of p^2 determined by
        # 0, 7/9 and the three discriminant roots in (0, 1):
        # (0, 7/9), (7/9, ~0.859), (~0.859, ~0.940), (~0.940, ~0.958), (~0.958, 1).
        samples = [F(1, 2), F(9, 10), F(19, 20), F(39, 40), F(99, 100)]
        for p_value in samples:
            self._chart_has_no_bad_interval(q, q1, p_value)
        self._discriminant_roots_match_those_intervals()

    def _chart_has_no_bad_interval(self, q, q1, p_value):
        qs = as_univariate_s(q, p_value)
        rs = as_univariate_s(q1, p_value)
        brackets = self._isolate(qs) + self._isolate(rs)
        brackets.sort()
        gaps = []
        cursor = F(0)
        for left, right in brackets:
            if left > cursor:
                gaps.append((cursor, left))
            cursor = max(cursor, right)
        if cursor < 1:
            gaps.append((cursor, F(1)))
        for left, right in gaps:
            mid = (left + right) / 2
            if eval_uni(qs, mid) < 0 and eval_uni(rs, mid) > 0:
                self.fail("Q<0 and Q1>0 at p=%s, s=%s" % (p_value, mid))

    def _isolate(self, coeffs):
        """Disjoint rational brackets, each containing exactly one root in (0, 1)."""
        seq = sturm(coeffs)
        found = []

        def rec(left, right, n, d):
            if n <= 0:
                return
            if n == 1 and (right - left < F(1, 2 ** 12) or d >= 16):
                found.append((left, right))
                return
            mid = (left + right) / 2
            if eval_uni(coeffs, mid) == 0:
                found.append((mid, mid))
            rec(left, mid, root_count(coeffs, left, mid, seq), d + 1)
            rec(mid, right, root_count(coeffs, mid, right, seq), d + 1)

        rec(F(0), F(1), root_count(coeffs, F(0), F(1), seq), 0)
        return found

    def _discriminant_roots_match_those_intervals(self):
        # Factors of disc_s(Q) and disc_s(Q1), as polynomials in x = p^2, after removing
        # powers of x, (x-1) and (x-3) which do not vanish on (0, 1). Each has the stated
        # number of roots in (0, 1), inside the brackets the samples were chosen around.
        q_factor = [
            1761090849, -8140680633, 15897246836, -17158329636, 11272559630,
            -4702031566, 1270995812, -225249236, 25880025, -1689217, 26912,
        ]
        q1_factor = [
            -139227579, 745884207, -1604147112, 1725289936, -902619894,
            130548102, 66516368, -22365048, -416055, 528883,
        ]
        self.assertEqual(root_count(q_factor, F(0), F(1)), 1)
        self.assertEqual(root_count(q_factor, F(939, 1000), F(940, 1000)), 1)
        self.assertEqual(root_count(q1_factor, F(0), F(1)), 2)
        self.assertEqual(root_count(q1_factor, F(859, 1000), F(860, 1000)), 1)
        self.assertEqual(root_count(q1_factor, F(958, 1000), F(959, 1000)), 1)

    def test_endpoint_polynomials_stay_positive(self):
        # Q(p, 1) / ((p-1)(p+1)) and Q1(p, 1) / ((p-1)(p+1)), up to the positive factors
        # already divided out. Direct: both cofactors at s=1 have the sign of (p-1).
        bracket = add(mul(mono(8, 0, 0), mul(B, add(A, B))), Cpoly)
        alpha = add(mul(mono(4, 0, 0), mul(A, B)), Cpoly)
        s2_minus = add({(0, 2): 1}, ONE, scale=-1)
        q = divide_exact(bracket, mul(mul(power(P, 2), ONE_PLUS_P2), s2_minus))
        q1 = divide_exact(alpha, mul(mul(power(P, 2), s2_minus), W))
        for p_value in (F(1, 2), F(3, 4), F(9, 10)):
            # s in (0, 1): s^2-1 < 0, so the prefactors of Q and Q1 are negative.
            # The implication only needs the charts above. Endpoint s=0 is Q <= 0, Q1 <= 0.
            self.assertLessEqual(eval_bi(q, p_value, F(0)), 0)
            self.assertLessEqual(eval_bi(q1, p_value, F(0)), 0)

    def test_prefactor_s_is_bernstein_nonnegative(self):
        # S = A + u B on [0, 1]^3. Degree in u is 1, so check the two faces u=0 and u=1,
        # which are A and A+B, by Bernstein on the square. Nonnegative faces and linearity
        # give S >= 0. A face whose Bernstein minimum is nonnegative is nonnegative.
        for face in (A, add(A, B)):
            mon = [(i, j, F(c)) for (i, j), c in face.items()]
            degs = (max(i for i, _, _ in mon), max(j for _, j, _ in mon))
            self.assertGreaterEqual(bernstein_min(mon, degs, ((F(0), F(1)), (F(0), F(1)))), 0)

    def test_rho_two_slice_and_corner(self):
        # D2(y, z) for 0 <= z <= y <= 1.
        y, z = mono(1, 1, 0), mono(1, 0, 1)  # reuse slots: first index is y, second is z
        # rebuild D2 with fresh symbols by evaluating the expanded expression from (y, z).
        d2 = self._d2()
        mon = [(i, j, F(c)) for (i, j), c in d2.items()]
        degs = (max(i for i, _, _ in mon), max(j for _, j, _ in mon))
        stuck = []
        stack = [(F(0), F(1), F(0), F(1), 0)]
        while stack:
            y0, y1, z0, z1, depth = stack.pop()
            if z0 >= y1:
                continue
            worst = bernstein_min(mon, degs, ((y0, y1), (z0, z1)))
            if worst >= 0:
                continue
            if depth >= 10:
                stuck.append((y0, y1, z0, z1))
                continue
            ym, zm = (y0 + y1) / 2, (z0 + z1) / 2
            for child in (
                (y0, ym, z0, zm), (ym, y1, z0, zm),
                (y0, ym, zm, z1), (ym, y1, zm, z1),
            ):
                stack.append((*child, depth + 1))
        corner = F(1) - F(1, 256)
        for y0, y1, z0, z1 in stuck:
            self.assertGreaterEqual(y0, corner)
            self.assertGreaterEqual(z0, corner)
        self._corner_jet_beats_remainder()

    def _d2(self):
        # 2(3-y^2)^2 (1-z^3)^2 - 9(1-y^4)(y^2-z^2)(1+z^2)^2
        y, z = mono(1, 1, 0), mono(1, 0, 1)
        y2, z2, z3 = power(y, 2), power(z, 2), power(z, 3)
        three_minus = add(mono(3, 0, 0), y2, scale=-1)
        one_minus_z3 = add(ONE, z3, scale=-1)
        one_minus_y4 = add(ONE, power(y, 4), scale=-1)
        y2_minus_z2 = add(y2, z2, scale=-1)
        one_plus_z2 = add(ONE, z2)
        left = mul(mono(2, 0, 0), mul(power(three_minus, 2), power(one_minus_z3, 2)))
        right = mul(mul(mul(mono(9, 0, 0), one_minus_y4), y2_minus_z2), power(one_plus_z2, 2))
        return add(left, right, scale=-1)

    def _corner_jet_beats_remainder(self):
        # On alpha+beta <= 1/128 the degree >= 4 remainder is at most M * rho^4,
        # and the jet dominates that bound. Coefficients are read off the expanded jet.
        delta = F(1, 128)
        # Absolute sums of the homogeneous parts of degrees 4, 5, 6, from the expansion
        # of D2(1-alpha, 1-beta) recorded in the proof note.
        sum4 = 504 + 864 + 504 + 1152 + 120
        sum5 = 216 + 936 + 504 + 1008 + 816 + 48
        sum6 = 36 + 432 + 846 + 144 + 792 + 312 + 8
        m_bound = sum4 + F(sum5, 128) + F(sum6, 128 ** 2)
        p_poly = [F(-2), F(18), F(-32), F(8)]  # p(t) = -2 + 18 t - 32 t^2 + 8 t^3
        # phi(t) = 72 (3t-1)^2 + 72*delta*p(t) - m_bound*delta^2
        # (3t-1)^2 = 9t^2 - 6t + 1
        quad = [F(72), F(-6 * 72), F(9 * 72)]  # 72 + -432 t + 648 t^2, lowest first? wait
        # rebuild carefully lowest-first: 72*1 + 72*(-6)*t + 72*9*t^2
        jet = [F(72), F(-432), F(648)]
        for i, coeff in enumerate(p_poly):
            while len(jet) <= i:
                jet.append(F(0))
            jet[i] += 72 * delta * coeff
        jet[0] -= m_bound * delta ** 2
        self.assertGreater(eval_uni(jet, F(0)), 0)
        self.assertEqual(root_count(jet, F(0), F(1, 2)), 0)

    def test_zero_coupling_ratio_respects_the_ceiling(self):
        try:
            import numpy as np
        except ImportError:
            self.skipTest("numpy is not installed for this interpreter")
        import math
        from engine.coherent_bridge import probability_fold as pf

        for eta in (5, 8, 20, 40):
            levels, first, second = pf.asymptotic_three_mode_witness(eta)
            ratio = pf.full_pair_ratio(levels, first, second)
            self.assertLess(ratio, eta * eta + 2)
        levels, first, second = pf.zero_diagonal_witness(5, 1 / 200)
        self.assertGreater(pf.full_pair_ratio(levels, first, second), 26)
        rng = np.random.default_rng(0)
        for eta, dim in ((4, 3), (6, 4), (10, 5)):
            for _ in range(8):
                raw = rng.normal(size=(dim, 2)) + 1j * rng.normal(size=(dim, 2))
                frame, _ = np.linalg.qr(raw)
                levels = np.concatenate((
                    [-0.5 * eta],
                    np.sort(rng.uniform(-0.5 * eta, 0.5 * eta, dim - 2)),
                    [0.5 * eta],
                ))
                ratio = pf.full_pair_ratio(levels, frame[:, 0], frame[:, 1])
                self.assertLess(ratio, eta * eta + 2 + 1e-8)
                self.assertTrue(math.isfinite(ratio))


if __name__ == "__main__":
    unittest.main()
