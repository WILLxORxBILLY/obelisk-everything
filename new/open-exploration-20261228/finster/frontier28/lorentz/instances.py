"""Verify every product type on the complex Clifford lift with exact radicals."""
import sympy as s
import itertools as it
import csv,sys
from io import StringIO
from pathlib import Path
assert __debug__
I=s.eye(2); X=s.Matrix([[0,1],[1,0]]);Y=s.Matrix([[0,-s.I],[s.I,0]]); Z=s.diag(1,-1)
k=s.kronecker_product
G=[k(X,I),k(Y,I),k(Z,X),k(Z,Y),k(Z,Z)]
E=s.eye(4)
words=[v for v in it.product([1,-1],repeat=5)if s.prod(v)==1]
dist=lambda a,b:sum(x!=y for x,y in zip(a,b))
R=s.Rational
pairs={}
# Cayley-Hamilton in Clifford star by exact matrix products.
def matrix(v):
    return E+sum((a*b for a,b in zip(v,G)),s.zeros(4))
for i in range(5):
 for j in range(5):
    assert G[i]*G[j]+G[j]*G[i]==2*(i==j)*E
for r in [0,1,2]:
 for d in [0,2,4]:
    if (d==0 and r==1) or (d==2 and r==2):continue
    def site(j,b):
        return s.Matrix(words[j])*(R(-5,7) if b else 1)/s.sqrt(2),s.sqrt(6)/2*(R(3,7) if b else 1)
    u,g=site(0,r>=1)
    v,h=site(next(j for j in range(16)if dist(words[j],words[0])==d),r==2)
    A,B=matrix(u),matrix(v)
    assert s.simplify(A.det()-g**4)==0 and s.simplify(B.det()-h**4)==0
    assert (s.simplify((A*B-g*h*E)**2)==s.zeros(4))==(d==2)
    H=1+u.dot(v)
    P=s.expand(H**2-(g*h)**2)
    assert s.simplify((A*B)**2-2*H*A*B+(g*h)**2*E)==s.zeros(4)
    pairs[d,r]=R(7,50)*(g*h)**2+max(0,P)
buf=StringIO()
table=csv.writer(buf,lineterminator='\n')
table.writerow(['first','second','changed','price'])
counts={}
for r in [0,1,2]:
 for idx in it.combinations(range(16),r):
    if r==2 and dist(*(words[j] for j in idx))!=4:continue
    cost=sum(pairs[dist(a,b),int(i in idx)+int(j in idx)] for i,a in enumerate(words)for j,b in enumerate(words))/256
    assert (cost==R(47,50))==(r==0)
    table.writerow([*(list(idx)+[-1]*(2-r)),(0,5,9)[r],cost])
    counts[r,cost]=counts.get((r,cost),0)+1
assert sorted(counts.values())==[1,16,40]
if sys.argv[1:]==['--write']:Path('patterns.csv').write_text(buf.getvalue())
assert Path('patterns.csv').read_text()==buf.getvalue()
print("57 tuples checked; (number reflected, normalized uniform price): multiplicity",counts)
