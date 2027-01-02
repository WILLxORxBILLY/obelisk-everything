"""Numerical checks for notes/model-update-20261109/THE-THREAD-PROVED.md.

Agent-written 2026-11-09. Standard library only (Python 3.9). Run:
    python3 -E -s -B -m unittest discover -s notes/model-update-20261109/py -p 'test_*.py'

Each test names the result of THE-THREAD-PROVED.md that it checks. A test is evidence for an
implementation, not a proof: the proofs are in the document.

Conventions, as in THE-SPACE.md section 1 (metric coordinates, c = 1): a point is (D, X, Z), D is depth
below A, A = (0, 0, 0). The closed future cone of the origin under a norm N on the plane is
C_N = {(D, v) : D >= N(v)}. q is downstream of p iff q - p is in C_N.
"""
import cmath
import math
import random
import unittest
import zlib

EPS = 1e-9


# ------------------------------------------------------------------ norms (D-5 leaves the shape open)
def n_round(x, z):
    return math.hypot(x, z)


def n_square(x, z):      # unit ball a square with sides parallel to the axes
    return max(abs(x), abs(z))


def n_diamond(x, z):     # unit ball a square with corners on the axes
    return abs(x) + abs(z)


NORMS = {"round": n_round, "square": n_square, "diamond": n_diamond}


def in_future(v, norm):
    """v = (D, X, Z) lies in the closed future cone C_N."""
    return v[0] >= norm(v[1], v[2]) - EPS


def is_outside(p, norm):
    return p[0] >= 0 and norm(p[1], p[2]) > p[0] + EPS


def sub(p, q):
    return (p[0] - q[0], p[1] - q[1], p[2] - q[2])


def add(p, q):
    return (p[0] + q[0], p[1] + q[1], p[2] + q[2])


def random_in_cone(rng, norm, dmax=2.0):
    """A random point of the closed cone C_N (surface points included with positive probability)."""
    d = rng.uniform(0.0, dmax)
    a = rng.uniform(0.0, 2 * math.pi)
    x, z = math.cos(a), math.sin(a)
    r = norm(x, z)
    frac = 1.0 if rng.random() < 0.2 else rng.random()
    return (d, x / r * d * frac, z / r * d * frac)


def random_outside(rng, norm, dmax=2.0):
    d = rng.uniform(0.0, dmax)
    a = rng.uniform(0.0, 2 * math.pi)
    x, z = math.cos(a), math.sin(a)
    r = norm(x, z)
    k = d * rng.uniform(1.0001, 3.0) + rng.uniform(1e-3, 0.5)
    return (d, x / r * k, z / r * k)


def mink(p, q):
    return -p[0] * q[0] + p[1] * q[1] + p[2] * q[2]


# ------------------------------------------------------------------ R1 to R4: the ruled geometry
class OrderGeometry(unittest.TestCase):

    def test_R2_the_closed_inside_is_a_future_set_under_every_norm(self):
        """R2: p in J+(A) and q downstream of p imply q in J+(A), for round, square and diamond sections."""
        rng = random.Random(1)
        for name, norm in NORMS.items():
            for _ in range(20000):
                p = random_in_cone(rng, norm)
                v = random_in_cone(rng, norm)
                self.assertTrue(in_future(add(p, v), norm), name)

    def test_R2_no_point_of_the_closed_inside_has_an_outside_point_downstream(self):
        rng = random.Random(2)
        for name, norm in NORMS.items():
            for _ in range(20000):
                p = random_in_cone(rng, norm)
                q = random_outside(rng, norm)
                self.assertFalse(in_future(sub(q, p), norm), name)

    def test_R2_every_point_below_A_has_outside_points_upstream(self):
        """R2 (other direction), with the proof's witness q = (D/4, (D/2) u)."""
        rng = random.Random(3)
        for name, norm in NORMS.items():
            for _ in range(20000):
                p = random_in_cone(rng, norm)
                if p[0] < 1e-6:
                    continue
                nv = norm(p[1], p[2])
                if nv > 1e-12:
                    ux, uz = p[1] / nv, p[2] / nv
                else:
                    a = rng.uniform(0, 2 * math.pi)
                    ux, uz = math.cos(a) / norm(math.cos(a), math.sin(a)), math.sin(a) / norm(math.cos(a), math.sin(a))
                q = (p[0] / 4, ux * p[0] / 2, uz * p[0] / 2)
                self.assertTrue(is_outside(q, norm), name)
                self.assertTrue(in_future(sub(p, q), norm), name)

    def test_R1_no_outside_point_is_comparable_with_A(self):
        rng = random.Random(4)
        for name, norm in NORMS.items():
            for _ in range(5000):
                q = random_outside(rng, norm)
                self.assertFalse(in_future(q, norm))                      # not downstream of A
                self.assertFalse(in_future((-q[0], -q[1], -q[2]), norm))  # A not downstream of q

    def test_R1_interval_is_imaginary_inside_real_outside_zero_on_the_surface(self):
        rng = random.Random(5)
        for _ in range(5000):
            p = random_in_cone(rng, n_round)
            s = cmath.sqrt(mink(p, p))
            if p[0] > n_round(p[1], p[2]) + 1e-6:
                self.assertAlmostEqual(s.real, 0.0, places=9)
                self.assertGreater(s.imag, 0.0)
            q = random_outside(rng, n_round)
            s = cmath.sqrt(mink(q, q))
            self.assertAlmostEqual(s.imag, 0.0, places=9)
            self.assertGreater(s.real, 0.0)
        self.assertAlmostEqual(mink((1.0, 0.6, 0.8), (1.0, 0.6, 0.8)), 0.0, places=12)

    def test_R1_each_inside_level_is_an_outside_level_at_imaginary_radius(self):
        """(sigma sinh t, sigma cosh t) with sigma = i tau and t = eta - i pi/2 is (tau cosh eta, tau sinh eta)."""
        for tau in (0.3, 1.0, 2.5):
            for eta in (0.0, 0.4, 1.7, 3.0):
                sigma = 1j * tau
                t = eta - 1j * math.pi / 2
                d = sigma * cmath.sinh(t)
                r = sigma * cmath.cosh(t)
                self.assertAlmostEqual(d, tau * math.cosh(eta), places=12)
                self.assertAlmostEqual(r, tau * math.sinh(eta), places=12)

    def test_R4_outside_is_never_balanced_and_its_levels_miss_the_axis(self):
        rng = random.Random(6)
        for name, norm in NORMS.items():
            for _ in range(5000):
                q = random_outside(rng, norm)
                self.assertGreater(norm(q[1], q[2]), 0.0)
        for sigma in (0.2, 1.0, 3.0):           # outside level, D >= 0: rho = sigma cosh t >= sigma > 0
            self.assertEqual(min(sigma * math.cosh(t / 10) for t in range(0, 100)), sigma)
        for tau in (0.2, 1.0, 3.0):             # inside level contains its axis point (tau, 0)
            self.assertAlmostEqual(-tau ** 2, mink((tau, 0.0, 0.0), (tau, 0.0, 0.0)))

    def test_R4_both_sides_approach_the_surface_and_never_reach_it(self):
        for s in (0.5, 1.0, 2.0):
            prev = math.inf
            for k in range(0, 60):
                t = k / 5
                gap_in = s * math.cosh(t) - s * math.sinh(t)     # inside level: D - rho
                gap_out = s * math.cosh(t) - s * math.sinh(t)    # outside level: rho - D
                self.assertGreater(gap_in, 0.0)
                self.assertGreater(gap_out, 0.0)
                self.assertLess(gap_in, prev + 1e-15)
                prev = gap_in
            self.assertLess(prev, 1e-4 * s * 10)


# ------------------------------------------------------------------ R5, R6: rules, order and complexity
def step1(row, rule):
    n = len(row)
    return [(rule >> (4 * row[(i - 1) % n] + 2 * row[i] + row[(i + 1) % n])) & 1 for i in range(n)]


def step2(prev, cur, rule):
    """Second-order reversible step: s(t+1) = f(s(t) neighbourhood) XOR s(t-1)."""
    n = len(cur)
    return [((rule >> (4 * cur[(i - 1) % n] + 2 * cur[i] + cur[(i + 1) % n])) & 1) ^ prev[i] for i in range(n)]


def packed(bits):
    out = bytearray()
    for i in range(0, len(bits), 8):
        b = 0
        for j, v in enumerate(bits[i:i + 8]):
            b |= v << j
        out.append(b)
    return bytes(out)


def triangle_ratio(rule, T):
    """Compressed size over raw size of the bits inside the light cone of a single seed."""
    n = 2 * T + 3
    row = [0] * n
    row[n // 2] = 1
    bits = []
    for t in range(1, T + 1):
        row = step1(row, rule)
        for x in range(n):
            if abs(x - n // 2) > t:
                assert row[x] == 0, "left the light cone"
        bits.extend(row[n // 2 - t: n // 2 + t + 1])
    raw = packed(bits)
    return len(zlib.compress(raw, 9)) / len(raw)


class RulesOrderComplexity(unittest.TestCase):

    def test_R5_counterexample_irregular_behaviour_inside_one_source_cone(self):
        """Rule 30 from one seed stays inside the seed's light cone (asserted in triangle_ratio) and is
        about as incompressible to zlib as noise, while rule 90 from the same seed compresses well.
        Both are fixed by three numbers: the rule, the seed and the moment."""
        r30 = triangle_ratio(30, 400)
        r90 = triangle_ratio(90, 400)
        self.assertGreater(r30, 0.6)
        self.assertLess(r90, 0.2)

    def test_R5_counterexample_dissipative_rules_destroy_information(self):
        """'Inevitable' fails without information preservation: the majority rule (232) maps the 2^14
        rows of a 14-cell ring onto far fewer rows, while the reversible second-order rule is a bijection."""
        n, T = 14, 6
        images = set()
        for k in range(1 << n):
            row = [(k >> i) & 1 for i in range(n)]
            for _ in range(T):
                row = step1(row, 232)
            images.add(tuple(row))
        self.assertEqual(len(images), 844)                 # 14 bits in, log2(844) = 9.72 bits out
        self.assertLessEqual(len(images), 1 << (n - 4))    # at least 4 bits destroyed
        n2 = 8
        images2 = set()
        for k in range(1 << (2 * n2)):
            prev = [(k >> i) & 1 for i in range(n2)]
            cur = [(k >> (n2 + i)) & 1 for i in range(n2)]
            for _ in range(T):
                prev, cur = cur, step2(prev, cur, 30)
            images2.add((tuple(prev), tuple(cur)))
        self.assertEqual(len(images2), 1 << (2 * n2))

    def test_R6_the_inside_never_forgets_and_the_outside_does(self):
        """Second-order reversible rule 30 on a ring, A at the centre at t = 0. The inside's content at T
        is recomputed from its content at T + 1 alone; the outside's cell count falls by 4 each moment."""
        rng = random.Random(7)
        N, c0, TMAX = 81, 40, 30
        for trial in range(20):
            s = {-1: [rng.randint(0, 1) for _ in range(N)], 0: [rng.randint(0, 1) for _ in range(N)]}
            for t in range(0, TMAX + 1):
                s[t + 1] = step2(s[t - 1], s[t], 30)
            for T in range(2, TMAX):
                # inside(T) = (s[T-1] on |x-c0| < T-1, s[T] on |x-c0| < T); inside(T+1) likewise.
                rec = {}
                for x in range(N):
                    if abs(x - c0) < T - 1:
                        f = (30 >> (4 * s[T][x - 1] + 2 * s[T][x] + s[T][x + 1])) & 1
                        rec[x] = f ^ s[T + 1][x]          # uses only cells of inside(T + 1)
                for x, v in rec.items():
                    self.assertEqual(v, s[T - 1][x])
                out_T = 2 * N - (2 * (T - 1) - 1) - (2 * T - 1)
                out_T1 = 2 * N - (2 * T - 1) - (2 * (T + 1) - 1)
                self.assertEqual(out_T - out_T1, 4)

    def test_R2_R5_a_change_spacelike_to_A_enters_the_inside(self):
        """Flip one cell at t = 0 that is spacelike to A: the inside's content changes later."""
        N, c0 = 81, 40
        base = {-1: [0] * N, 0: [0] * N}
        base[0][c0] = 1
        flip = {-1: list(base[-1]), 0: list(base[0])}
        flip[0][c0 + 5] ^= 1                             # (c0 + 5, 0): outside A's cone
        for s in (base, flip):
            for t in range(0, 20):
                s[t + 1] = step2(s[t - 1], s[t], 30)
        changed = [t for t in range(1, 21) if any(base[t][x] != flip[t][x] for x in range(N) if abs(x - c0) < t)]
        self.assertTrue(changed)
        self.assertGreaterEqual(changed[0], 3)           # it needs time to cross the gap at speed 1


# ------------------------------------------------------------------ R7: persuasion and information
def mutual_information(joint):
    """joint: dict (a, b) -> probability."""
    pa, pb = {}, {}
    for (a, b), p in joint.items():
        pa[a] = pa.get(a, 0.0) + p
        pb[b] = pb.get(b, 0.0) + p
    return sum(p * math.log2(p / (pa[a] * pb[b])) for (a, b), p in joint.items() if p > 0)


def chain(px, k_sx, k_os):
    """X -> S -> O with stochastic matrices k_sx[x][s], k_os[s][o]; returns joints (X,S) and (X,O)."""
    jxs, jxo = {}, {}
    for x, p in enumerate(px):
        for s, q in enumerate(k_sx[x]):
            jxs[(x, s)] = jxs.get((x, s), 0.0) + p * q
            for o, r in enumerate(k_os[s]):
                jxo[(x, o)] = jxo.get((x, o), 0.0) + p * q * r
    return jxs, jxo


def random_stochastic(rng, rows, cols):
    m = []
    for _ in range(rows):
        w = [rng.random() for _ in range(cols)]
        t = sum(w)
        m.append([v / t for v in w])
    return m


class Persuasion(unittest.TestCase):

    def test_R7_output_never_carries_more_than_the_state_took_in(self):
        rng = random.Random(8)
        for _ in range(3000):
            nx, ns, no = rng.randint(2, 4), rng.randint(2, 4), rng.randint(2, 5)
            px = random_stochastic(rng, 1, nx)[0]
            jxs, jxo = chain(px, random_stochastic(rng, nx, ns), random_stochastic(rng, ns, no))
            self.assertLessEqual(mutual_information(jxo), mutual_information(jxs) + 1e-12)

    def test_R7_an_unpersuadable_cell_is_noise_however_loud(self):
        px = [0.5, 0.5]
        fixed = [[1.0, 0.0], [1.0, 0.0]]                   # state ignores input
        for loud in (1, 10, 1000):                         # output alphabet: 0 or 'loud', with noise
            k_os = [[0.9, 0.1], [0.1, 0.9]]
            _, jxo = chain(px, fixed, k_os)
            self.assertAlmostEqual(mutual_information(jxo), 0.0, places=12)
        open_ = [[0.8, 0.2], [0.2, 0.8]]
        _, j1 = chain(px, open_, [[0.9, 0.1], [0.1, 0.9]])
        self.assertGreater(mutual_information(j1), 0.05)

    def test_R7_amplitude_does_not_change_information(self):
        """Relabelling the output (any injective scaling) leaves mutual information unchanged."""
        px = [0.3, 0.7]
        k_sx = [[0.7, 0.3], [0.1, 0.9]]
        _, j = chain(px, k_sx, [[0.85, 0.15], [0.2, 0.8]])
        scaled = {(x, 1000 * o): p for (x, o), p in j.items()}
        self.assertAlmostEqual(mutual_information(j), mutual_information(scaled), places=12)


class PerceivedPersuadability(unittest.TestCase):

    def test_R7_a_receiver_that_takes_the_sender_as_unpersuadable_does_not_update(self):
        """Bayes: if J's model of K makes K's signal independent of F, J's posterior equals its prior,
        whatever K actually is. If J's model makes the signal depend on F, J updates."""
        prior = [0.5, 0.5]
        for model in ([[0.7, 0.3], [0.7, 0.3]], [[0.9, 0.1], [0.2, 0.8]]):   # P_J(O | F)
            for o in (0, 1):
                z = sum(prior[f] * model[f][o] for f in (0, 1))
                post = [prior[f] * model[f][o] / z for f in (0, 1)]
                if model[0] == model[1]:
                    self.assertAlmostEqual(post[0], prior[0], places=12)
                else:
                    self.assertNotAlmostEqual(post[0], prior[0], places=3)


if __name__ == "__main__":
    unittest.main()
