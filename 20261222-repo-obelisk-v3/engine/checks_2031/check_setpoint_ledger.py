#!/usr/bin/env python3
"""Finite and sampled checks for setpoint-ledger.md. Python stdlib only.

Run: python3 -B 2031/check_setpoint_ledger.py
Exact cases and seeded samples support the written derivations. Sampled
checks are not proofs, and nothing here is a physical experiment.
"""

import cmath
import random
import unittest
from math import atanh, exp, log, log2, sqrt

TOL = 1e-9


def h2(p):
    if p <= 0 or p >= 1:
        return 0.0
    return -p * log2(p) - (1 - p) * log2(1 - p)


def eta(t):
    """Entropy, in bits, of the chart state at the surface setpoint of height t."""
    return h2(t / 2)


def ledger(a, b):
    """(returned, lost, absent) for the cell with boundary heights b <= a."""
    return 1 - eta(a), eta(a) - eta(b), eta(b)


def chart(r, depth, theta):
    """Q(P) of geometric-dynamics-investigation.md section 13.1."""
    transverse = sqrt(max(0.0, r * r - depth * depth))
    off = transverse * cmath.exp(-1j * theta) / 2
    return [[(1 + depth) / 2, off], [off.conjugate(), (1 - depth) / 2]]


def eig2(m):
    tr = (m[0][0] + m[1][1]).real
    det = (m[0][0] * m[1][1] - m[0][1] * m[1][0]).real
    gap = sqrt(max(0.0, tr * tr / 4 - det))
    return tr / 2 + gap, tr / 2 - gap


def entropy2(m):
    return sum(-x * log2(x) for x in eig2(m) if x > 1e-15)


def heights(m):
    """Boundary heights (a, b) recovered from a one-cell matrix."""
    depth = (m[0][0] - m[1][1]).real
    hi, lo = eig2(m)
    return 1 - depth, 1 - (hi - lo)


def mul(x, y):
    return [[sum(x[i][k] * y[k][j] for k in range(len(y)))
             for j in range(len(y[0]))] for i in range(len(x))]


def kron(x, y):
    return [[p * q for p in xr for q in yr] for xr in x for yr in y]


def trace(x):
    return sum(x[i][i] for i in range(len(x)))


def marginals(omega):
    """Both one-cell marginals of a 4x4 matrix indexed by (z1, z2)."""
    first = [[omega[2 * i][2 * j] + omega[2 * i + 1][2 * j + 1]
              for j in range(2)] for i in range(2)]
    second = [[omega[i][j] + omega[2 + i][2 + j]
               for j in range(2)] for i in range(2)]
    return first, second


def outer(v):
    return [[x * y.conjugate() for y in v] for x in v]


def cells(seed, count, low_b=0.0):
    rng = random.Random(seed)
    for _ in range(count):
        a = rng.uniform(max(low_b, 1e-6) + 1e-6, 1 - 1e-6)
        b = rng.uniform(low_b, a)
        yield a, b, rng.uniform(0, 2 * cmath.pi)


class SetpointLedger(unittest.TestCase):
    def test_one_bit_splits_three_ways(self):
        for a, b, theta in cells(7, 5000):
            r, depth = 1 - b, 1 - a
            m = chart(r, depth, theta)
            dephased = [[m[0][0], 0], [0, m[1][1]]]
            # Vertical setpoint keeps the spectrum; radial setpoint is the dephased state.
            self.assertAlmostEqual(entropy2(m), eta(b), delta=TOL)
            self.assertAlmostEqual(entropy2(dephased), eta(a), delta=TOL)
            returned, lost, absent = ledger(a, b)
            self.assertAlmostEqual(returned + lost + absent, 1, delta=TOL)
            self.assertGreaterEqual(lost, -TOL)
            # Section 13.3: the gap is the relative entropy of coherence.
            self.assertAlmostEqual(lost, entropy2(dephased) - entropy2(m), delta=1e-8)
            ra, rb = heights(m)
            self.assertAlmostEqual(ra, a, delta=TOL)
            self.assertAlmostEqual(rb, b, delta=1e-7)

    def test_edges(self):
        # On the conical surface nothing is lost.
        self.assertEqual(ledger(0.4, 0.4)[1], 0.0)
        # At the outer bound r = 1 nothing is absent; the rest of the bit is lost.
        returned, lost, absent = ledger(0.4, 0.0)
        self.assertEqual(absent, 0.0)
        self.assertAlmostEqual(lost, eta(0.4), delta=TOL)
        # Base rim point: the whole bit is returned.
        self.assertEqual(ledger(0.0, 0.0), (1.0, 0.0, 0.0))
        # Worked rows of the note.
        rows = {
            (0.40, 0.00): (0.2781, 0.7219, 0.0000),
            (0.40, 0.40): (0.2781, 0.0000, 0.7219),
            (0.70, 0.10): (0.0659, 0.6477, 0.2864),
            (0.90, 0.80): (0.0072, 0.0218, 0.9710),
        }
        for (a, b), expected in rows.items():
            for got, want in zip(ledger(a, b), expected):
                self.assertAlmostEqual(got, want, delta=5e-5)

    def test_loss_is_a_measure_on_the_boundary_interval(self):
        # d eta / dt = atanh(1 - t) / ln 2, half the log-odds of the bit at height t.
        for t in (0.05, 0.3, 0.6, 0.95):
            step = 1e-6
            slope = (eta(t + step) - eta(t - step)) / (2 * step)
            self.assertAlmostEqual(slope, atanh(1 - t) / log(2), delta=1e-5)
            self.assertAlmostEqual(atanh(1 - t), 0.5 * log((2 - t) / t), delta=TOL)
        for a, b, _ in cells(11, 300, low_b=0.02):
            n = 2000
            width = (a - b) / n
            integral = sum(atanh(1 - (b + (k + 0.5) * width)) for k in range(n))
            integral *= width / log(2)
            self.assertAlmostEqual(integral, ledger(a, b)[1], delta=1e-5)

    def test_loss_adds_and_has_no_mixed_difference(self):
        rng = random.Random(13)
        for _ in range(2000):
            b, c, a = sorted(rng.uniform(0, 1 - 1e-6) for _ in range(3))
            lost = lambda lo, hi: ledger(hi, lo)[1]
            # End-to-end cells [b, c] and [c, a] lose what [b, a] loses.
            self.assertAlmostEqual(lost(b, c) + lost(c, a), lost(b, a), delta=TOL)
            # Potential difference: the mixed second difference over endpoints vanishes.
            b1, b2, a1, a2 = sorted(rng.uniform(0, 1 - 1e-6) for _ in range(4))
            mixed = lost(b1, a2) + lost(b2, a1) - lost(b1, a1) - lost(b2, a2)
            self.assertAlmostEqual(mixed, 0, delta=TOL)

    def test_cell_is_a_binary_symmetric_relay(self):
        for a, b, theta in cells(17, 3000):
            r, depth = 1 - b, 1 - a
            flip = (1 - depth / r) / 2
            span = log(r / depth)
            self.assertAlmostEqual(flip, (1 - exp(-span)) / 2, delta=TOL)
            # Bias 1 - b at the vertical setpoint arrives as bias 1 - a.
            arrives = (1 + r) / 2 * (1 - flip) + (1 - r) / 2 * flip
            self.assertAlmostEqual(arrives, (1 + depth) / 2, delta=TOL)
            if a - b > 1e-3:
                m = chart(r, depth, theta)
                hi, lo = eig2(m)
                # |<0|e_+>|^2 from the spectral projector.
                overlap = (m[0][0].real - lo) / (hi - lo)
                self.assertAlmostEqual(overlap, 1 - flip, delta=1e-6)
            # Joint law of (eigen-bit E, Z outcome): prepare e, then read Z.
            joint = {(e, z): w * (1 - flip if e == z else flip)
                     for e, w in ((0, (1 + r) / 2), (1, (1 - r) / 2))
                     for z in (0, 1)}
            ent = lambda law: sum(-p * log2(p) for p in law if p > 1e-15)
            h_joint = ent(joint.values())
            h_e, h_z = eta(b), eta(a)
            self.assertAlmostEqual(h_joint - h_e, h2(flip), delta=1e-8)   # H(Z|E)
            noise_in, not_arrived = h_joint - h_e, h_joint - h_z
            self.assertAlmostEqual(noise_in - not_arrived, ledger(a, b)[1], delta=1e-8)
        # Relays compose: correlations multiply, log spans add.
        rng = random.Random(19)
        for _ in range(1000):
            b, c, a = sorted(rng.uniform(0, 1 - 1e-6) for _ in range(3))
            first, second, whole = (1 - c) / (1 - b), (1 - a) / (1 - c), (1 - a) / (1 - b)
            self.assertAlmostEqual(first * second, whole, delta=TOL)

    def test_vertical_reading_is_second_order(self):
        swap = [[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]]
        for a, b, theta in cells(23, 500):
            r, depth = 1 - b, 1 - a
            m = chart(r, depth, theta)
            two_copy = trace(mul(swap, kron(m, m))).real
            self.assertAlmostEqual(two_copy, (1 + r * r) / 2, delta=TOL)
            self.assertAlmostEqual(sqrt(2 * two_copy - 1), r, delta=1e-7)
        # No single-copy observable reports the absent part: it is not affine.
        left, right = chart(1, 0.6, 0.0), chart(1, 0.6, cmath.pi)
        mixture = [[(left[i][j] + right[i][j]) / 2 for j in range(2)] for i in range(2)]
        absent = lambda m: ledger(*heights(m))[2]
        self.assertAlmostEqual(absent(left), 0, delta=1e-7)
        self.assertAlmostEqual(absent(right), 0, delta=1e-7)
        self.assertAlmostEqual(absent(mixture), eta(0.4), delta=1e-7)
        # The returned part depends on <Z> alone, which is affine.
        self.assertAlmostEqual(heights(mixture)[0], 0.4, delta=TOL)

    def two_cell_ledger(self, omega, joint_entropy):
        parts = [ledger(*heights(m)) for m in marginals(omega)]
        returned = sum(p[0] for p in parts)
        lost = sum(p[1] for p in parts)
        relational = sum(p[2] for p in parts) - joint_entropy
        return returned, lost, relational, joint_entropy

    def test_two_cell_rows(self):
        tau = [[0.8, 0], [0, 0.2]]
        t = h2(0.8)
        psi = [2 / sqrt(5), 0, 0, 1 / sqrt(5)]
        cz_in = [x / 5 for x in (4, 2, 2, 1)]
        cz_out = [x / 5 for x in (4, 2, 2, -1)]
        classical = [[0.8, 0, 0, 0], [0, 0, 0, 0], [0, 0, 0, 0], [0, 0, 0, 0.2]]
        rows = [
            (kron(tau, tau), 2 * t, (0.5561, 0.0000, 0.0000, 1.4439)),
            (classical, t, (0.5561, 0.0000, 0.7219, 0.7219)),
            (outer(psi), 0.0, (0.5561, 0.0000, 1.4439, 0.0000)),
            (outer(cz_in), 0.0, (0.5561, 1.4439, 0.0000, 0.0000)),
            (outer(cz_out), 0.0, (0.5561, 0.4094, 1.0344, 0.0000)),
        ]
        for omega, joint_entropy, expected in rows:
            got = self.two_cell_ledger(omega, joint_entropy)
            self.assertAlmostEqual(sum(got), 2, delta=1e-7)
            for value, want in zip(got, expected):
                self.assertAlmostEqual(value, want, delta=5e-5)

    def test_two_cell_family_with_known_spectrum(self):
        rng = random.Random(29)
        checked = 0
        while checked < 500:
            v = [complex(rng.gauss(0, 1), rng.gauss(0, 1)) for _ in range(4)]
            norm = sqrt(sum(abs(x) ** 2 for x in v))
            v = [x / norm for x in v]
            p = rng.uniform(0.05, 1)
            pure = outer(v)
            omega = [[p * pure[i][j] + ((1 - p) / 4 if i == j else 0)
                      for j in range(4)] for i in range(4)]
            if any((m[0][0] - m[1][1]).real <= 1e-3 for m in marginals(omega)):
                continue        # outside S_(2,+): some local <Z> is not positive
            spectrum = [p + (1 - p) / 4] + [(1 - p) / 4] * 3
            joint_entropy = sum(-x * log2(x) for x in spectrum if x > 1e-15)
            returned, lost, relational, absent = self.two_cell_ledger(omega, joint_entropy)
            self.assertAlmostEqual(returned + lost + relational + absent, 2, delta=1e-6)
            self.assertGreaterEqual(relational, -1e-7)     # subadditivity
            self.assertGreaterEqual(lost, -1e-7)
            checked += 1

    def test_zz_coupling_moves_lost_to_relational(self):
        rng = random.Random(31)
        for _ in range(400):
            ms = []
            for _ in range(2):
                a = rng.uniform(0.05, 0.95)
                b = rng.uniform(0, a)
                ms.append(chart(1 - b, 1 - a, rng.uniform(0, 2 * cmath.pi)))
            omega = kron(ms[0], ms[1])
            joint_entropy = entropy2(ms[0]) + entropy2(ms[1])     # unitary invariant
            before = self.two_cell_ledger(omega, joint_entropy)
            self.assertAlmostEqual(before[2], 0, delta=1e-7)
            angle = rng.uniform(0, cmath.pi)
            phase = [cmath.exp(-1j * angle * s) for s in (1, -1, -1, 1)]
            coupled = [[phase[i] * omega[i][j] * phase[j].conjugate()
                        for j in range(4)] for i in range(4)]
            after = self.two_cell_ledger(coupled, joint_entropy)
            self.assertAlmostEqual(after[0], before[0], delta=1e-7)   # returned fixed
            self.assertAlmostEqual(after[1] + after[2], before[1], delta=1e-6)
            self.assertGreaterEqual(after[2], -1e-7)
            self.assertLessEqual(after[1], before[1] + 1e-7)


if __name__ == "__main__":
    unittest.main(verbosity=2)
