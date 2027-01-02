"""Fresh exhaustive comparison of invariant and orbit, no census edges imported."""
import sys,gzip,math
from bank import *
from collections import Counter
from itertools import combinations
def gram(n):
    a=[0]*8
    for i in range(8):
        for j in range(i):
            if n>>(i*(i-1)//2+j)&1:a[i]|=1<<j;a[j]|=1<<i
    return a
def size(m):
    v=set(E);w=list(E)
    for x in w:
        for row,k in zip(m,E):
            if (row&x).bit_count()%2 and x^k not in v:
                v.add(x^k);w.append(x^k)
    return len(w)
def weight(m):
    return sum((x.bit_count()+sum((row&x&(k-1)).bit_count()for row,k in zip(m,E)if k&x))%2 for x in V)
def orbit(x,L):
    q=[x];s={x}
    for z in q:
        for a in L:
            w=T(a,z)
            if w not in s:q.append(w);s.add(w)
    return s
def group():
    assert orbit(1,E)==set(R)
    L=[];f=[]
    for x in [2,1,4,8,64,16,128,32]:
        candidates={y for y in R if y not in span(L) and all(B(y,z)==B(x,z)for z in L)}
        assert candidates==orbit(x,[a for a in R if all(not B(a,z) for z in L)])
        L.append(x);f.append(len(candidates))
    assert len(span(L))==256
    print('isometry indices',f,'order',math.prod(f))
    return math.prod(f)
data=[tuple(map(int,l.split()))for l in sys.stdin]
with gzip.open('peer/census.gz','rt')as f:
    assert data==[tuple(map(int,l.split()[1:3])) for l in f if l.startswith('8 ')]
assert len(data)==12346 and sum(x for n,x in data)==2**28
print(len(data),'shape representatives and weights agree with independent peer census')
tot=Counter();ct=Counter()
for n,w in data:
    M0=gram(n)
    if len(span(M0))!=256 or weight(M0)!=120:continue
    k=size(M0)
    tot[k]+=w;ct[k]+=1
print('charged basis closure size, shapes, labelled drawings')
for k in sorted(ct):print(k,ct[k],tot[k])
# Count reached shapes independently with the prior positive-action construction.
sys.path.insert(0,'../reach')
from shapes import V as shapes
assert len(shapes)==ct[120]==1242
assert all(size(m)==120 and weight(m)==120 and len(span(m))==256 for m in shapes)
print('ordered grade rosters with the full 120-element invariant',tot[120]*group())
