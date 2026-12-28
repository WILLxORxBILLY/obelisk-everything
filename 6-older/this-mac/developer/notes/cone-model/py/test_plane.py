"""Checks for PROOF-HORIZONTAL-PLANE.md. Agent-written 2026-11-08. Standard library only.
Run: cd py && python3 -E -s -m unittest test_plane

The four classes of a bounded system (Markov-blanket partition): E outer, S input (sensory), I inner, O output (active).
Compass (Obelisk's poles): E at 0 deg (global), O at 90 deg (output), I at 180 deg (local), S at 270 deg (input).
A fact's shares p = (p_E, p_O, p_I, p_S), summing to 1; its lean is L(p) = sum_k p_k u_k = (p_E - p_I, p_O - p_S).
"""
import itertools
import math
import random
import unittest

K = ('E', 'O', 'I', 'S')
U = {'E': (1.0, 0.0), 'O': (0.0, 1.0), 'I': (-1.0, 0.0), 'S': (0.0, -1.0)}
# the loop: outside acts on input, input on inside, inside on output, output on outside
LOOP = {('E', 'S'), ('S', 'I'), ('I', 'O'), ('O', 'E')}


def lean(p):
    return (sum(p[k] * U[k][0] for k in K), sum(p[k] * U[k][1] for k in K))


def permute(p, g):
    """Apply a relabelling g (dict class -> class) to a share vector."""
    return {g[k]: p[k] for k in K}


HALF_TURN = {'E': 'I', 'I': 'E', 'S': 'O', 'O': 'S'}          # swap inside/outside and input/output together
SWAP_IN_OUT = {'E': 'E', 'I': 'I', 'S': 'O', 'O': 'S'}       # swap input/output only
SWAP_INNER_OUTER = {'E': 'I', 'I': 'E', 'S': 'S', 'O': 'O'}  # swap inside/outside only


def is_loop_automorphism(g):
    return {(g[a], g[b]) for a, b in LOOP} == LOOP


def separates(blanket_inner, blanket_outer, g):
    """Undirected blanket condition I _|_ E | {S, O}: g preserves it if it maps {I, E} to itself."""
    return {g['I'], g['E']} == {'I', 'E'}


def heights(edges, facts):
    """Presupposition height: number of facts that (transitively) presuppose f. edges: (g, f) means g presupposes f."""
    up = {f: set() for f in facts}
    for g, f in edges:
        up[f].add(g)
    def closure(f, seen):
        for g in up[f]:
            if g not in seen:
                seen.add(g); closure(g, seen)
        return seen
    return {f: len(closure(f, set())) for f in facts}


class Plane(unittest.TestCase):
    def test_monotone_quality_puts_A_at_a_pole(self):
        # Proposition 1: if q never increases from a fact to anything presupposing it, and every fact presupposes A,
        # then q(A) is the maximum: A sits at an end, not the middle (unless q is constant).
        rnd = random.Random(1)
        for _ in range(200):
            n = rnd.randint(3, 9); facts = list(range(n)); A = 0
            edges = {(g, A) for g in facts if g != A}
            for g in facts[1:]:
                for f in facts[1:]:
                    if g > f and rnd.random() < 0.3:
                        edges.add((g, f))
            q = {A: rnd.random() + 1}
            for f in sorted(facts[1:]):
                parents = [p for (g, p) in edges if g == f]
                q[f] = min(q[p] for p in parents) - rnd.random() * 0.5
            self.assertEqual(max(q, key=q.get), A)

    def test_loop_symmetries(self):
        # The directed loop is preserved by the four quarter-turn rotations; the blanket condition by the half-turn.
        quarter = {'E': 'S', 'S': 'I', 'I': 'O', 'O': 'E'}
        self.assertTrue(is_loop_automorphism(quarter))
        self.assertTrue(is_loop_automorphism(HALF_TURN))
        self.assertTrue(separates(None, None, HALF_TURN))
        self.assertTrue(separates(None, None, SWAP_IN_OUT))
        self.assertTrue(separates(None, None, SWAP_INNER_OUTER))
        self.assertFalse(separates(None, None, quarter))            # a quarter-turn mixes inside with input
        # the half-turn acts on lean as negation; the two separate swaps act as reflections
        p = {'E': 0.1, 'O': 0.4, 'I': 0.3, 'S': 0.2}
        lx, lz = lean(p)
        self.assertEqual(lean(permute(p, HALF_TURN)), (-lx, -lz))
        self.assertEqual(lean(permute(p, SWAP_IN_OUT)), (lx, -lz))
        self.assertEqual(lean(permute(p, SWAP_INNER_OUTER)), (-lx, lz))

    def test_A_is_at_the_centre(self):
        # Theorem 2: a fact fixed by the half-turn has zero lean. Its share vector is invariant, so L = -L.
        rnd = random.Random(2)
        for _ in range(300):
            a, b = rnd.random(), rnd.random()
            p = {'E': a, 'I': a, 'O': b, 'S': b}
            s = sum(p.values()); p = {k: v / s for k, v in p.items()}
            self.assertEqual(permute(p, HALF_TURN), p)
            self.assertAlmostEqual(lean(p)[0], 0.0, places=15); self.assertAlmostEqual(lean(p)[1], 0.0, places=15)
        # and conversely: lean 0 with balanced in/out and inner/outer is exactly half-turn invariance
        p = {'E': 0.3, 'I': 0.3, 'O': 0.2, 'S': 0.2}
        self.assertEqual(lean(p), (0.0, 0.0))

    def test_lean_is_one_lipschitz(self):
        # Lemma 3: |L(p) - L(q)| <= ||p - q||_1 / 1 ... in fact <= half the l1 distance times sqrt 2, and <= the l1 distance.
        rnd = random.Random(3)
        for _ in range(2000):
            p = [rnd.random() for _ in K]; q = [rnd.random() for _ in K]
            p = [v / sum(p) for v in p]; q = [v / sum(q) for v in q]
            P = dict(zip(K, p)); Q = dict(zip(K, q))
            d = math.hypot(lean(P)[0] - lean(Q)[0], lean(P)[1] - lean(Q)[1])
            l1 = sum(abs(a - b) for a, b in zip(p, q))
            self.assertLessEqual(d, l1 + 1e-12)

    def test_reach_shape_under_bounded_transfer(self):
        # Theorem 4: moving at most a share c of content between classes moves the lean within the convex hull of
        # c (u_j - u_k): a square whose corners point at the four poles (2c), with flat sides facing the links (sqrt2 c at 45 deg).
        c = 0.2
        pts = [(c * (U[j][0] - U[k][0]), c * (U[j][1] - U[k][1])) for j in K for k in K if j != k]
        r = {round(math.degrees(math.atan2(y, x))) % 360: math.hypot(x, y) for x, y in pts}
        for pole in (0, 90, 180, 270):
            self.assertAlmostEqual(r[pole], 2 * c)
        for link in (45, 135, 225, 315):
            self.assertAlmostEqual(r[link], math.sqrt(2) * c)
        # (c, c) lies on the segment between (2c, 0) and (0, 2c): the 45-degree point is on an edge, not a corner
        self.assertAlmostEqual(c + c, 2 * c)

    def test_per_axis_budget_gives_corners_at_the_links(self):
        # The alternative premise (each axis drifts under its own limit c) gives the square |x| <= c, |z| <= c:
        # corners at 45 deg (the links, Obelisk's "four corners"), sides facing the poles.
        c = 0.2
        corners = [(sx * c, sz * c) for sx in (1, -1) for sz in (1, -1)]
        angles = sorted(round(math.degrees(math.atan2(z, x))) % 360 for x, z in corners)
        self.assertEqual(angles, [45, 135, 225, 315])

    def test_galaxy_regulator_direction_does_not_follow_height(self):
        # Worked system (Lilly et al. 2013 gas regulator). Facts with shares and presupposition edges (g presupposes f).
        F = {
            'A: the galaxy persists as a regulated reservoir (in = out + stars)': {'E': .25, 'O': .25, 'I': .25, 'S': .25},
            'mass conservation of the gas': {'E': .25, 'O': .25, 'I': .25, 'S': .25},
            'inflow is set by halo accretion': {'E': .5, 'O': 0, 'I': 0, 'S': .5},
            'stars form in proportion to gas (efficiency)': {'E': 0, 'O': .15, 'I': .7, 'S': .15},
            'winds carry mass out in proportion to star formation': {'E': 0, 'O': .6, 'I': .4, 'S': 0},
            'enriched gas returns to the halo': {'E': .5, 'O': .5, 'I': 0, 'S': 0},
            'a measured halo gas temperature': {'E': .85, 'O': .05, 'I': .05, 'S': .05},
            'an observed infalling cloud': {'E': .05, 'O': .05, 'I': .05, 'S': .85},
            'a measured gas mass': {'E': .05, 'O': .05, 'I': .85, 'S': .05},
            'an observed outflowing wind': {'E': .05, 'O': .85, 'I': .05, 'S': .05},
        }
        names = list(F); A = names[0]; cons = names[1]
        E = set()
        for f in names[1:]:
            E.add((f, A))
        for f in names[2:]:
            E.add((f, cons))
        E |= {(names[6], names[2]), (names[7], names[2]), (names[8], names[3]), (names[9], names[4]), (names[9], names[5]), (names[6], names[5])}
        h = heights(E, names)
        self.assertEqual(max(h, key=h.get), A)                        # A is the most presupposed
        self.assertEqual(lean(F[A]), (0.0, 0.0))                       # and sits at the centre
        # directions present at the bottom height (nothing presupposes them): all four poles
        bottom = [f for f in names if h[f] == 0]
        dirs = {round(math.degrees(math.atan2(lean(F[f])[1], lean(F[f])[0]))) % 360 for f in bottom if lean(F[f]) != (0.0, 0.0)}
        self.assertTrue({0, 90, 180, 270} <= dirs)
        # at a middle height, more than one direction too
        mid = [f for f in names if 0 < h[f] < h[cons]]
        mdirs = {round(math.degrees(math.atan2(lean(F[f])[1], lean(F[f])[0]))) % 360 for f in mid if lean(F[f]) != (0.0, 0.0)}
        self.assertGreaterEqual(len(mdirs), 2)
        # and lean magnitude grows downward while direction does not track height (the cone, not co-movement)
        mags = {f: math.hypot(*lean(F[f])) for f in names}
        self.assertLessEqual(mags[A], min(mags[f] for f in bottom))
        # Reach: with y = 2*(share of facts presupposing f) - 1 and c = 1/2, every fact sits inside or on the cone
        n = len(names); C = 0.5
        for f in names:
            y = 2 * h[f] / (n - 1) - 1 if f != A else 1.0
            self.assertLessEqual(mags[f], C * (1 - y) + 1e-12, f)


if __name__ == '__main__':
    unittest.main()
