"""Small exact controls for the corrections and examples in the audit."""
from math import comb
from fractions import Fraction as Q
from itertools import product, combinations
from masks import inspect_menu
if not __debug__:raise RuntimeError("Assertions required")
def mul(x,y):
    a,b=x;c,d=y
    return a*c-b*d,a*d+b*c
def conj(z):return z[0],-z[1]
def mod2(z):return mul(z,conj(z))[0]
def scale(a,z):return tuple(a*x for x in z)
eta=(Q(4,5),Q(3,5));delta=Q(24,25),Q(7,25);a=Q(9,10)
u,w=mul(eta,conj(delta)),mul(eta,delta)
def f(z):return (1/a-z[0])/z[1]
x,x1=(1,-f(u)),(1,f(w))
y1,y=mul(u,x),mul(u,x1)
p,q=scale(a,conj(y1)),scale(a,mul(mul(eta,eta),conj(y)))
assert (p,q)==(mul(conj(u),scale(a,conj(x))),mul(conj(u),scale(a,mul(mul(eta,eta),conj(x1)))))
assert all(z[0]==1 and x[1]<z[1]<x1[1] for z in (p,q))
R=mod2(y)-mod2(x);I=mul(eta,conj(mul(y,x)))[1];R1=mod2(y1)-mod2(x1)
assert (R,I,R1)==(Q(175,1089),Q(3325,14256),-Q(175,1089))
print('Four bisector incidences pass. Initial and next defects',R,I,R1)
v=Q(-2,3),Q(-2,3),Q(-1,3)
assert sum(x*x for x in v)==1 and (1+sum(v))/4==Q(-1,6)
print('Affine pair test on unit vector',v,'gives',(1+sum(v))/4)
for k in (5,4):
    keys={min(x,1023^x) for x in range(1024) if bin(x).count('1')==k}
    assert len(keys)==comb(10,k)//(2 if k==5 else 1)
    print('Split at',k,'unmarked classes',len(keys),'bits',(len(keys)-1).bit_length())
for k in (3,4):
    ans={Q(x,24**k) for x in (a*b*c*d for a,b,c,d in product(*([[5,7,11,19,17,13]]*k+[[1]]*(4-k))))}
    assert len(ans)==comb(k+5,5)
    print('Word length',k,'different probabilities',len(ans))
for masks,expect in [([7],(1,2)),([7,4],(2,3)),([7,4,2],(3,4)),([4,2,1],(3,6)),([7,6,5,3],(3,2))]:
    h,W=inspect_menu(3,masks)
    assert (h,W)==expect
    print('Masks',masks,'qubits, bits, worst pulses',h,3-h,2*W-1)
