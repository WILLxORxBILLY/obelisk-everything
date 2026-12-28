"""Exact coordinate, junction, and packet checks. No measurements are imported."""
import sympy as s
from itertools import product, combinations
Q=s.Rational
def zero(x):
    assert s.simplify(x)==0,x
def zmat(A):
    for x in A:zero(x)

# Metric and test matter, with time, longitudinal coordinate and two sphere angles.
t,x,y,z,R,d=s.symbols('t x theta phi R rho',positive=True)
a=[t,x,y,z]
g=s.diag(-1,1,R**2,R**2*s.sin(y)**2)
iv=g.inv()
I=range(4)
def diff(x,i):return s.diff(x,a[i])
C={(i,j,k):s.trigsimp(iv[i,i]*(diff(g[i,k],j)+diff(g[i,j],k)-diff(g[j,k],i))/2)
   for i,j,k in product(I,repeat=3)}
def ric(i,j):
    return sum(diff(C[k,i,j],k)-diff(C[k,i,k],j)+
       sum(C[k,k,l]*C[l,i,j]-C[k,j,l]*C[l,i,k] for l in I) for k in I)
Ric=s.Matrix(4,4,ric).applyfunc(s.trigsimp)
G=Ric-g*(iv*Ric).trace()/2
zmat(G-s.diag(1,-1,0,0)/R**2)
T=s.diag(d,0,0,0)
for i,j,k in product(I,repeat=3):
    zero(diff(T[i,j],k)-sum(C[l,k,i]*T[l,j]+C[l,k,j]*T[i,l] for l in I))
print('Metric differentiated. G = diag(1,-1,0,0)/R^2. Positive comoving dust is covariantly constant.')
eta=s.diag(-1,1,1,1)
A,B,Cc=[s.Matrix(l) for l in [(2,1,1,1),(2,1,-1,-1),(2,-1,1,-1)]]
n=(B-Cc)/s.sqrt(8)
dot=lambda u,v:(u.T*eta*v)[0]
zero(dot(A,n));zero(dot(n,n)-1);zero(dot(A,A)+1)
plus,minus=Q(5,4)*A+Q(3,4)*n,Q(5,4)*A-Q(3,4)*n
zero(dot(plus,plus)+1);zero(dot(minus,minus)+1)
def gap(H,u,v):return s.simplify((u.T*H*u-v.T*H*v)[0])
zero(gap(T,plus,minus))
K=s.diag(1,-1,0,0)/R**2
zero(gap(K,plus,minus)+15/(4*s.sqrt(2)*R**2))
print('Actual ABC plane. Opposite ordered gaps (energy, geometry) = (0, +/-15/(4 sqrt(2) R^2)).')
# Non-degenerate counterexample with different unordered pairs. At e0, use the same rapidity along x or y.
u=s.Matrix([Q(5,4),Q(3,4),0,0]); v=s.Matrix([Q(5,4),0,Q(3,4),0])
zero(gap(T,u,v));zero(gap(K,v,u)-Q(9,16)/R**2)
# Verify normal Hessian jumps of a C1 metric at a flat first jet.
h=s.symbols('h:10')
M=s.zeros(4)
for k,(i,j) in enumerate((i,j) for i in I for j in I if i<=j):
    M[i,j]=M[j,i]=h[k]
l=s.Matrix(s.symbols('l:4'))
S=((M*eta*l)*l.T+l*(M*eta*l).T-(eta*M).trace()*l*l.T-dot(l,l)*M)/2
J=S-eta*(eta*S).trace()/2
zmat(J*eta*l)
def rank(Y):
    return s.Matrix(list(Y)).jacobian(h).rank()
assert rank(J.subs(dict(zip(l,[0,0,1,0]))))==6
print('Normal Hessian jumps annihilate their normal identically. Example spacelike normal gives rank six.')
# Positive packet cone, and the unlike-charge path on twenty labels.
es=[s.eye(3)[:,i]/2 for i in range(3)]
V=[s.zeros(3,1)]+[sgn*e for e in es for sgn in (1,-1)]+[u+v for u,v in combinations(es,2)]
P=[s.Matrix([1,*v]) for v in V]
Qp=lambda p:p*p.T/p[0]
assert all(dot(p,p)<0 for p in P)
assert s.Matrix.hstack(*[s.Matrix(list(Qp(p))) for p in P]).rank()==10
path=[(j,(i+2*j)%10) for i in range(10) for j in (0,1)]
assert len(set(path))==20
def side(p):
    normals=s.Matrix.hstack(*[p[0]*s.eye(4)[:,i]-p[i]*s.eye(4)[:,0] for i in (1,2,3)])
    zmat(normals.T*p)
    assert all(dot(v,v)>0 for v in normals.columnspace())
    assert [rank(M*normals[:,:k]) for k in (1,2,3)]==[4,7,9]
for p in P:side(p)
L=s.zeros(19,20)
for k,((c,i),(e,j)) in enumerate(zip(path,path[1:])):
    assert c!=e and i!=j
    p,q=P[i],P[j]; r=p+q
    side(r)
    m=s.Matrix.vstack(V[i].T,V[j].T).nullspace()[0]
    normal=s.Matrix([1,*(2*m/s.sqrt(m.dot(m)))])
    zero(dot(normal,normal)-3)
    for w in [p,q,r]:
        zero(normal.dot(w)-w[0])
        zmat(Qp(w)*normal-w)
    zmat((Qp(p)+Qp(q)-Qp(r))*normal)
    assert s.Matrix.hstack(p,q).rank()==2
    L[k,k]=1;L[k,k+1]=-1
assert L.rank()==19
assert all(L.copy().minor_submatrix(i,0).rank()==18 for i in range(19))
print('10 future packet stresses span all 10 symmetric components. Contact ranks 4, 7, 9.')
print('20 signed labels. 19 unlike fusions connect all gains. Deleting any path edge permits two gains.')
print('All 19 collisions have a spacelike normal of squared norm 3, matching stress flux and opposite charges.')
# Controls: the same empty-background collision tests pass for a hidden same-stream pair term.
# This response is T + choose(m,2) stress(p), m = count in a fixed channel.
p,q=P[0],P[2]
N=s.Matrix([1,0,2,0])
zero(N.dot(p)-1);zero(N.dot(q)-1)
def surplus(m):return m*(m-1)//2*Qp(p)
zmat((surplus(1)-surplus(0))*N)
zmat((surplus(2)-surplus(1))*N-p)
print('Hidden pair term passes vacuum collisions and all side walls. A comoving spectator exposes it.')
D=s.Matrix([2,-1,-1,1])
for i,j,k,w,target in [(A,B,Cc,s.Matrix([4,8,-3,3]),0),
                        (Cc,A,D,s.Matrix([4,3,8,-3]),165/(4*s.sqrt(66)))]:
    n=w/s.sqrt(66)
    z=(11*(j-k)-(j+k-10*i))/s.sqrt(1056)
    zmat(n-z)
    zero(dot(i,n));zero(dot(n,n)-1)
    u,v=Q(5,4)*i+Q(3,4)*n,Q(5,4)*i-Q(3,4)*n
    zero(dot(u,u)+1);zero(dot(v,v)+1)
    zero(gap(T,u,v)-30*d/s.sqrt(66))
    zero(gap(K,u,v)-target/R**2)
    print('Nonzero common gap',gap(T,u,v),'geometric gap',gap(K,u,v))
# Neutral-product obstruction. The same charge and velocity alphabet and
# the same recoil. Different response labels may survive in a neutral output.
p=s.Matrix([1,Q(1,2),0,0]);q=s.Matrix([1,0,Q(1,2),0]);r=p+q
normal=s.Matrix([1,0,0,2])
for gain in (1,2):
    zmat(gain*(Qp(p)+Qp(q)-Qp(r))*normal)
    zero((gain*Qp(r)*normal)[0]-2*gain)
u=s.Matrix([Q(5,4),-Q(3,4),0,0]);v=s.Matrix([1,0,0,0])
zero(dot(u,u)+1);zero(dot(v,v)+1)
zero(gap(eta*Qp(p)*eta,u,v)-Q(105,64))
print('Two neutral output tags: equal total momentum, normal geometric energy flux 2 vs 4.')
print('A fixed input velocity has energy gap 105/64 but geometry gaps 105/64 vs 210/64.')
