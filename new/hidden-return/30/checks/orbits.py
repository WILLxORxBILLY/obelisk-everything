"""Independent check of 30.35 on raw comparison rows. Run from the 30 directory."""
import numpy as np,json
from fractions import Fraction
inp=json.load(open('data/carrier.json'))
E,O=inp['even'],inp['odd']
n=len(E)
def B(x,y):return sum(inp['comparison'][i][y]for i in range(8)if x>>i&1)%2
def p(a):return np.array([E.index(x^(a if B(a,x) else 0))for x in E])
K=np.stack([p(a)for a in O if not B(6,a)])
assert K.shape==(56,n)
C=np.array([[B(x,y)for y in E]for x in E])
R=36*np.eye(n,dtype=int)-9*C+4
L=np.zeros((n,n),int)
orbits=[]
for i,j in np.ndindex(L.shape):
    if L[i,j]:continue
    s=[(i,j)]
    m=np.zeros((n,n),int);m[i,j]=1
    for a,b in s:
        for u,v in zip(K[:,a],K[:,b]):
            if m[u,v]:continue
            m[u,v]=1;s.append((u,v))
    L+=m
    orbits.append(m)
print('stabilizer',len(orbits),'ordered-pair orbits')
vals=[]
for m in orbits:
    vals.append(Fraction(int(((R@m@R)*m).sum()),int(m.sum())*108**2))
assert L.min()==L.max()==1 and sum(vals)==3
print('commutant trace by orbital sandwich',sum(vals))
U=np.eye(n,dtype=int)[K].sum(axis=0)
# Trace of the spectral projector on each of the three silent sum eigenvalues.
I=np.eye(n,dtype=int)
assert (R@U==U@R).all() and not ((U-16*I)@(U-24*I)@(U-56*I)@R).any()
for a,b,c,d in [(56,16,24,1),(16,24,56,14),(24,56,16,35)]:
    rank=Fraction(int(np.trace((U-b*I)@(U-c*I)@R)),108*(a-b)*(a-c))
    assert rank==d
    print('silent sum eigenvalue',a,'multiplicity on 50',rank)
assert ((R**2)@(516*I-1-3*C)==4320*189*I).all()
print('span of projected lines 135 by explicit inverse')
