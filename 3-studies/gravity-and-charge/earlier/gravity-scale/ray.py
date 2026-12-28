"""Null rotations and the stronger isolated-packet test."""
import sympy as s
from fractions import Fraction as F
from split import boost, pushed, distance

def main():
    # Null coordinates (v=t+x,u=t-x,y,z), norm -v*u+y^2+z^2
    b,h=s.symbols('b h',real=True)
    def N(a):
        return s.Matrix([[1,a*a,2*a,0],[0,1,0,0],[0,a,1,0],[0,0,0,1]])
    g=s.diag(0,0,1,1)
    g[0,1]=g[1,0]=-s.Rational(1,2)
    p=s.Matrix([2,0,0,0])
    assert N(b)*p==p and N(b).det()==1
    assert s.simplify(N(b).T*g*N(b)-g)==s.zeros(4)
    assert (N(b)*N(h)-N(b+h)).applyfunc(s.expand)==s.zeros(4)
    v,u,y,z=s.symbols('v u y z',real=True)
    q=N(b)*s.Matrix([v,u,y,z])
    assert s.simplify(q[2]/q[1]-y/u)==b
    print('Null rotation preserves metric and p, translates y/u by its parameter.')
    # Check that the scaled cumulative distribution reaches a 3/4 gap.
    x=s.symbols('x',positive=True)
    assert s.integrate(2*x,(x,0,1))==1
    assert s.integrate(2*x-x/2,(x,0,1))==s.Rational(3,4)
    for m in (2,4,8,10,16,20,32,64,128,256,512,1024):
        mu={(F(j,m),F(j,m),F(0),F(0)):F(2*j-1,m*m) for j in range(1,m+1)}
        doubled=pushed(mu)
        assert sum(mu.values())==sum(doubled.values())==1
        assert all(boost(q)==tuple(2*r for r in q) for q in mu)
        assert sum(mass for q,mass in doubled.items() if q[0]<=1)==F(1,4)
        assert distance(mu,doubled)==F(3,4)
    print('Isolated ray, 12 even window lengths through 1024. At T: split 1, unsplit 1/4, distance 3/4.')

if __name__=='__main__':
    if not __debug__: raise RuntimeError('Enable assertions')
    main()
