"""Two independent exterior power checks; enumerate every subspace in a minus six-space."""
from bridge import write
from math import comb
from itertools import combinations
from collections import Counter
def test(t,Q):
    r=(16**t+Q-1)//Q
    if r>Q:return False
    i=Q-r+1
    num=sum(comb(Q,j)*comb(r+i-j-1,i-j)for j in range(i+1))
    # Ordered convolution and polynomial division by (1-z)^r in Z/256.
    p=[1]
    for _ in range(Q):p=[a+b for a,b in zip([0]+p,p+[0])]
    h=p[:]
    for _ in range(r):
        for j in range(1,len(h)):h[j]+=h[j-1]
    assert h[i]==num
    # Division modulo 256, using z=1-w. Remainder coefficients for w^k with k<r.
    ok=all(comb(Q,j)*(1<<(Q-j))%256==0 for j in range(r))
    assert ok==all(x%256==0 for x in h[i:])
    return [r,i,num,num%256,ok]
out={}
for t,L in [(2,24),(3,69)]:
    out[t]={i:test(t,i)for i in range(4**t,L+1)}
    print(t,[(i,f[3],f[4])for i,f in out[t].items()])
assert [min(i for i,f in row.items() if f[-1])for row in out.values()]==[19,66]
# q minus in six variables = two hyperbolic planes + anisotropic plane.
def q(x):
    return int((x&3)==3)^int((x&12)==12)^int(bool(x&48))
def B(x,y):return q(x)^q(y)^q(x^y)
s=[i for i in range(1,64)if not q(i)]
assert len(s)==27
lines=sorted({tuple(sorted([a,b,a^b]))for a,b in combinations(s,2)if not B(a,b)})
assert len(lines)==45
def planes(u):
    v=[min(i^u,i)for i in s if i!=u and not B(i,u) and i<(i^u)]
    assert len(v)==5 and all(B(i,j) for i,j in combinations(v,2))
    assert v[0]^v[1]^v[2]^v[3]^v[4] in (0,u)
    return v
pencils={u:planes(u)for u in s}
# Actual rank and attainable numbers of failures of the full linear pairing system.
def mask(u,v):
    return sum(( ((u>>a&1)*(v>>b&1)) ^ ((v>>a&1)*(u>>b&1)) )<<i for i,(a,b)in enumerate(combinations(range(6),2)))
masks=[mask(u,v)for u,v,w in lines]
dist=Counter(sum((m&z).bit_count()%2==0 for m in masks)for z in range(32768))
print('45 singular lines. Failures among all 32768 pairings:',sorted(dist.items()))
# Native tower dimensions vs unconstrained lower and previous tape upper.
rates=[]
for T in range(1,33):
    rates.append(dict(T=T,low={1:8,2:19,3:66}.get(T,4**T),upper={1:8,2:64}.get(T,2*4**T),
                      old=min(8**T,128*16**((T-1)//2))))
write('bounds',dict(exterior=out,lines=lines,masks=masks,pencils=pencils,failures=dist,rates=rates))
