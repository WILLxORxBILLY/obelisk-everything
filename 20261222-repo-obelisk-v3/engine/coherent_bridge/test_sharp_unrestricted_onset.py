"""Symbolic checks for the weak-response reduction and the two sharp coefficients."""
import unittest

try:
    import sympy as s
except ImportError:
    s = None


@unittest.skipIf(s is None, 'requires SymPy')
class SharpUnrestrictedOnset(unittest.TestCase):
    def test_response_and_schur_scalar(self):
        h = s.sqrt(2)
        G = s.Matrix([[0,h],[h,0]])
        T = s.diag(-1,1)
        A = (T-s.I*(G*T-T*G))/9
        self.assertEqual(A+s.I*(G*A-A*G),T)
        V = s.Matrix([[1,s.I*h]])
        b = -s.I*V*A*(s.eye(2)-s.I*G).inv()
        D = s.simplify((-s.I*(V*b.H-b*V.H))[0])
        self.assertEqual(D,-s.Rational(10,9))
        self.assertEqual(s.simplify(D-(b*A.inv()*b.H)[0]),-1)

    def test_separate_maxima(self):
        # k²=d/2; use tau=d/epsilon and divide by epsilon².
        t=s.symbols('tau', real=True)
        cost=6*(s.Rational(3,4)*t-s.Rational(9,4)*t*t)
        q=cost-81*2*(t/2)**2
        full=q-s.Rational(729,4)*(5*t/9)**2
        for jet, result in [(q,s.Rational(1,384)), (full,s.Rational(1,784))]:
            optimum, = s.solve(s.diff(jet,t),t)
            self.assertGreater(optimum,0)
            self.assertLess(s.diff(jet,t,2),0)
            self.assertEqual(jet.subs(t,optimum)/36,result)
