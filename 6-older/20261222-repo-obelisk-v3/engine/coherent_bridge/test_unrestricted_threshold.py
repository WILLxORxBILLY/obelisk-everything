"""Checks for the constructive dual probe in acquisition/unrestricted-threshold.md."""
from fractions import Fraction as F
import unittest

try:
    import numpy as np
    from scipy.linalg import solve_continuous_are
except ImportError:
    np = None


class ExactRiccatiAlgebra(unittest.TestCase):
    def test_closing_polynomial(self):
        # Cubics agree at four distinct rational points, including both boundaries.
        for r in [F(0), F(1, 3), F(2, 3), F(1)]:
            self.assertEqual(r*(1+r)*(2+r)-2*(1+2*r), (r-1)*(r*r+4*r+2))

    def test_sharp_endpoint_block(self):
        # In the (v,u) basis take G off-diagonal h, with h²=r(1+r).
        for r in [F(0), F(1, 4), F(1, 2), F(1)]:
            h2 = r*(1+r)
            y = r/(1+r)
            self.assertEqual(y, h2*(1-y)**2)  # lower block of bb†
            self.assertEqual(((1+r)*(1+y))**2, 1+4*h2)


@unittest.skipIf(np is None, 'requires NumPy and SciPy')
class ConstructiveProbe(unittest.TestCase):
    def test_dual_identity_tail_and_primal_quotient(self):
        rng = np.random.default_rng(18471)
        for n in (2, 4, 11):
            I = np.eye(n-1)
            for h in (0., 0.94, np.sqrt(2.)):
                for repeated in (False, True):
                    theta = np.linspace(-h, h, n)
                    if repeated and n>2:
                        theta[1] = theta[0]
                    U = np.linalg.qr(rng.normal(size=(n,n))+1j*rng.normal(size=(n,n)))[0]
                    G = (U*theta)@U.conj().T
                    H, k = G[1:, 1:], G[1:, 0]
                    Z = solve_continuous_are(-I/2-1j*H, I, np.outer(k,k.conj()), I)
                    z = np.linalg.eigvalsh(Z)
                    self.assertGreaterEqual(z[0], -1e-12)
                    r = z[-1]
                    if r>1e-12:
                        self.assertLessEqual(r*(1+r)+(2+1/r)*sum(z[:-1]*(1+z[:-1])), h*h+1e-11)
                    Y = np.linalg.solve(I+Z,Z)
                    W = np.zeros_like(G); W[0,0] = 1; W[1:,1:] = Y
                    b = np.r_[1, -1j*(I-Y)@k]
                    np.testing.assert_allclose(W-1j*(G@W-W@G), np.outer(b,b.conj()), atol=1e-11)
                    # Use the hardest u for this b: the top eigenvector of Y.
                    u = np.r_[0, np.linalg.eigh(Y)[1][:,-1]]
                    T = np.outer(u,u.conj()); T[0,0] = -1
                    X = U@((U.conj().T@T@U)/(1+1j*(theta[:,None]-theta[None,:])))@U.conj().T
                    self.assertLessEqual(np.vdot(b,X@b).real/np.vdot(b,b).real,
                                         -1/np.sqrt(1+4*h*h)+1e-11)
