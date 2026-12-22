"""Symbolic checks for acquisition/quadratic-threshold-onset.md."""
import unittest

try:
    import sympy as sp
except ImportError:
    sp = None


@unittest.skipIf(sp is None, 'symbolic checks require SymPy')
class QuadraticThresholdOnset(unittest.TestCase):
    def test_envelope_at_contact(self):
        x, w = sp.symbols('x w', positive=True)
        B = x+(x*x-1)*(w*w-x*x)/(16*x)
        self.assertEqual(sp.factor(sp.diff(B,x).subs(x,w)-(9-w*w)/8), 0)
        contact = {x:3,w:3}
        self.assertEqual(sp.diff(B,x,2).subs(contact), -sp.Rational(7,6))
        stride = (sp.Rational(3,4)/sp.Rational(7,6))
        self.assertEqual(6*(3*stride/4-7*stride**2/12), sp.Rational(81,56))

    def test_three_mode_joint_jet(self):
        t,z=sp.symbols('t z',real=True)
        h=sp.sqrt(2); phi=(-1+2*sp.I*h)/3; N=1+t*t/2
        e=sp.Matrix([1,t,-t*t*sp.conjugate(phi)/2]); f=sp.Matrix([-t*t*phi/2,t*phi,1]); T=e*f.H+f*e.H
        P=e*e.H+f*f.H; th=[-h,0,h]
        X=sp.Matrix(3,3,lambda j,k:sp.expand_complex(T[j,k]/(1+sp.I*(th[j]-th[k]))).expand())
        def jet(v):
            return sp.series(sp.cancel(v),t,0,6).removeO().subs(t*t,z)
        S,C,J=jet((X**2).trace()/N**4),jet((P*X).trace()/N**4),jet(X.det()/N**6)
        x1,x2=sp.symbols('x1 x2'); lam=sp.Rational(1,3)+x1*z+x2*z*z
        char=(lam**3-S*lam/2-J).expand()
        sol=sp.solve([char.coeff(z,1),char.coeff(z,2)],(x1,x2),dict=True)[0]
        for den,expected in [(S**2,-384),(S**2+C**2,-784)]:
            self.assertEqual(sp.series(4*lam.subs(sol)**2/den,z,0,3).removeO(),9+expected*z*z)
