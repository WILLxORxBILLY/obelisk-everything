"""Checks for R8 of notes/model-update-20261109/THE-THREAD-PROVED.md: the divergence route by which the
order acts on reality. Agent-written 2026-11-09. Standard library only.

Two settings:
1. Continuum, one slice: point contents inside the cone's cross-section, a 2-D Gauss field in reality.
2. Discrete, in time: Maxwell's equations in 2+1 dimensions on a Yee grid (Ex, Ey, Bz), units c = dx = 1.
   The order is a square growing with the grid's own signal speed. D-5 leaves the cone's shape open, and R2
   holds for every norm, so the grid's square cone is a legitimate case.
"""
import math
import random
import unittest


# ------------------------------------------------------------------ 1. one slice, continuum
def coulomb_2d(charges, x, z):
    ex = ez = 0.0
    for (q, cx, cz) in charges:
        dx, dz = x - cx, z - cz
        r2 = dx * dx + dz * dz
        ex += q * dx / (2 * math.pi * r2)
        ez += q * dz / (2 * math.pi * r2)
    return ex, ez


def flux_through_circle(charges, radius, n=20000):
    total = 0.0
    for k in range(n):
        a = 2 * math.pi * (k + 0.5) / n
        x, z = radius * math.cos(a), radius * math.sin(a)
        ex, ez = coulomb_2d(charges, x, z)
        total += (ex * math.cos(a) + ez * math.sin(a)) * radius * (2 * math.pi / n)
    return total


class OneSlice(unittest.TestCase):

    def setUp(self):
        rng = random.Random(11)
        self.cross_section = 1.0                         # the cone's cross-section at this depth: rho < c D = 1
        self.charges = []
        for _ in range(12):
            r = self.cross_section * math.sqrt(rng.random()) * 0.95
            a = rng.uniform(0, 2 * math.pi)
            self.charges.append((rng.uniform(-1, 2), r * math.cos(a), r * math.sin(a)))
        self.Q = sum(q for q, _, _ in self.charges)

    def test_R8a_every_loop_in_reality_reads_the_orders_total_exactly(self):
        for radius in (1.2, 2.0, 5.0, 40.0):
            self.assertAlmostEqual(flux_through_circle(self.charges, radius), self.Q, places=6)

    def test_R8a_the_total_is_the_leading_term_and_the_lean_comes_next(self):
        px = sum(q * x for q, x, _ in self.charges)
        pz = sum(q * z for q, _, z in self.charges)
        for R in (20.0, 80.0, 320.0):
            worst = 0.0
            for k in range(16):
                a = 2 * math.pi * k / 16
                ex, ez = coulomb_2d(self.charges, R * math.cos(a), R * math.sin(a))
                er = ex * math.cos(a) + ez * math.sin(a)
                lead = self.Q / (2 * math.pi * R)
                dip = (px * math.cos(a) + pz * math.sin(a)) / (2 * math.pi * R * R)
                worst = max(worst, abs(er - lead - dip) * R ** 3)
            self.assertLess(worst, 1.0)                  # remainder is O(1/R^3)


# ------------------------------------------------------------------ 2. 2+1 Maxwell on a Yee grid
class Yee:
    """Ex[i][j] at (i+1/2, j); Ey[i][j] at (i, j+1/2); Bz[i][j] at (i+1/2, j+1/2); dt = 0.5."""

    def __init__(self, n, seed):
        rng = random.Random(seed)
        self.n = n
        self.Ex = [[rng.uniform(-1, 1) for _ in range(n)] for _ in range(n)]
        self.Ey = [[rng.uniform(-1, 1) for _ in range(n)] for _ in range(n)]
        self.Bz = [[rng.uniform(-1, 1) for _ in range(n)] for _ in range(n)]
        self.dt = 0.5

    def step(self, Jx, Jy):
        n, dt, Ex, Ey, Bz = self.n, self.dt, self.Ex, self.Ey, self.Bz
        for i in range(n - 1):
            for j in range(n - 1):
                Bz[i][j] -= dt * ((Ey[i + 1][j] - Ey[i][j]) - (Ex[i][j + 1] - Ex[i][j]))
        for i in range(n - 1):
            for j in range(1, n - 1):
                Ex[i][j] += dt * (Bz[i][j] - Bz[i][j - 1]) - dt * Jx[i][j]
        for i in range(1, n - 1):
            for j in range(n - 1):
                Ey[i][j] += -dt * (Bz[i][j] - Bz[i - 1][j]) - dt * Jy[i][j]

    def div(self, i, j):
        return self.Ex[i][j] - self.Ex[i - 1][j] + self.Ey[i][j] - self.Ey[i][j - 1]

    def content(self, lo, hi):
        """Sum of the divergence over nodes lo..hi (a square): the content enclosed."""
        return sum(self.div(i, j) for i in range(lo, hi + 1) for j in range(lo, hi + 1))

    def flux(self, lo, hi):
        """Outward flux of E through the boundary of the same square, from boundary edges only."""
        f = 0.0
        for j in range(lo, hi + 1):
            f += self.Ex[hi][j] - self.Ex[lo - 1][j]
        for i in range(lo, hi + 1):
            f += self.Ey[i][hi] - self.Ey[i][lo - 1]
        return f


def internal_current(n, c, half, step, wiggle):
    """A conserved current confined to the square |i-c|, |j-c| < half: a closed circulation of strength
    'wiggle' whose shape changes with the step. Divergence-free, so the order's content is conserved."""
    Jx = [[0.0] * n for _ in range(n)]
    Jy = [[0.0] * n for _ in range(n)]
    r = max(1, min(half - 2, 2 + step % 4))
    for k in range(-r, r):                                # a square loop of current, side 2r, round the centre
        Jx[c + k][c - r] += wiggle
        Jy[c + r][c + k] += wiggle
        Jx[c + k][c + r] -= wiggle
        Jy[c - r][c + k] -= wiggle
    return Jx, Jy


class InTime(unittest.TestCase):

    def test_R8a_discrete_divergence_theorem_is_exact(self):
        g = Yee(31, 1)
        for lo, hi in ((5, 25), (10, 20), (14, 16)):
            self.assertAlmostEqual(g.content(lo, hi), g.flux(lo, hi), places=10)

    def test_R8c_motion_inside_the_order_never_changes_any_flux_read_in_reality(self):
        n, c = 61, 30
        g = Yee(n, 2)
        loops = [(c - 12, c + 12), (c - 20, c + 20), (c - 27, c + 27)]
        before = [g.flux(lo, hi) for lo, hi in loops]
        for s in range(8):
            Jx, Jy = internal_current(n, c, half=8, step=s, wiggle=0.7 * (-1) ** s)
            g.step(Jx, Jy)
            for (lo, hi), f0 in zip(loops, before):
                self.assertAlmostEqual(g.flux(lo, hi), f0, places=9)

    def test_R8d_motion_inside_the_order_is_invisible_everywhere_in_reality(self):
        """Two runs from the same data: in one the order's content circulates, in the other it is still.
        The order is the square of half-width w(s) = 6 + s: it grows at exactly the grid's signal speed of one
        cell per step, so it is the grid's own cone. Every field value outside it is identical in the two runs,
        at every step, while values inside differ."""
        n, c = 81, 40
        a, b = Yee(n, 3), Yee(n, 3)
        zero = [[0.0] * n for _ in range(n)]
        for s in range(12):
            Jx, Jy = internal_current(n, c, half=6, step=s, wiggle=1.3)
            a.step(Jx, Jy)
            b.step(zero, zero)
            w_next = 6 + (s + 1)
            diff_out = 0
            diff_in = 0
            for i in range(n - 1):
                for j in range(n - 1):
                    out = max(abs(i - c), abs(j - c)) > w_next
                    for F, G in ((a.Ex, b.Ex), (a.Ey, b.Ey), (a.Bz, b.Bz)):
                        if F[i][j] != G[i][j]:
                            if out:
                                diff_out += 1
                            else:
                                diff_in += 1
            self.assertEqual(diff_out, 0)
            self.assertGreater(diff_in, 0)


if __name__ == "__main__":
    unittest.main()
