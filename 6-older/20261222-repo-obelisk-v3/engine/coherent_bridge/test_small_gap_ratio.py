"""Exact trace certificate for theory/acquisition/small-gap-ratio.md.

Words use d = D and b = iG, so d* = d and b* = -b. All coefficients,
including those of the commutator, are integers. Run with system Python.
"""
from collections import Counter
from itertools import permutations, product
import unittest


# Each block is (sign, middle factor, word polynomials, 48 times Gram matrix).
# In the trace its (i,j) term is (1 + sign*d) W_i* middle W_j.
IDENTITY = {"": 1}
DEFECT = {"": 2, "bb": 1}
CERTIFICATE = (
    (+1, IDENTITY, (
        {"db": 2, "dbbb": 1},
        {"d": 2, "dbb": 1, "bdb": 1, "bbd": 1},
        {"bdbb": 1, "bbdb": 1},
        {"bd": 2, "bbbd": 1},
    ), (
        (3, 0, -1, 1),
        (0, 2, 0, 0),
        (-1, 0, 2, 1),
        (1, 0, 1, 6),
    )),
    (-1, IDENTITY, (
        {"db": 2, "dbbb": 1},
        {"db": -2, "dbb": 2, "bdb": 2, "bdbb": 1},
        {"d": 2, "dbb": 1, "bdb": 1, "bbd": 1},
        {"db": 2, "dbb": -2, "bdb": -2, "bbdb": 1},
        {"bd": 2, "bbbd": 1},
    ), (
        (17, 11, -24, 0, -6),
        (11, 8, -17, 0, -3),
        (-24, -17, 66, 16, 12),
        (0, 0, 16, 12, 4),
        (-6, -3, 12, 4, 8),
    )),
    (+1, DEFECT, (
        {"d": 2, "dbb": 1}, {"bd": 1}, {"bdb": 1}, {"bbd": 1},
    ), (
        (11, 1, -7, -6),
        (1, 4, 0, 0),
        (-7, 0, 6, 6),
        (-6, 0, 6, 16),
    )),
    (-1, DEFECT, (
        {"d": 2, "db": 1}, {"d": 2, "dbb": 1}, {"bd": 1},
        {"bdb": 1}, {"bbd": 1},
    ), (
        (32, -11, -4, -16, -6),
        (-11, 17, 8, 4, -10),
        (-4, 8, 24, 12, 0),
        (-16, 4, 12, 16, 9),
        (-6, -10, 0, 9, 18),
    )),
)


def add_trace(accumulator, scale, *factors):
    """Distribute an ordered product, identifying only cyclic rotations."""
    for terms in product(*(factor.items() for factor in factors)):
        word = "".join(part for part, _ in terms)
        coefficient = scale
        for _, value in terms:
            coefficient *= value
        trace_word = min(word[i:] + word[:i] for i in range(len(word)))
        accumulator[trace_word] += coefficient


def adjoint(poly):
    return {w[::-1]: c * (-1)**w.count("b") for w, c in poly.items()}


def leading_determinant(matrix, size):
    total = 0
    for perm in permutations(range(size)):
        inversions = sum(perm[i] > perm[j] for i in range(size) for j in range(i + 1, size))
        term = (-1)**inversions
        for i, j in enumerate(perm):
            term *= matrix[i][j]
        total += term
    return total


class SmallGapRatio(unittest.TestCase):
    def test_positive_gram_matrices(self):
        for _, _, words, gram in CERTIFICATE:
            self.assertEqual(len(gram), len(words))
            self.assertEqual(gram, tuple(zip(*gram)))
            for size in range(1, len(gram) + 1):
                self.assertGreater(leading_determinant(gram, size), 0)

    def test_cubic_trace_identity(self):
        # Subtract the certificate from 48 F(1), coefficient by coefficient.
        d = {"d": 1}
        h = {"d": 1, "bd": 1, "db": -1}
        difference = Counter()
        add_trace(difference, 72 * 9, d, d)
        add_trace(difference, -72, h, h)
        add_trace(difference, -48 * 9, d, d, d)
        add_trace(difference, 48, h, h, h)
        for sign, middle, words, gram in CERTIFICATE:
            for i, left in enumerate(words):
                for j, right in enumerate(words):
                    add_trace(difference, -gram[i][j], {"": 1, "d": sign},
                              adjoint(left), middle, right)
        self.assertEqual({w: c for w, c in difference.items() if c}, {})


def wing_coefficients(eta, theta):
    """Quadratic form of λ_max − (1+η²)^{−1/2} in one added level."""
    s = 1 + eta * eta
    root = s ** 0.5
    alpha = 1 / root
    half = eta / 2
    A = 1 / (1 + 1j * (theta - half))
    B = 1 / (1 + 1j * (theta + half))
    zeta = (1 + 1j * eta) / root
    p_coef = -alpha / 2 + (root / 2) * abs(A) ** 2
    r_coef = -alpha / 2 + (root / 2) * abs(B) ** 2
    gamma = -1 + root * zeta * A.conjugate() * B
    return p_coef.real, r_coef.real, abs(gamma) ** 2


class FloorWing(unittest.TestCase):
    def test_top_eigenvalue_is_locally_minimized_through_the_threshold(self):
        # Q = P|e|² + R|f|² + Re(γ conj(e) f) is positive semidefinite
        # exactly when η ≤ 2√2, for every added level inside the spectrum.
        for eta, theta, expect_psd in (
            (1.7, 0.0, True),
            (1.7, 0.4, True),
            (2 * 2 ** 0.5, 0.0, True),
            (2 * 2 ** 0.5, 0.7, True),
            (3.0, 0.0, False),
            (3.0, 1.2, True),
        ):
            p_coef, r_coef, gamma_sq = wing_coefficients(eta, theta)
            disc = 4 * p_coef * r_coef - gamma_sq
            self.assertGreaterEqual(p_coef, -1e-12)
            self.assertGreaterEqual(r_coef, -1e-12)
            if expect_psd:
                self.assertGreaterEqual(disc, -1e-9)
            else:
                self.assertLess(disc, 0)

    def test_exact_matrix_matches_the_quadratic_form(self):
        try:
            import numpy as np
        except ImportError:
            self.skipTest("numpy is not installed")
        eta, theta, amp = 1.7, 0.3, 1e-3
        alpha = 1 / (1 + eta * eta) ** 0.5
        half = eta / 2
        p_coef, _, _ = wing_coefficients(eta, theta)
        e = np.array([1.0, amp, 0.0], complex)
        f = np.array([0.0, 0.0, 1.0], complex)
        e = e / np.linalg.norm(e)
        f = f - e * np.vdot(e, f)
        f = f / np.linalg.norm(f)
        levels = np.array([-half, theta, half])
        coupling = np.outer(e, f.conj()) + np.outer(f, e.conj())
        response = coupling / (1 + 1j * (levels[:, None] - levels[None, :]))
        response = 0.5 * (response + response.conj().T)
        top = np.linalg.eigvalsh(response)[-1]
        self.assertAlmostEqual(top - alpha, p_coef * amp * amp, places=9)


def off_center_polynomial(q, z):
    return (
        16*q**3*z**4 - 79*q**3*z**3 + 313*q**3*z**2 - 636*q**3*z + 720*q**3
        - 32*q**2*z**4 + 245*q**2*z**3 - 551*q**2*z**2 + 648*q**2*z + 432*q**2
        + 20*q*z**4 - 140*q*z**3 + 410*q*z**2 - 114*q*z + 684*q
        - 4*z**4 + 28*z**3 - 64*z**2 + 156*z + 108
    )


class TwoLevelWitness(unittest.TestCase):
    def test_two_level_witness_is_a_square(self):
        # 16 h^2 sin^4 - 16 h^2 sin^2 + 4 h^2 + 1 = 1 + 16 h^2 (sin^2 - 1/2)^2
        h, s = 1.1, 0.3
        left = 16*h*h*s**2 - 16*h*h*s + 4*h*h + 1
        right = 1 + 16*h*h*(s - 0.5)**2
        self.assertAlmostEqual(left, right, places=12)
        try:
            import numpy as np
        except ImportError:
            return
        import math
        t = 0.7
        a = 1 / math.sqrt(1 + 4*h*h)
        r = math.sqrt(1 + 4*h*h)
        d = (1 + r) / 2
        v = np.array([math.cos(t), math.sin(t)])
        u = np.array([-math.sin(t), math.cos(t)])
        levels = np.array([-h, h])
        coupling = np.outer(u, u) - np.outer(v, v)
        response = coupling / (1 + 1j * (levels[:, None] - levels[None, :]))
        response = 0.5 * (response + response.conj().T)
        overlap = np.array([(d + 1j*x) / ((1 + h*h - x*x) + 2j*x) for x in levels])
        image = response @ (v * overlap)
        got = np.real(np.vdot(image, (response + a*np.eye(2)) @ image))
        bracket = 1 + 16*h*h*(math.sin(t)**2 - 0.5)**2
        expect = -2*h*h*bracket*math.cos(2*t)**2 / (1 + 4*h*h)**2
        self.assertAlmostEqual(got, expect, places=12)


class OffCenterOddPort(unittest.TestCase):
    def test_off_center_odd_port_is_nonpositive(self):
        # Bernstein coefficients of P(q, 2u) in degree (3, 4) are nonnegative.
        from math import comb
        degree_q, degree_u = 3, 4
        monomials = {}
        # Expand P(q, 2u) by evaluating the monomial substitution on the known polynomial.
        # Coefficients of q^i z^j are read off by finite differences on a grid of powers.
        raw = {
            (3, 4): 16, (3, 3): -79, (3, 2): 313, (3, 1): -636, (3, 0): 720,
            (2, 4): -32, (2, 3): 245, (2, 2): -551, (2, 1): 648, (2, 0): 432,
            (1, 4): 20, (1, 3): -140, (1, 2): 410, (1, 1): -114, (1, 0): 684,
            (0, 4): -4, (0, 3): 28, (0, 2): -64, (0, 1): 156, (0, 0): 108,
        }
        scaled = {}
        for (i, j), value in raw.items():
            scaled[(i, j)] = value * (2 ** j)
        worst = 0
        for alpha in range(degree_q + 1):
            for beta in range(degree_u + 1):
                coeff = 0
                for i in range(alpha + 1):
                    for j in range(beta + 1):
                        coeff += scaled.get((i, j), 0) * comb(alpha, i) / comb(degree_q, i) * comb(beta, j) / comb(degree_u, j)
                worst = min(worst, coeff)
        self.assertGreaterEqual(worst, -1e-9)
        self.assertGreater(off_center_polynomial(0.3, 0.25), 0)
        try:
            import numpy as np
        except ImportError:
            return
        q, theta = 0.3, 0.5
        h = 2 ** 0.5
        sm = ((1 - q) / 2) ** 0.5
        port_v = np.array([sm, q ** 0.5, sm])
        odd = np.array([-1.0, 0.0, 1.0])
        odd = odd - port_v * np.dot(port_v, odd)
        odd = odd / np.linalg.norm(odd)
        levels = np.array([-h, theta, h])
        coupling = np.outer(odd, odd) - np.outer(port_v, port_v)
        response = coupling / (1 + 1j * (levels[:, None] - levels[None, :]))
        response = 0.5 * (response + response.conj().T)
        overlap = np.array([(2 + 1j * x) / (3 - x * x + 2j * x) for x in levels])
        image = response @ (port_v * overlap)
        got = np.real(np.vdot(image, (response + np.eye(3) / 3) @ image))
        den = 81 * ((theta ** 2 - 1) ** 2 + 8) ** 2
        expect = -q * off_center_polynomial(q, theta ** 2) / den
        self.assertAlmostEqual(got, expect, places=12)


if __name__ == "__main__":
    unittest.main()
