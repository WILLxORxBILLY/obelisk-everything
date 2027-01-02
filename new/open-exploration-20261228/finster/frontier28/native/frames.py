"""Independently enumerate all unsigned five-frames and both D lifts globally."""
from itertools import combinations,product
from collections import Counter
from pathlib import Path
from fractions import Fraction as F
import sys
assert __debug__
I=range(6)
pairs=list(combinations(I,2))
four=list(combinations(I,4))
rays=set()
for i in I:
 for k in [1,3,5]:
    for idx in combinations([j for j in I if i!=j],k):
        for val in product([1,-1],repeat=k):
            u=[0]*15
            for j,z in zip(idx,val):
                u[pairs.index(tuple(sorted((i,j))))]=z if i<j else -z
            rays.add(tuple(u))
assert len(rays)==702
A=sorted(u for u in rays if next(x for x in u if x)>0)
R=range(len(A))
norm=[sum(q*q for q in x)for x in A]
def basis(a,b):
 return pairs.index((a,b))
T=[]
for a,b,c,d in four:
 T.append([(basis(a,b),basis(c,d),1),(basis(a,c),basis(b,d),-1),(basis(a,d),basis(b,c),1)])
def meet(x,y):
 return all(sum(s*(x[a]*y[b]+x[b]*y[a]) for a,b,s in l)==0 for l in T)
def dot(i,j):return sum(x*y for x,y in zip(A[i],A[j]))
W={i:set() for i in R}
D={i:set() for i in R}
for i,j in combinations(R,2):
 h=dot(i,j)
 if not meet(A[i],A[j]):continue
 if not h:W[i].add(j)
 if 25*h*h in (norm[i]*norm[j],9*norm[i]*norm[j]):D[i].add(j)
def search(n,M,C):
 if n==0:yield ();return
 for i in sorted(C):
    Z=C&M[i]
    if len(Z)>=n-1:
        for a in search(n-1,M,Z):yield (i,)+a
ws=list(search(5,W,set(R)));ds=list(search(16,D,set(R)))
assert len(ws)==246 and len(ds)==6
assert Counter(tuple(sorted(norm[i]for i in a))for a in ws)=={(1,)*5:6,(1,3,3,3,3):240}
for b in ds:
 assert all(norm[i]==5 for i in b)
 def sign(j):return 1 if dot(b[0],j) in [1,-3,5] else -1
 assert all(sign(i)*sign(j)*dot(i,j) in (1,-3)for i,j in combinations(b,2))
def center(F):
 z=[m for m in I if all(all(not u or m in p for p,u in zip(pairs,A[i])) for i in F)]
 assert len(z)==1
 return z[0]
assert Counter(map(center,ws))=={i:41 for i in I}
assert Counter(map(center,ds))=={i:1 for i in I}
print('Global unsigned lines',len(A),'W frames',len(ws),'signed D',2*len(ds))
# Lower bound for a nonempty failure syndrome using one path or matching.
for edges in [[(0,1),(1,2)],[(0,1),(2,3)]]:
 v=[F(1,4),0,F(1,4),F(1,4),F(1,4)] if edges[1][0]==1 else [F(9,50)]*4+[F(7,25)]
 Q=lambda a,b: (4 if a==b else F(20,9) if tuple(sorted([a,b]))in edges else 0)
 h=[sum(Q(i,j)*v[j] for j in range(5))for i in range(5)]
 assert sum(v)==1 and min(h)>=1 and all(h[i]==min(h)for i in range(5) if v[i])
 assert F(20,9)**2*2<16
 print('Minimum surplus above W for two selected errors',edges,min(h)-F(4,5))
