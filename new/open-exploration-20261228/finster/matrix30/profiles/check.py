from fractions import Fraction as F
from itertools import product
from sympy import diag,eye,Rational as Q
assert __debug__
# 11 fake labels. Each cross entry is realized by an actual pair, not the joint array.
a=F(103,50);g=a-1; d=g*g
s=F(77,100);e=(11*s-4*a)/10; L=s+F(7,50)*d
assert e>0 and g*g<d+e<(1+a)**2 and F(3,2)*s+d/2>F(17,10)
assert L<F(47,50) and 11*s>4*a>e
assert (1+F(34,1000)*a)**2<d+e<(1+F(35,1000)*a)**2
print('11-label pairwise-only control',s,e,d,L)
# Actual pure action on same-axis twins. Compare with exact matrix replay of 200.
t=F(1,10000)
for h,P,target in [(3+t,17+18*t+t*t,8+12*t),(3-t,17-6*t+t*t,8),
    (-1+t,1+2*t+t*t,4*t),(-1-t,1+10*t+t*t,8*t)]:
    assert P-h*h==target
assert 12*t>4*t and 16>12*t+16*(F('1.3')**2-1)
print('pure index 20 at epsilon=1/100 by the two parity blocks')
# Full input matrices for a strict moving-plane group. Sin(angle)=200/10001.
q=Q(1,4)
def R(t):
    U=eye(4)
    U[0,0]=U[2,2]=(1-t*t)/(1+t*t)
    U[2,0]=2*t/(1+t*t)
    U[0,2]=-U[2,0]
    assert U.T*U==eye(4)
    return U
def group(t):
    mu=[]
    for z,U in [(1,eye(4)),(-1,R(t))]:
        A=diag(*[Q(5,2)+z*q,Q(5,2)-z*q,-Q(1,2)+z*q,-Q(1,2)-z*q])
        X=U*A*U.T
        assert X.det()==Q(297,256) and X.trace()==4
        mu.append((X,U*diag(*map(abs,A.diagonal()))*U.T))
    J=sum((X*Y*X*Y).trace() for (X,_),(Y,_) in product(mu,repeat=2))/16
    H=sum((A*B).trace()**2 for (_,A),(_,B) in product(mu,repeat=2))/64
    return J-H,2*H-J
V,D=group(Q(1,100))
assert V>9 and D<Q(25,16) and Q(297,256)<Q(25,16)
print('variable orientation strict test',V,D)
assert group(Q(1,2))[0]<9
# Two radii 1,2 on the same ordered axis illustrate failure if variance is ignored.
gbar=F(3,2)**2-1
G=F(3,2);V=F(4+9+9+16,4)
assert G>gbar and 4*(1+G)>V
print('balanced radial debit',4*(1+G)-V)
