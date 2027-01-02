"""Sharp q=0 face: sign/identity certificate for both multiplier sets in stationary.py.
Run with ordinary Python 3 and SymPy. No near-equality digit subtraction.
"""
from fractions import Fraction as F
from math import isqrt
import sympy as s


class I:
    def __init__(self,a,b=None):
        if isinstance(a,I):self.lo,self.hi=a.lo,a.hi
        else:self.lo,self.hi=F(a),F(a if b is None else b)
        assert self.lo<=self.hi
    def __add__(a,b):
        b=I(b);return I(a.lo+b.lo,a.hi+b.hi)
    __radd__=__add__
    def __neg__(a):return I(-a.hi,-a.lo)
    def __sub__(a,b):return a+-I(b)
    def __rsub__(a,b):return I(b)+-a
    def __mul__(a,b):
        b=I(b);l=[x*y for x in (a.lo,a.hi) for y in (b.lo,b.hi)];return I(min(l),max(l))
    __rmul__=__mul__
    def __truediv__(a,b):
        b=I(b);assert b.lo>0;return a*I(1/b.hi,1/b.lo)
    def sqrt(a):
        S=10**24
        def floorroot(x):return isqrt(x.numerator*S*S//x.denominator)
        return I(F(floorroot(a.lo),S),F(floorroot(a.hi)+1,S))


def coefficients(r,y,Q,t,g):
    k=1-r; a=(1+k)*y; f=F(9,4)-y*y; H=k+a*a
    v=Q*t/2;A=1+Q*t*t/4;C=A+v*r
    n=(1+r)*(1+r)*(A-(g+v)*k);z=(1-2*r)*(1-2*r)*(A+g+v);o=g*(1+r)*(1-2*r)*a
    return k,a,f,H,v,A,C,n,z,o


def proof():
    # Cover the ENTIRE former face residual, not only the surviving leaves.
    r=I('.002','.0065'); y=I('1.48','1.5'); Q=I('10','10.01'); t=I('.0050233','.0050235');g=I('.95319','.95320')
    k,a,f,H,v,A,C,n,z,o=coefficients(r,y,Q,t,g)
    rho=2*o/(z-n+((z-n)*(z-n)+4*o*o).sqrt());lam=z+o*rho
    assert (n*z-o*o).hi<0 and o.lo>0 and lam.lo>0
    # Complex J=(u,v0)^t of generator edges to q. Schur diagonal nullity fixes
    # Re(conj(u)*v0)=(|u|²-k|v0|²)/(2a). Thus projection onto e=(rho,1)/sqrt(1+rho²)
    # has diagonal coefficients h1,h2, without any reality/real-phase assumption.
    h1=(rho*rho+rho/a)/(1+rho*rho); h2=(1-rho*k/a)/(1+rho*rho)
    # |det B|² <= ||B_p||² ||B_q||², ||B_p||² <= 2f(1+r)², ||B_q||² <= ||J_q||².
    wcost=C*(1+r)*(1+r)*2*f/H
    L1=lam*h1-(A-v)-wcost;L2=lam*h2-k*k*(A+v*k)-wcost
    margin=min(L1.lo,L2.lo)
    print('Exact common loss per squared null-column norm exceeds',int(1000*margin)/1000)
    assert margin>F('.80')

    # Symbolically match constant and both anchor quadratic terms of the 4-mode tangent
    # for the active column to the 3-mode stationary envelope, with the SAME t,g,U.
    r,y,Q,t,g=s.symbols('r y Q t g'); k,a,f,H,v,A,C,n,z,o=coefficients(r,y,Q,t,g)
    ell=1-r*k
    O=A*(ell+a*a)-Q*ell**2-v*(1-k**3-r**3+r*a*a)-g*r*H
    O3=A*(ell+a*a)-Q*ell**2-(3*v+g)*r*k-(v+g)*r*a*a
    assert s.expand(O-O3)==0 and s.expand((1+r)**2*(A-v*(1-r)-g*k)-n)==0
    assert s.expand((1-2*r)**2*(A-v*(-k-r)+g)-z)==0
    print('PASS: two multiplier regimes, one rational rectangle, symbolic active-envelope match.')


if __name__=='__main__':proof()
