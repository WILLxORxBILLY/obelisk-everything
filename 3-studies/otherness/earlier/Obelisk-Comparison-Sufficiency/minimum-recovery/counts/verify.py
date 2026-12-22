"""Exact checks for the mismatch profile model. Requires SymPy."""
from itertools import product
import sympy as s
if not __debug__:
    raise RuntimeError('Enable assertions')
print('SymPy',s.__version__)
D=s.ones(4)-s.eye(4)
H=s.Matrix([[1,1,1,1],[1,1,-1,-1],[1,-1,1,-1],[1,-1,-1,1]])
assert H*H==4*s.eye(4)
assert H.T*s.diag(3,-1,-1,-1)*H==4*D
assert D.eigenvals()=={3:1,-1:3}
assert (D.T*D).eigenvals()=={9:1,1:3}
print('Raw mismatch 3,-1,-1,-1. Squared response 9,1,1,1.')
B=s.diag(0, s.Rational(1,3),s.Rational(1,3),s.Rational(1,3),0)
B[0,4]=B[4,0]=-s.Rational(1,2)
def pair(p,q):
    return (p.T*B*q)[0]
def lift(bag):
    t,x,y,z=H*s.Matrix(bag)
    return s.Matrix([1,x,y,z,(x*x+y*y+z*z)/3-t*t])/t
def unlift(P):
    return H*s.Matrix([1,*P[1:4]])/(4*P[0])
def check(M):
    return all(s.simplify(a)==0 for a in M)
p,q=s.Matrix(s.symbols('p:4')),s.Matrix(s.symbols('q:4'))
P,Q=lift(p),lift(q)
assert s.cancel(pair(P,Q)-1-2*(p-q).dot(D*(p-q))/(3*sum(p)*sum(q)))==0
assert check(unlift(P)-p)
assert s.cancel(pair(P,P)-1)==0
a,b,c,d=s.symbols('a b c d',positive=True)
U=lift([a,b,c,d])
R=2*U*U.T*B-s.eye(5)
assert check(R*R-s.eye(5)) and check(R.T*B*R-B)
print('Lift, recovery and profile sign reversal verified')
p,q=s.ones(4,1),s.Matrix([2,1,1,1])
r=unlift(2*pair(lift(p),lift(q))*lift(q)-lift(p))
assert r==s.Matrix([s.Rational(11,3),s.Rational(1),s.Rational(1),s.Rational(1)])
print('Rational example:',list(p),list(q),list(r))
t,x,y,z=s.symbols('t x y z',real=True,positive=True)
coords=[t,x,y,z]
F=lift(H*s.Matrix(coords)/4)
J=F.jacobian(coords)
g=s.simplify(J.T*B*J)
assert g==s.diag(-1,*([s.Rational(1,3)]*3))/t**2
I=g.inv()
idx=range(4)
G={(i,j,k):s.simplify(sum(I[i,l]*(g[l,k].diff(coords[j])+g[j,l].diff(coords[k])
        -g[j,k].diff(coords[l]))/2 for l in idx)) for i,j,k in product(idx,repeat=3)}
for i,j,k,l in product(idx,repeat=4):
    v=G[i,l,j].diff(coords[k])-G[i,k,j].diff(coords[l])+sum(
        G[i,k,m]*G[m,l,j]-G[i,l,m]*G[m,k,j] for m in idx)
    assert s.simplify(v-int(i==k)*g[j,l]+int(i==l)*g[j,k])==0
print('Pulled-back metric and 256 constant-curvature identities verified')
u,h=s.symbols('u h',real=True)
def path(f):
    return s.Matrix([s.exp(u),f,0,0])
gamma=path(0)
V=gamma.diff(u)
def along(Y):
    return Y.diff(u)+s.Matrix([sum(G[i,j,k].subs(t,s.exp(u))*V[j]*Y[k]
                       for j,k in product(idx,repeat=2)) for i in idx])
assert check(along(V))
E=path(s.exp(u))-gamma
assert check(along(E))
assert check(along(along(E*s.cosh(u)))-E*s.cosh(u))
assert check(along(along(E)))
assert (along(along(E))-E)[1].subs(u,0)==-1
# Exact geodesic family through F(0) with initial velocity fixed, using lift coordinates.
P0=lift(H*s.Matrix([1,h,0,0])/4)
V0=J[:,0].subs({t:1,x:h,y:0,z:0})+h*J[:,1].subs({t:1,x:h,y:0,z:0})
# Give each geodesic the exact initial velocity of its replication orbit.
k=s.sqrt(1-h*h/3)
W=V0/k
assert s.simplify(pair(W,W)+1)==0 and s.simplify(pair(P0,W))==0
geod=P0*s.cosh(k*u)+W*s.sinh(k*u)
assert check(geod.diff(u).subs(u,0)-V0)
assert check(geod.diff(u,2)-k*k*geod)
assert check((H*unlift(geod)).diff(h).subs(h,0)-E*s.cosh(u))
print('Matched initial data. Relative separation is cosh(u) vs 1.')
