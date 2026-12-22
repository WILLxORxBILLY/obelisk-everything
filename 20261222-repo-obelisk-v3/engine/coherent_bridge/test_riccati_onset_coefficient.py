"""Exact jet of the attaining probe, in the normalization δ=η²−8."""
import unittest

try:
    import sympy as sp
except ImportError:
    sp = None


@unittest.skipIf(sp is None, 'requires SymPy')
class RiccatiCostCoefficient(unittest.TestCase):
    def test_dimension_free_envelope_and_penalty(self):
        x, w, r, z = sp.symbols('x w r z', positive=True)
        u = w-x
        B = x+(x*x-1)*(w*w-x*x)/(16*x)
        self.assertEqual(sp.factor(B-w-u*(w*w-9)/8+u*u*(2*w+x+1/x)/16), 0)
        t = r*(1+r)
        A = 1+t/r**2
        budget = z*(1+z)*(1+t/(r*(r-z)))**2/A
        cost_loss = (1+r)*(budget/A-z/(1+z))
        self.assertEqual(sp.diff(cost_loss,z).subs(z,0).simplify(), 0)
        self.assertEqual(sp.diff(cost_loss,z,2).subs({r:1,z:0})/2, sp.Rational(20,3))

    def test_attaining_generator_exact_jet(self):
        e, b = sp.symbols('e b', real=True)
        w=3+e; x=w-e/6; r=(x-1)/2; t=r*(1+r)
        h2=(w*w-1)/4; z=e/12+b*e**2
        # Exact norm relation for the three-coordinate generator, denominators cleared.
        residual=((h2-t)*(r-z)**2-z*(1+z)*((r-z)**2+t)).expand()
        self.assertEqual(residual.coeff(e,0),0)
        self.assertEqual(residual.coeff(e,1),0)
        b0, = sp.solve(residual.coeff(e,2), b)
        C=(x+(1+r)*z/(1+z)).subs(b,b0)
        self.assertEqual(sp.series(C-w,e,0,3).removeO(), e**2/16)
        self.assertEqual(sp.limit((C*C-w*w)/(w*w-9)**2,e,0), sp.Rational(1,96))
