"""Scalar identities in theory/acquisition/maximal-overlap-threshold.md."""
from fractions import Fraction as F
import unittest


class MaximalOverlapThreshold(unittest.TestCase):
    def test_chord_factorization(self):
        # U(d)=(1+id)/(1-id); rational real/imag components.
        def phase(d):
            return (1-d*d)/(1+d*d), 2*d/(1+d*d)

        for D in map(F, range(1, 11)):
            for j in range(11):
                d = D*F(j, 10)
                u, v = phase(d)
                U, V = phase(D)
                t = (D*D-d*d)/(1+D*D)
                k, l = 1+d/D*(U-1), d/D*V
                residual = ((1+t)*k-u)**2+((1+t)*l-v)**2-t*t
                self.assertEqual(residual, 4*d*(D-d)**2*(d*d-2*D*D-1)*
                                 (D-D*D*d+D*d*d+d**3)/((1+D*D)**3*(1+d*d)))
                x = d/D
                self.assertEqual(F(5, 27)-x*(1-x-x*x), (3*x-1)**2*(3*x+5)/27)

    def test_triangle_and_triangular_matrix_reductions(self):
        for p in map(F, range(1, 8)):
            for q in map(F, range(1, 8)):
                H = p+q
                self.assertEqual((H*H-p*p)*(H*H-q*q), p*q*(2*H*H+p*q))
                self.assertEqual((1+p*p)*(1+q*q), H*H+(p*q-1)**2)
        # Difference-of-squares certificate for ||Z²||_F <= ||Z||_F²/2.
        # Order: ij = 12,13,14,23,24,34. E = ||Z||².
        for a,b,c,d,e,f in [(1,2,3,4,5,6), (2,0,0,2,0,0), (0,1,0,0,0,1)]:
            P, Q = a*a+f*f, d*d+e*e+b*b
            E = P+Q+c*c
            norm2 = d*d*P+(a*e+b*f)**2
            self.assertEqual(E*E-4*norm2, (P-Q)**2+4*(a*b-e*f)**2+
                             c*c*(2*(P+Q)+c*c))
