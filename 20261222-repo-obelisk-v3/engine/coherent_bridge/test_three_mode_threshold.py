"""Exact algebra certificates for theory/acquisition/three-mode-threshold.md."""
from fractions import Fraction as F
import unittest


class ThreeModeThreshold(unittest.TestCase):
    def test_polynomial_certificates(self):
        # All three differences are polynomials of degree <= 6. Seven distinct
        # rational roots certify each identity everywhere, not just on a grid.
        for i in range(7):
            r = F(i, 12)
            a, b, c = 1+r, 2-r, 1-2*r
            p = r*(1-r)
            l, B = 1-p, (1-r)*b*b
            self.assertEqual(B-r*a*a-2*c*c, (1+r)*(2+r)*c)
            self.assertEqual((B-r*a*a)*(B-2*c*c)-2*a*a*b*b*c*c,
                             3*r*(1-r)*(1+r)*c*(2+4*r-r*r))
            self.assertEqual(4*l*l-B, r*r*(4*r*r-7*r+7))

    def test_cycle_sign_and_elimination(self):
        # Integer-scaled D, so all complex arithmetic below is exact in binary64.
        # Evaluate the original determinant independently by the Leibniz formula.
        from itertools import permutations
        for j in range(5):
            r = F(j, 8)
            d = [8, -j, j-8]
            for u, v, y in [(1+2j, 2-3j, 2), (2+3j, -1+2j, 3), (0, 1j, 1)]:
                g = [[1, u, 1j*y], [u.conjugate(), 0, v], [-1j*y, v.conjugate(), -1]]
                t = [[(d[i] if i == k else 0) + 1j*(d[k]-d[i])*g[i][k]
                      for k in range(3)] for i in range(3)]
                det = 0
                for perm in permutations(range(3)):
                    inv = sum(perm[i] > perm[k] for i in range(3) for k in range(i+1, 3))
                    det += (-1)**inv*t[0][perm[0]]*t[1][perm[1]]*t[2][perm[2]]
                self.assertEqual(det.imag, 0)
                a, b, c, p = 1+r, 2-r, 1-2*r, r*(1-r)
                x2, z2, k = (u*u.conjugate()).real, (v*v.conjugate()).real, (u*v).real
                Q = a*a*x2+b*b*y*y+c*c*z2
                rhs = (1-r)*b*b*y*y + r*a*a*x2+2*c*c*z2+2*a*b*c*y*k
                self.assertEqual(det.real/8**3, Q+p-rhs)
