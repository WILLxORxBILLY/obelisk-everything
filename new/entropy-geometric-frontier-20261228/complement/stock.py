"""Coordinates here are k times the physical coefficients. K acts with constant 1 in this bookkeeping."""
from fractions import Fraction as F
from itertools import product,combinations
from pathlib import Path
import json
assert __debug__
def K(P,Q):
    a,x,z=P;b,y,w=Q
    return z*y-x*w,z*b-a*w,a*y-x*b
def scale(s,P):return tuple(s*x for x in P)
def close(P):
    edges=[(i,j,h) for i,j,h in product(range(len(P)),repeat=3)if K(P[i],P[j])==P[h]]
    alive=set(range(len(P)))
    while 1:
        new={h for i,j,h in edges if {i,j,h}<=alive}
        if new==alive:return edges,sorted(alive)
        alive=new
A=scale(F(1,8),(5,3,4));C=scale(F(1,4),(5,3,-4));D=K(A,C)
assert D==scale(F(1,4),(3,5,0))
P=[A,C,D]
for d,x,z in P:assert 0<d*d<=x*x+z*z<=F(16,3)
E,V=close(P)
assert V==[0,1,2] and E==[(0,1,2),(0,2,0),(2,1,1)]
assert all(not close(pair)[1]for pair in combinations(P,2))
for i in V:
    q=P[:];q[i]=scale(F(1,2),q[i])
    assert close(q)[1]==[]
print('k times the triple',[[str(x)for x in p]for p in P])
print('Generating pairs with result',E,'all deletions and half-scale controls empty')
# Minimum strict stock. Enumerate undirected small graphs and reject short cycles.
def admissible(n,edges):
    adj=[{j for j in range(n)if tuple(sorted((i,j)))in edges}for i in range(n)]
    return min(map(len,adj))>=2 and all(len(a&b)<=1 and (not a&b or i not in b)
      for (i,a),(j,b)in combinations(enumerate(adj),2))
tally=[]
for n in range(1,6):
    L=list(combinations(range(n),2))
    tally.append(sum(admissible(n,{e for j,e in enumerate(L)if m>>j&1}) for m in range(1<<len(L))))
assert tally==[0,0,0,0,12]
print('Labeled possible strict graphs 1..5',tally)
# Dimensionless k-scaled pentagon. Use local ray coordinates for all five
# results. cosθ = c = (-1+√5)/4, r² = 1/(4c(1-c²)), t²=c.
# Compute over Q[c] by c² = (1-2c)/4. The 5th-angle identity closes.
def mul(p,q):
    x,y=p;u,v=q
    return x*u+y*v*F(1,4),x*v+y*u-y*v*F(1,2)
def sub(p,q):return tuple(a-b for a,b in zip(p,q))
c=(0,1);one=(1,0);s2=sub(one,mul(c,c))
L=[one,c]
for _ in range(4):L.append(sub(mul((0,2),L[-1]),L[-2]))
assert L[5]==one and L[4]==c and L[2]==L[3]
assert s2==(F(3,4),F(1,2))
# k² r² in Q[c] verified by multiplication.
d=mul((0,4),s2)
u,v=d;det=u*(u-v/2)-v*v/4
R=((u-v/2)/det,-v/det)
assert mul(R,d)==one
assert mul(R,mul((0,4),s2))==one # squared radial gain
assert mul(mul((0,1),R),d)==c # squared depth
print('Pentagon radius squared × k² as constant plus c multiple',list(map(str,R)))
Path('stock.json').write_text(json.dumps(dict(nodes=[[str(x)for x in p]for p in P],edges=E,strict=tally,coeff=list(map(str,R)),cosines=[[str(x)for x in p]for p in L]),separators=(',',':'))+'\n')
