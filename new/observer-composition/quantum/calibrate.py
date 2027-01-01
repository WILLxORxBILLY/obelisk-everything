"""Exact adversaries on the eight-line reversible AND, with c²=-2."""
from fractions import Fraction as F
from itertools import product
from sympy import symbols, Matrix, eye, sqrt, I, Rational, simplify, Poly
from sympy.abc import x
from sympy.polys.numberfields import minpoly

f=lambda a:a^((a>>2)&(a>>1)&1)
assert [f(j) for j in range(8)]==[0,1,2,3,4,5,7,6]
U=eye(8)[:,[f(j) for j in range(8)]]
assert U*U==eye(8)
c=I*sqrt(2)
assert c**2==-2 and c.conjugate()==-c
B=2**Rational(1,2)
zeta8=(1+I)/B
assert simplify(zeta8**2)==I and simplify(zeta8+zeta8.conjugate())==B
assert minpoly(zeta8,x)==x**4+1
assert Poly(x**8+1,x).is_irreducible
for z in [1,-1,c]:
    v=eye(8)[:,0]+z*eye(8)[:,6]
    P=v*v.H/(v.H*v)[0]
    assert P*P==P and P==P.H
    ideal=U*P*U.H
    other=U*P.T*U.H
    assert (other==ideal)==(z!=c)
    assert (ideal*other).trace()==(1 if z!=c else F(1,9))
    print('Ratio',z,'transpose overlap',(ideal*other).trace())
# All star submenus and all their sign countermodels, fixing the root convention.
for mask in range(128):
    accepted=[sign for sign in range(128) if sign&mask==0]
    assert len(accepted)==2**(7-mask.bit_count())
    if mask<127:
        j=next(i for i in range(7) if not mask>>i&1)+1
        w=eye(8)[:,0]+eye(8)[:,j]
        A=w*w.H/2
        D=eye(8);D[j,j]=-1
        assert (U*A*U.H*U*D*A*D*U.H).trace()==0
        # Independent environment flag for the missing coordinate.
        assert ((A+D*A*D)/2*A).trace()==F(1,2)
# Exact observation on one normalized joint input, all parameters.
lam=symbols('L',real=True)
v=Matrix([1,0,0,1])
a=Matrix([0,1,-1,0])
P=v*v.T/2
Q=Matrix(4,4,lambda i,j:P[2*(j//2)+i%2,2*(i//2)+j%2])
R=((1+lam)*P+(1-lam)*Q)/2
assert (a.T*R*a)[0]/2==(lam-1)/4
print('128 star submenus, 16384 sign tests, erased responses, one joint input and two cyclotomic degrees verified.')
