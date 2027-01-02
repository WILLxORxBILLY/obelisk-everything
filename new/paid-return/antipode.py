"""Strict rational enclosures and startup audit. Run beside floor48 or pass its path."""
from pathlib import Path
import sys
sys.dont_write_bytecode=True
sys.path.insert(0,str(Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent.parent/'floor48'))
from rail import K,r,cap,stock
from fractions import Fraction as F
assert __debug__
b=stock()[0]
def gen(i,t):
 if isinstance(t,int):return b[i][t]
 u=K(gen((i+1)%6,t[0]),gen((i-1)%6,t[1]))
 assert cap(u) and r(u)>F(1,64)
 return u
alpha=gen(0,((2,(1,0)),((2,1),(1,0))))
beta=gen(3,(2,(2,1)))
l,h=F(199,200),F(201,200)
e,E=F('3.92792'),F('3.92793')
o,O=F('2.03670'),F('2.03671')
assert e*e<F(108,7)<E*E and o*o<F(112,27)<O*O
T,t=F('.29189'),F('.29187')
assert t*t<F(112,27)*r(beta)<T*T
C,c=F('.83755'),F('.83754')
assert c*c<r(alpha)<C*C
a=F('.916')
assert all(r(b[i][0])>a*a for i in (1,5))
d,D=F('.9506'),F('.9699')
assert d<e*c*t*l*l<E*C*T*h*h<D
f=F(1,8)
# Shrink then adjacent U,V and W. Smallest U,V after six shrink steps.
u=t*l*a*d**6
v=T*h*D**6
assert f<u and v<1 and f<e*l*u*u<E*h*v*v<1
g,G=F('.279'),F('.483')
assert g<o*l*e*l*u*u*a<O*h*E*h*v*v<G
assert e*l*g>1 and E*h*G<8
p,P=F('.464'),F('.539')
assert p<d/O/h and P>1/o/l/a and O*h*D**24<1 and o*l*a*a>1
assert t*l*p*d>f and t*l*p>f
assert e*l*g*d*l/h>a and d*(l/h)**2>a
assert 8*h*h*G*P*D**25<1
assert t*l/(8*h*h*G*P)>f
assert d*l/h<1 and D*h/l<1
# Early aperture step can be a hit, then the rest always fit.
assert min(c*e*l,a*o*l,g*e*l)>1
assert O*h*r(beta)<1 and O*O*h*h*r(beta)<1 and r(beta)>F(1,64)
assert E*h*T*h*P<1 and t*l*p>C*h/8/l
m,M=o*l*p*p,O*h*P*P
assert f<m<M<1
x,X=e*l*t*l*p*m,E*h*T*h*P*M
assert f<x<X<1 and X*O*h<1 and x>h/l/8
assert o*l*x*x>0
# High 3
n,N=t*l*a,T*h
w,W=e*l*n*n,E*h*N*N
k,J=o*l*a*w,O*h*W
y,Y=e*l*k*n,E*h*J*N
assert f<n<N<1 and f<w<W<1 and f<k<J<1 and f<y<Y<1
assert y*o*l>1 and r(beta)>(Y*h/l/8)**2
# Low 0 candidates from j=1 through j_q, then one extra simultaneous shrink of p,q.
assert d*l/h*o*l*p*a>f and D*h/l<1
assert e*l*t*l*p*o*l*p*a*d > F('.36')
assert o*l*F('.36')**2>f
assert E*h*T*h*P<1 and O*h*(E*h*T*h*P)**2<1
assert d**6*(l/h)**7/(E*h)>f
assert m*d**2>f and x*d**3>f
assert O*h*(X*D**3)**2*E*h<1
assert (l/h)**7*d**6*l/h>f
assert (o*l*F('.36')**2)/(C*h/l)>f
print('Exact antipodal startup and strict bounds passed. First fits by shrink indices 24 and 25.')
