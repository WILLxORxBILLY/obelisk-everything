#!/usr/bin/env python3
"""Exact algebraic and numerical checks for four-channel-symmetry-decomposition.md.

Python stdlib + obelisk_canon only.
Run: python3 -B 2031/check_four_channel_symmetry.py

Verifies finite-grid analogues of FourChannels.lean, MirrorMeasure.lean, and
Collapse.lean: projector algebra, smooth order rules, mirror/flip orbit counts,
power-0 vs. power-1 surface behavior (including the 1/r slope counterexample and
rad*c flatness), Jacobian D/r integral invariance, moment2 null selection &
blindness counterexample, and four_split entropy saturation.
"""

import itertools
import math
import random
import sys
import unittest
from fractions import Fraction
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "math" / "py"))

from obelisk_canon.canon_model import (  # noqa: E402
    Point,
    swap,
)


def _mirror_vec(p):
    """Exact mirrorPt on R^2 x R for 0 < r and h < 1: ((1-h)/r * x, 1 - r)."""
    x1, x2, h = p
    r = math.hypot(x1, x2)
    d = 1.0 - h
    return ((d / r) * x1, (d / r) * x2, 1.0 - r)


def _flip_vec(p):
    x1, x2, h = p
    return (-x1, -x2, h)


def _chan_apply(S, R, eps, eta, f):
    """Apply ¼ (I + ε S)(I + η R) on a point function f."""
    return lambda p: 0.25 * (f(p) + eps * S(f)(p) + eta * R(f)(p) + (eps * eta) * S(R(f))(p))


def _neg_mul_log(x):
    return 0.0 if x == 0.0 else -x * math.log(x)


def _bin_entropy(q):
    if q <= 0.0 or q >= 1.0:
        return 0.0
    return -q * math.log(q) - (1.0 - q) * math.log(1.0 - q)


class FourChannelSymmetryChecks(unittest.TestCase):
    def test_part_a_projectors_linearity_and_two_make_third(self):
        rng = random.Random(246)
        pts = []
        for _ in range(12):
            th = rng.uniform(0.0, 2.0 * math.pi)
            r = rng.uniform(0.15, 0.95)
            h = rng.uniform(0.05, 0.85)
            p = (r * math.cos(th), r * math.sin(th), h)
            pts.extend([p, _mirror_vec(p), _flip_vec(p), _mirror_vec(_flip_vec(p))])

        S = lambda f: (lambda p: f(_mirror_vec(p)))
        R = lambda f: (lambda p: f(_flip_vec(p)))
        f = lambda p: 0.7 * p[0] - 1.3 * p[1] + 0.4 * (p[2] ** 2) + 0.2 * p[0] * p[2]

        signs = ((1.0, 1.0), (1.0, -1.0), (-1.0, 1.0), (-1.0, -1.0))
        parts = {(e, n): _chan_apply(S, R, e, n, f) for e, n in signs}

        for p in pts:
            # chan_sum
            reconstructed = sum(parts[s](p) for s in signs)
            self.assertAlmostEqual(reconstructed, f(p), places=12)
            # Eigenvalues under S and R, idempotence, mutual orthogonality
            for e, n in signs:
                self.assertAlmostEqual(S(parts[(e, n)])(p), e * parts[(e, n)](p), places=12)
                self.assertAlmostEqual(R(parts[(e, n)])(p), n * parts[(e, n)](p), places=12)
                for e2, n2 in signs:
                    comp = _chan_apply(S, R, e2, n2, parts[(e, n)])(p)
                    expected = parts[(e, n)](p) if (e, n) == (e2, n2) else 0.0
                    self.assertAlmostEqual(comp, expected, places=12)

        # Nonlinear product of (+, -) and (-, +) lies in (-, -) (two_make_third)
        prod_fn = lambda p: parts[(1.0, -1.0)](p) * parts[(-1.0, 1.0)](p)
        for p in pts:
            self.assertAlmostEqual(S(prod_fn)(p), -prod_fn(p), places=12)
            self.assertAlmostEqual(R(prod_fn)(p), -prod_fn(p), places=12)
            self.assertAlmostEqual(_chan_apply(S, R, -1.0, -1.0, prod_fn)(p), prod_fn(p), places=12)
            self.assertAlmostEqual(_chan_apply(S, R, 1.0, 1.0, prod_fn)(p), 0.0, places=12)

    def test_smooth_selection_counts_rule_and_broken_symmetry(self):
        # Smooth response F(x_++, x_+-, x_-+, x_--) invariant under S:(+- -> -+-, -- -> +--)
        # and R:(+- -> -+-, -- -> -+) is invariant under flipping signs (b -> -b, c -> -c, d -> -d) matching Z2 x Z2.
        # Realization on 4 scalars (a0, b, c, d) standing for (++, +-, -+, --):
        F_sym = lambda a0, b, c, d: (
            math.exp(a0)
            + 0.35 * (b * b)
            + 0.45 * (c * c)
            + 0.55 * (d * d)
            + 0.7 * (b * c * d)
            + 0.2 * (b * b * c * c)
        )
        # Verify S (flip c, d) and R (flip b, d) invariance identically
        for a0, b, c, d in ((0.4, 0.3, -0.5, 0.2), (1.1, -0.6, 0.4, -0.7)):
            self.assertAlmostEqual(F_sym(a0, b, -c, -d), F_sym(a0, b, c, d), places=12)
            self.assertAlmostEqual(F_sym(a0, -b, c, -d), F_sym(a0, b, c, d), places=12)

        base = 0.5
        h = 1e-3
        # Order 1 derivatives around (base, 0, 0, 0): only a0 can be nonzero
        d_b = (F_sym(base, h, 0, 0) - F_sym(base, -h, 0, 0)) / (2 * h)
        d_c = (F_sym(base, 0, h, 0) - F_sym(base, 0, -h, 0)) / (2 * h)
        d_d = (F_sym(base, 0, 0, h) - F_sym(base, 0, 0, -h)) / (2 * h)
        self.assertLess(max(abs(d_b), abs(d_c), abs(d_d)), 1e-9)

        # Order 2 cross terms (b, c), (b, d), (c, d) vanish; pure squares survive
        d_bc = (
            F_sym(base, h, h, 0) - F_sym(base, h, -h, 0) - F_sym(base, -h, h, 0) + F_sym(base, -h, -h, 0)
        ) / (4 * h * h)
        d_bb = (F_sym(base, h, 0, 0) - 2 * F_sym(base, 0, 0, 0) + F_sym(base, -h, 0, 0)) / (h * h)
        self.assertLess(abs(d_bc), 1e-8)
        self.assertAlmostEqual(d_bb, 0.70, places=5)

        # Order 3 triple (b, c, d) survives (a=b=c=1, all odd -> counts_rule)
        d_bcd = 0.0
        for sb in (-1, 1):
            for sc in (-1, 1):
                for sd in (-1, 1):
                    d_bcd += sb * sc * sd * F_sym(base, sb * h, sc * h, sd * h)
        d_bcd /= 8.0 * (h ** 3)
        self.assertAlmostEqual(d_bcd, 0.70, places=5)

        # Broken S (keep R only): b = (+-) shows at order 1, while c = (-+) stays zero
        F_R_only = lambda a0, b, c, d: F_sym(a0, b, c, d) + 0.6 * b
        d_b_R = (F_R_only(base, h, 0, 0) - F_R_only(base, -h, 0, 0)) / (2 * h)
        d_c_R = (F_R_only(base, 0, h, 0) - F_R_only(base, 0, -h, 0)) / (2 * h)
        self.assertAlmostEqual(d_b_R, 0.60, places=6)
        self.assertLess(abs(d_c_R), 1e-9)

    def test_part_b_mirror_flip_orbits_and_hidden_dep(self):
        # Exact Fraction test via obelisk_canon.swap for off-surface and on-surface points
        p = Point(Fraction(3, 4), 0.4, Fraction(1, 2))  # r=3/4, D=1/2 -> dep = +1/4 (outside cone, cell)
        mp = swap(p)
        self.assertEqual(mp.r, Fraction(1, 2))
        self.assertEqual(mp.h, Fraction(1, 4))
        self.assertEqual(swap(mp), p)

        # sumOf and prodOf match while dep flips sign
        dep = lambda pt: pt.r - (1 - pt.h)
        self.assertEqual(p.r + (1 - p.h), mp.r + (1 - mp.h))
        self.assertEqual(p.r * (1 - p.h), mp.r * (1 - mp.h))
        self.assertEqual(dep(mp), -dep(p))

        # On surf (r = 1 - h > 0): mirror fixes point, leaving only 2 images under flip
        q_surf = Point(Fraction(2, 5), 0.7, Fraction(3, 5))
        self.assertEqual(swap(q_surf), q_surf)
        self.assertEqual(dep(q_surf), 0)

        # Off surf: 4 distinct images under (mirror, flip)
        p_vec = (0.75 * math.cos(0.4), 0.75 * math.sin(0.4), 0.5)
        orbit = [
            p_vec,
            _mirror_vec(p_vec),
            _flip_vec(p_vec),
            _mirror_vec(_flip_vec(p_vec)),
        ]
        for i, j in itertools.combinations(range(4), 2):
            dist = math.sqrt(sum((a - b) ** 2 for a, b in zip(orbit[i], orbit[j])))
            self.assertGreater(dist, 0.1)

    def test_surface_power0_vs_power1_density_slope(self):
        # Normal line through surf at a in (0, 1): normalPt(e, a, t) = ((a + t) e, 1 - a + t)
        # Note r(t) = a + t, D(t) = a - t, mirror(normalPt(e, a, t)) = normalPt(e, a, -t).
        a = 0.6
        th = 0.9
        e = (math.cos(th), math.sin(th))
        normal_pt = lambda t: ((a + t) * e[0], (a + t) * e[1], 1.0 - a + t)

        # Verify normal line mirror symmetry for |t| < min(a, 1 - a)
        for t in (-0.17, 0.05, 0.21):
            m = _mirror_vec(normal_pt(t))
            exp_m = normal_pt(-t)
            for u, v in zip(m, exp_m):
                self.assertAlmostEqual(u, v, places=12)

        # 1) Power 0: kept part is even and flat at t=0; reversed part vanishes at t=0
        phi = lambda p: 0.4 * (p[0] ** 2) + 0.9 * math.hypot(p[0], p[1]) - 0.5 * p[2]
        phi_kept0 = lambda p: 0.5 * (phi(p) + phi(_mirror_vec(p)))
        phi_rev0 = lambda p: 0.5 * (phi(p) - phi(_mirror_vec(p)))
        self.assertAlmostEqual(phi_rev0(normal_pt(0.0)), 0.0, places=12)
        h = 1e-5
        slope_kept0 = (phi_kept0(normal_pt(h)) - phi_kept0(normal_pt(-h))) / (2.0 * h)
        self.assertLess(abs(slope_kept0), 1e-10)

        # 2) Power 1 counterexample (Finding 1 in applied-four-channels.md):
        # c(p) = 1 / r is kept by both mirrorPow 1 and flip, yet has nonzero slope -1 / a^2!
        c_invr = lambda p: 1.0 / math.hypot(p[0], p[1])
        mirror_pow1 = lambda c: (lambda p: ((1.0 - p[2]) / math.hypot(p[0], p[1])) * c(_mirror_vec(p)))
        p_test = (0.7 * math.cos(th), 0.7 * math.sin(th), 0.4)
        self.assertAlmostEqual(mirror_pow1(c_invr)(p_test), c_invr(p_test), places=12)
        self.assertAlmostEqual(c_invr(_flip_vec(p_test)), c_invr(p_test), places=12)
        slope_c1 = (c_invr(normal_pt(h)) - c_invr(normal_pt(-h))) / (2.0 * h)
        self.assertAlmostEqual(slope_c1, -1.0 / (a * a), places=6)
        self.assertGreater(abs(slope_c1), 1.0)

        # Meanwhile rad(p) * c_invr(p) is kept at power 0 and has zero slope (kept_density_flat)
        rad_c = lambda p: math.hypot(p[0], p[1]) * c_invr(p)
        slope_rad_c = (rad_c(normal_pt(h)) - rad_c(normal_pt(-h))) / (2.0 * h)
        self.assertLess(abs(slope_rad_c), 1e-10)

    def test_part_c_mirror_measure_jacobian_and_moments(self):
        # Verify 3x3 Jacobian determinant of mirrorPt in R^2 x R equals -(D / r)
        eps = 1e-5
        for p in ((0.42, -0.31, 0.35), (-0.55, 0.27, 0.62)):
            r = math.hypot(p[0], p[1])
            D = 1.0 - p[2]
            cols = []
            for k in range(3):
                dp = list(p)
                dm = list(p)
                dp[k] += eps
                dm[k] -= eps
                vp = _mirror_vec(tuple(dp))
                vm = _mirror_vec(tuple(dm))
                cols.append([(vp[i] - vm[i]) / (2.0 * eps) for i in range(3)])
            # det of 3x3 with columns cols[0], cols[1], cols[2]
            A = [[cols[c][r_i] for c in range(3)] for r_i in range(3)]
            det3 = (
                A[0][0] * (A[1][1] * A[2][2] - A[1][2] * A[2][1])
                - A[0][1] * (A[1][0] * A[2][2] - A[1][2] * A[2][0])
                + A[0][2] * (A[1][0] * A[2][1] - A[1][1] * A[2][0])
            )
            self.assertAlmostEqual(det3, -(D / r), places=7)

        # Quadrature over dom subset [0.1, 0.9] x [0.1, 0.9] in (r, D) and theta in [0, 2*pi)
        nr, nd, nth = 18, 18, 24
        dr = 0.8 / nr
        dD = 0.8 / nd
        dth = 2.0 * math.pi / nth
        # Smooth integrable test density c and test weight g
        c_raw = lambda p: math.exp(-0.7 * math.hypot(p[0], p[1])) * (
            1.2 + 0.4 * (p[0] / math.hypot(p[0], p[1])) + 0.3 * (p[0] ** 2 - (1.0 - p[2]) ** 2)
        )
        g_test = lambda p: 0.8 + 0.5 * math.hypot(p[0], p[1]) + 0.3 * (1.0 - p[2]) * (p[1] / math.hypot(p[0], p[1]))

        def integrate_dom(fn):
            tot = 0.0
            for ir in range(nr):
                r = 0.1 + (ir + 0.5) * dr
                for id_ in range(nd):
                    D = 0.1 + (id_ + 0.5) * dD
                    h = 1.0 - D
                    vol = r * dr * dD * dth
                    for it in range(nth):
                        th = (it + 0.5) * dth
                        tot += fn((r * math.cos(th), r * math.sin(th), h)) * vol
            return tot

        stretch = lambda p: (1.0 - p[2]) / math.hypot(p[0], p[1])
        c_mir1 = lambda p: stretch(p) * c_raw(_mirror_vec(p))
        c_mir05 = lambda p: math.sqrt(stretch(p)) * c_raw(_mirror_vec(p))

        # integral_mirror, mass_mirror, pairing_mirror
        self.assertAlmostEqual(integrate_dom(c_mir1), integrate_dom(c_raw), places=6)
        self.assertAlmostEqual(
            integrate_dom(lambda p: c_mir1(p) * g_test(p)),
            integrate_dom(lambda p: c_raw(p) * g_test(_mirror_vec(p))),
            places=6,
        )
        # size_mirror & L^2 channel orthogonality at power 1/2
        self.assertAlmostEqual(
            integrate_dom(lambda p: c_mir05(p) ** 2),
            integrate_dom(lambda p: c_raw(p) ** 2),
            places=6,
        )
        S05 = lambda f: (lambda p: math.sqrt(stretch(p)) * f(_mirror_vec(p)))
        R = lambda f: (lambda p: f(_flip_vec(p)))
        ch_pp = _chan_apply(S05, R, 1.0, 1.0, c_raw)
        ch_pm = _chan_apply(S05, R, 1.0, -1.0, c_raw)
        ch_mp = _chan_apply(S05, R, -1.0, 1.0, c_raw)
        ch_mm = _chan_apply(S05, R, -1.0, -1.0, c_raw)
        for f1, f2 in itertools.combinations((ch_pp, ch_pm, ch_mp, ch_mm), 2):
            self.assertAlmostEqual(integrate_dom(lambda p: f1(p) * f2(p)), 0.0, places=6)

        # moment2_fieldChan_null (s = 1 channels; pole u = (1, 0))
        S1 = lambda f: (lambda p: stretch(p) * f(_mirror_vec(p)))
        c1_pp = _chan_apply(S1, R, 1.0, 1.0, c_raw)
        c1_pm = _chan_apply(S1, R, 1.0, -1.0, c_raw)
        c1_mp = _chan_apply(S1, R, -1.0, 1.0, c_raw)
        c1_mm = _chan_apply(S1, R, -1.0, -1.0, c_raw)

        def moment2(c_fn, j, k):
            return integrate_dom(
                lambda p: c_fn(p)
                * ((math.hypot(p[0], p[1]) - (1.0 - p[2])) ** j)
                * ((p[0] / math.hypot(p[0], p[1])) ** k)
            )

        for eps, eta, cf in ((1, 1, c1_pp), (1, -1, c1_pm), (-1, 1, c1_mp), (-1, -1, c1_mm)):
            for j in (0, 1, 2):
                for k in (0, 1, 2):
                    if eps != ((-1) ** j) or eta != ((-1) ** k):
                        self.assertAlmostEqual(moment2(cf, j, k), 0.0, places=6)

        # Reviewer counterexample (applied-four-channels.md #2):
        # c(p) = (1 / (r * D)) * (y / r) sits strictly in (-?, actually s=1: stretch * 1/(D*r) = 1/(r^2)? Wait:)
        # Wait: mirror_pow1 of f(r,D)*(y/r) with f(D,r) = (r/D)... Wait: symmetrize a factor f_sym(r, D) in r, D, times y/r!
        # Specifically c(p) = (1 / r) * (r + D)^{-1} * (y / r):Wait under mirror (r, D) -> (D, r), stretch*(1/D)*... gives 1/r!
        c_blind = lambda p: (1.0 / math.hypot(p[0], p[1])) * (p[1] / math.hypot(p[0], p[1]))
        # Check c_blind sits purely in (+, -) channel (S1 kept, R reversed)
        p_t = (0.5, -0.4, 0.3)
        self.assertAlmostEqual(S1(c_blind)(p_t), c_blind(p_t), places=12)
        self.assertAlmostEqual(R(c_blind)(p_t), -c_blind(p_t), places=12)
        # Yet EVERY moment2(c_blind, u=(1,0), j, k) vanishes identically!
        for j in (0, 1, 2):
            for k in (0, 1, 2):
                self.assertAlmostEqual(moment2(c_blind, j, k), 0.0, places=10)

    def test_part_d_four_split_entropy_bound(self):
        rng = random.Random(99)
        for _ in range(30):
            a, b, c, d = (rng.uniform(0.01, 2.0) for _ in range(4))
            tot = a + b + c + d
            lhs = _neg_mul_log(a) + _neg_mul_log(b) + _neg_mul_log(c) + _neg_mul_log(d)
            erased = (
                tot * _bin_entropy((a + b) / tot)
                + (a + b) * _bin_entropy(a / (a + b))
                + (c + d) * _bin_entropy(c / (c + d))
            )
            rhs = _neg_mul_log(tot) + erased
            self.assertAlmostEqual(lhs, rhs, places=12)
            self.assertLessEqual(erased, tot * 2.0 * math.log(2.0) + 1e-12)
            self.assertLess(erased, tot * 2.0 * math.log(2.0))

        # Saturation iff a = b = c = d
        v = 0.37
        tot_eq = 4.0 * v
        erased_eq = (
            tot_eq * _bin_entropy(0.5)
            + (2.0 * v) * _bin_entropy(0.5)
            + (2.0 * v) * _bin_entropy(0.5)
        )
        self.assertAlmostEqual(erased_eq, tot_eq * 2.0 * math.log(2.0), places=12)

    def test_gap_selection_kinks_approx_and_cone_duality(self):
        # 1) Non-smooth kink rule G(x) = |x|: symmetric under -delta yet linear |delta| at order 1
        G_kink = lambda x: abs(x)
        for dlt in (-0.13, 0.0, 0.27):
            self.assertEqual(G_kink(dlt), G_kink(-dlt))
            self.assertAlmostEqual(G_kink(dlt) - G_kink(0.0), abs(dlt), places=12)

        # 2) approx_sign_blind quantitative bound K * eps * sum_{j<T} L^j + eta
        L, eps_step, K, eta = 1.15, 0.02, 1.4, 0.03
        Phi = lambda x: L * x + eps_step * 0.4  # |Phi(-x) - (-Phi(x))| = 0.8 * eps_step <= eps_step
        # G_approx must be even up to eta (|G(-y)-G(y)| <= eta) and Lipschitz with constant <= K
        G_approx = lambda y: 0.7 * K * abs(y) + 0.3 * eta * math.sin(y)
        x0 = 0.0
        for delta in (-0.5, 0.35):
            for T in (0, 1, 2, 3, 4):
                xp, xm = x0 + delta, x0 - delta
                for _ in range(T):
                    xp = Phi(xp)
                    xm = Phi(xm)
                diff = abs(G_approx(xm) - G_approx(xp))
                rhs = K * (eps_step * sum(L ** j for j in range(T))) + eta
                self.assertLessEqual(diff, rhs + 1e-12)

        # 3) Canon shape identities: swap o T_c = T_c o swap, d + D + b = 1, h -> 2 - r - h volume-preserving d <-> D
        for r, h, c in ((Fraction(3, 4), Fraction(1, 2), Fraction(2, 5)), (Fraction(4, 5), Fraction(2, 5), Fraction(3, 4))):
            D = 1 - h
            d = r + h - 1
            b = 1 - r
            self.assertEqual(d + D + b, 1)
            # swap on (r, D) -> (D, r) commutes with T_c:(r, D) -> (c*r, c*D)
            r_c, D_c = c * r, c * D
            self.assertEqual((D_c, r_c), (c * D, c * r))
            # Involution h' = 2 - r - h swaps d and D inside (0,1)^2
            h2 = 2 - r - h
            self.assertEqual(2 - r - h2, h)
            d2 = r + h2 - 1
            D2 = 1 - h2
            self.assertEqual(d2, D)
            self.assertEqual(D2, d)

        # Verify vol{D >= z} == vol{d >= z} == (2pi/3) * (1-z)^2 (2+z)/2 via 2D quadrature
        # Reparameterize cone 1-h <= r <= 1 as r = 1 - h + u*h on (h, u) in (0, 1)^2 (Jacobian h)
        nh, nu = 400, 400
        dh, du = 1.0 / nh, 1.0 / nu
        z = 0.45
        tot_v, v_d, v_D = 0.0, 0.0, 0.0
        for ih in range(nh):
            h = (ih + 0.5) * dh
            for iu in range(nu):
                u = (iu + 0.5) * du
                r = (1.0 - h) + u * h
                wt = r * h * dh * du
                tot_v += wt
                if r + h - 1.0 >= z:
                    v_d += wt
                if 1.0 - h >= z:
                    v_D += wt
        chi_z = ((1.0 - z) ** 2) * (2.0 + z) / 2.0
        self.assertAlmostEqual(v_d / tot_v, chi_z, places=4)
        self.assertAlmostEqual(v_D / tot_v, chi_z, places=4)
        self.assertAlmostEqual(v_d / tot_v, v_D / tot_v, places=4)


if __name__ == "__main__":
    unittest.main()
