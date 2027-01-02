"""Checks for DECISION-FIXED-CELLS.md: how far round the compass anything travelling downstream can get while
staying in reality. Agent-written 2026-11-09. Standard library only."""
import math
import random
import unittest


def n_round(x, z):
    return math.hypot(x, z)


def n_square(x, z):
    return max(abs(x), abs(z))


def downstream(p, q, norm):
    """q is downstream of p: q - p lies in the closed future cone of the norm."""
    return q[0] - p[0] >= norm(q[1] - p[1], q[2] - p[2]) - 1e-12


def in_reality(p, norm):
    return p[0] >= 0 and norm(p[1], p[2]) > p[0]


def angle(p, q):
    a = math.atan2(p[2], p[1]) - math.atan2(q[2], q[1])
    return abs((a + math.pi) % (2 * math.pi) - math.pi)


class AcrossTheCompass(unittest.TestCase):

    def test_T1_round_nothing_downstream_in_reality_is_a_quarter_turn_or_more_away(self):
        """Theorem: p, q in reality and p <= q imply |theta_q - theta_p| < 90 degrees, indeed
        cos(theta_q - theta_p) > D_p D_q / (rho_p rho_q)."""
        rng = random.Random(41)
        checked = 0
        widest = 0.0
        for _ in range(200000):
            dp = rng.uniform(0, 2)
            rp = dp + rng.uniform(1e-3, 3)
            tp = rng.uniform(-math.pi, math.pi)
            p = (dp, rp * math.cos(tp), rp * math.sin(tp))
            dd = rng.uniform(0, 6)
            lat = dd * rng.random() ** 0.5
            a = rng.uniform(-math.pi, math.pi)
            q = (dp + dd, p[1] + lat * math.cos(a), p[2] + lat * math.sin(a))
            if not (downstream(p, q, n_round) and in_reality(q, n_round)):
                continue
            checked += 1
            ang = angle(p, q)
            widest = max(widest, ang)
            self.assertLess(ang, math.pi / 2)
            rq = math.hypot(q[1], q[2])
            self.assertGreater(math.cos(ang), p[0] * q[0] / (rp * rq) - 1e-12)
        self.assertGreater(checked, 20000)
        self.assertGreater(math.degrees(widest), 60)       # the sample does reach wide angles

    def test_T2_any_section_nothing_downstream_in_reality_lies_in_the_opposite_direction(self):
        rng = random.Random(42)
        for norm in (n_round, n_square):
            for _ in range(20000):
                dp = rng.uniform(0, 2)
                a = rng.uniform(-math.pi, math.pi)
                ux, uz = math.cos(a), math.sin(a)
                s = (dp + rng.uniform(1e-3, 3)) / norm(ux, uz)
                p = (dp, s * ux, s * uz)
                k = rng.uniform(0.01, 50)
                dq = rng.uniform(0, 500)
                q = (dq, -k * p[1], -k * p[2])
                if in_reality(q, norm):
                    self.assertFalse(downstream(p, q, norm))

    def test_T3_square_section_the_quarter_turn_bound_is_specific_to_the_round_cone(self):
        """With a square cross-section a downstream pair in reality can be more than 90 degrees apart
        (here 110.9), so the 90 degree bound needs the round section; the opposite direction
        stays out of reach (T2)."""
        p = (0.0, 1.0, 0.1)                 # at A's level, direction 5.7 degrees
        q = (9.95, -5.0, 10.0)              # direction 116.6 degrees; N(q - p) = 9.9 <= 9.95 < N(q) = 10
        self.assertTrue(in_reality(p, n_square))
        self.assertTrue(in_reality(q, n_square))
        self.assertTrue(downstream(p, q, n_square))
        self.assertGreater(math.degrees(angle(p, q)), 110.0)


if __name__ == "__main__":
    unittest.main()
