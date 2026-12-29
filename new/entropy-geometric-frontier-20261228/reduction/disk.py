"""All equality supports on the six-position star and the two-point obstruction."""
from itertools import product
import sys
if not __debug__:
    raise RuntimeError("Enable assertions.")
def dot(x,y):
    return (x&y).bit_count()%2
def low(a,b):
    return dot(a,b)==0 and (a or b)
V=range(8)
pairs=[(i,j) for i in V for j in range(i)]
print('Python',sys.version.split()[0])

# Normalize T(0)=0. A deterministic law with uniform R is locally maximal
# iff q.T(s+q)+q.T(s)=1 for every q != 0. Test the Fourier version too.
def supports():
    options=[[x for x in V if dot(s,x)] for s in range(1,8)]
    for choices in product(*options):
        T=(0,)+choices
        if all(dot(i^j,T[i]^T[j]) for i,j in pairs):yield T
masks=set()
count=0
for T in supports():
    count+=1
    for a,b in product(V,repeat=2):
        if low(a,b):assert sum(dot(a,s)^dot(b,T[s]) for s in V)==4
    for z in V:
        masks.add(tuple(((T[s]^z)>>2) for s in range(4)))
assert masks=={v for v in product([0,1],repeat=4) if sum(v)%2}
print('Equally weighted optimal supports',count*8,'bias sign patterns',len(masks))

# For two-point conditional equality the vanishing-or-unit pattern
# has form w(s) = c + A s with A alternating. Test all such assignments.
from collections import Counter
result=Counter()
for a,b,c in product([0,1],repeat=3):
    A=[2*a+4*b,a+4*c,b+2*c]
    for z in V:
        W=[z^sum(dot(row,s)<<i for i,row in enumerate(A)) for s in V]
        assert all(not dot(i^j,W[i]^W[j]) for i,j in pairs)
        if all(not w or w&4 for w in W):
            result[sum(bool(w) for w in W)]+=1
assert set(result)=={0,8}
print('Allowed difference assignments by nontrivial vertex count',dict(result))
