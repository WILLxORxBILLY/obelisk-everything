"""Exact scalar checks for theory/acquisition/spectral-overlap-threshold.md."""
from fractions import Fraction as F
import unittest


class SpectralOverlapThreshold(unittest.TestCase):
    def test_potential_certificate(self):
        def u(z):
            return F(7, 10)*(3+z)/((3+z)**2-8*z)+F(3, 10)/(1+z)

        # After clearing the displayed denominator both sides have degree <= 3.
        for z in map(F, [0, 1, 2, 3]):
            self.assertEqual((u(z)-F(22, 45))*45*(1+z)*((z-1)**2+8),
                             (2-z)*(22*z*z-23*z+9))
        self.assertLess(23**2-4*22*9, 0)
        energy = F(7, 10)*u(F(2))+F(3, 10)*u(F(0))
        self.assertEqual(energy, F(113, 225))
        purity = F(22, 45)**2/energy
        self.assertEqual(purity, F(484, 1017))
        self.assertEqual((purity-F(1, 9))/F(8, 9), F(371, 904))

    def test_orthogonality_cancellation_is_sharp_for_two_levels(self):
        # Ordered spectral overlaps +1/2, -1/2, e.g. u,v even/odd endpoints.
        z = [F(1, 2), F(-1, 2)]
        k = [[1, F(1, 9)], [F(1, 9), 1]]
        mixed = sum(z[i]*z[j]*k[i][j] for i in range(2) for j in range(2))
        self.assertEqual(mixed, (1-F(1, 9))*sum(map(abs, z))**2/2)
