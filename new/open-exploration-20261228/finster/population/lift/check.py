"""Exact dimension and finite controls. Ordinary rank witnesses modulo 1009."""
from itertools import combinations, product
from fractions import Fraction as F
import random,csv,numpy as np,sympy as S
if not __debug__:raise RuntimeError
p=1009
assert S.isprime(p)
i=next(n for n in range(p) if n*n%p==p-1)
rng=random.Random(691536)
def herm():
    x=np.zeros((4,4),dtype=np.int64)
    for j in range(4):
        x[j,j]=[64,64,-32,-32][j]+rng.randint(-4,4)
    q=list(x.diagonal())
    for a,b in combinations(range(4),2):
        u,v=rng.randint(-4,4),rng.randint(-4,4)
        q.extend([u,v]);x[a,b]=u+i*v;x[b,a]=u-i*v
    return q,(x*4*pow(int(np.trace(x)),-1,p))%p
def det(r,c,X):
    if len(r)==1:return X[r[0],c[0]]
    return sum((-1)**j*X[r[0],b]*det(r[1:],c[:j]+c[j+1:],X)for j,b in enumerate(c))%p
def compound(X,d):
    R=list(combinations(range(4),d))
    return np.array([det(r,c,X)for r in R for c in R],dtype=np.int64)
def data(X):
    v=X.ravel();b=np.outer(v,v)[np.triu_indices(16)]
    return [np.r_[b,np.kron(v,compound(X,k))]%p for k in [3,2]]
def rank(A):
    r=0
    for j in range(A.shape[1]):
        h=np.flatnonzero(A[r:,j])
        if not len(h):continue
        d=h[0]+r
        A[[d,r]]=A[[r,d]]
        t=A[r,j:]*pow(int(A[r,j]),-1,p)%p
        A[r+1:,j:]=(A[r+1:,j:]-np.outer(A[r+1:,j],t))%p
        r+=1
    return r
with open('basis.csv','w')as f:
 w=csv.writer(f,lineterminator='\n');w.writerow(['i']+['v'+str(j)for j in range(16)])
 source,Xs=zip(*(herm()for _ in range(540)))
 for j,x in enumerate(source):w.writerow([j,*x])
rows=list(zip(*map(data,Xs)))
for r,d in zip(rows,[362,516]):
 k=rank(np.stack(r));assert k==d;print('Span dimension at least',k)
x=S.symbols('x',real=True)
b=(1+S.I)/S.sqrt(2);v=S.Matrix([x+b,b+1,x-b,b-1])
def reduce(t):
    return S.rem(S.expand(t),x**4-4*x**2-1,x).expand().simplify()
base=v.dot(v.conjugate())
for j,k in product(range(4),repeat=2):
    z=sum(v[t].conjugate()*S.I**(k*t)*v[(t+j)%4] for t in range(4))
    assert reduce((1 if j==k==0 else 5)*z*S.conjugate(z)-base**2)==0
print('16 complex lines, all off-diagonal overlaps squared 1/5')
with open('phantom.csv','w')as f:
 w=csv.writer(f,lineterminator='\n');w.writerow(['size','centered_min','price','excess_eigen','feasible'])
 for n in range(1,18):
    w.writerow([n,F(6-n,5),F(14,100)+F(8,n),8-F(4*n,5),int(n<=6)])
assert F(14,100)+F(8,11)==F(477,550)
print('First negative price matrix excess at 11. Last realizable list at 6.')
