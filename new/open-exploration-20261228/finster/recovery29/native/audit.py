"""Read the ledger directly and test all three Jacobians. Global split countercontrol."""
import numpy as np
from pathlib import Path
from itertools import combinations
import sympy as s
assert __debug__
p=41
j=9
r=17
assert all(p%k for k in range(2,7)) and (j*j+1)%p==(r*r-2)%p==0
I=np.eye(4,dtype=np.int64)
E=I[:2,:2]
a=np.array([[1,0],[0,-1]])
b=np.array([[0,1],[1,0]])
c=np.array([[0,-j],[j,0]])
G=np.array([np.kron(E,a),np.kron(E,b),np.kron(a,c),np.kron(b,c),np.kron(c,c)])%p
H=[np.diag(I[k]-I[3]) for k in range(3)]
for k,h in combinations(range(4),2):
 e=np.outer(I[k],I[h])
 H.extend([e+e.T,j*(e-e.T)])
H=np.array(H)%p
def rank(M):
 A=M.copy()%p
 t=0
 for k in range(A.shape[1]):
    z=np.flatnonzero(A[t:,k])
    if not z.size:continue
    i=t+z[0]
    A[[t,i]]=A[[i,t]]
    rows=np.flatnonzero(A[t+1:,k])+t+1
    A[rows,k:]=(A[t,k]*A[rows,k:]-A[rows,k,None]*A[t,k:])%p
    t+=1
 return t
def run(n,rows):
 V=[np.eye(5,dtype=int)[k%5]*(2 if k<5 else -2) for k in range(n)]if n==10 else [np.array([(-1)**((k>>h)&1)for h in range(4)]+[(-1)**k.bit_count()])for k in range(n)]
 q=1 if n==10 else 22
 X=[(I+sum(z*g for z,g in zip(v,G))*pow(r,-1,p))%p for v in V]
 Y=[((x-2*I)*pow(q,-1,p))%p for x in X]
 mats=[]
 for i,k in rows:
    N=(X[i]@X[k]-q*I)%p
    assert not (N@N%p).any()
    M=np.zeros((16,15*n),dtype=np.int64)
    for h in [i,k]:
        L=H@X[k] if h==i else X[i]@H
        dl=np.trace(H@Y[h],axis1=1,axis2=2)*q*pow(4,-1,p)%p
        P=(L-dl[:,None,None]*I)%p
        M[:,15*h:15*h+15]=((N@P+P@N)%p).reshape(15,16).T
    mats.append(M)
 ranks=[]
 for m in (3*n-5,30 if n==10 else 52,5*n-15):
    t=rank(np.vstack(mats[:m]))
    assert t==10*n-5+m
    ranks.append(t)
 print(n,'sites, Jordan ranks mod 41',ranks)
f=iter(Path('ledger.txt').read_text().splitlines())
for n in (10,16):
 assert next(f)==f'{n} sites'
 edges=list(combinations(map(int,next(f).split()[1:]),2))
 for _ in range(n-5):
    w=next(f).split()
    edges.extend((int(k),int(w[1]))for k in w[3:])
 for _ in range(2):
    edges.extend(tuple(map(int,z.split(',')))for z in next(f).split()[2:])
 run(n,edges)
# Orthogonalize D triangle time, then realize both irreducible Cl3 blocks.
t=s.sqrt(6)/2
u=s.sqrt(42)/6
h=3*(u-t*s.sqrt(6)/3)
g=3*(t-u*s.sqrt(6)/3)
assert s.simplify(g*g-h*h)==1 and s.simplify(g*t-h*u)==1
assert 0<h<s.Rational(1,4) and g>1
x=s.Matrix([[0,1],[1,0]])
z=s.diag(1,-1)
y=s.Matrix([[0,-s.I],[s.I,0]])
C=[s.sqrt(2)*s.diag(x,x),s.sqrt(2)*s.diag(y,y),s.sqrt(2)*s.diag(z,-z)]
assert all((sum((C[i]*C[k],C[k]*C[i]),s.zeros(4))==4*int(i==k)*s.eye(4))for i in range(3)for k in range(3))
Q=s.diag(*([3+2*s.sqrt(2)]*2+[3-2*s.sqrt(2)]*2))
X=Q+(s.eye(4)-Q)*sum(C,s.zeros(4))/2
assert X.trace()==12 and s.simplify(X.det())==1
R=X.inv()
assert (X-R-2*Q).applyfunc(s.simplify)==s.zeros(4)
for c in C:assert ((X*(s.eye(4)+c)-s.eye(4))**2).applyfunc(s.expand)==s.zeros(4)
print('Boost, exact three-contact split product, nonscalar Q verified')
