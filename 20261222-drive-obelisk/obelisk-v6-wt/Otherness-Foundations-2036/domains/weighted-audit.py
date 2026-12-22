"""Independent finite subchecks of the support lower bound. Python 3.9+."""
from itertools import combinations
from collections import Counter
from pathlib import Path
import sys, json

if not __debug__:
    raise RuntimeError("Assertions required")
pop = getattr(int, "bit_count", lambda t: bin(t).count("1"))

# The q=3 rank bound is four. Test every possible set of four basis
# rows up to relabeling one of them. The other three basis lines can
# be chosen by arbitrary shared point positions. No point coordinates.
triples=[sum(1<<i for i in t) for t in combinations(range(9),3)]
choices=[e for e in triples if pop(e & 7)<=1]
count=0
maximum=0
for x,y,z in combinations(choices,3):
    if 7|x|y|z != 511:
        continue
    if max(pop(x&y),pop(y&z),pop(x&z))>1:
        continue
    sub={0}
    for row in (7,x,y,z):
        sub |= {r^row for r in sub}
    if len(sub)!=16:
        continue
    count+=1
    maximum=max(maximum,sum(pop(w)==3 for w in sub))
assert maximum==5
print("q=3 basis placements with fixed first line",count,"largest weight-three count",maximum)

# The connected q=4 case has twelve points of a binary four-space.
# Enumerate every restricted alternating form, including singular ones.
V=set(range(1,16))
planes={frozenset((x,y,x^y)) for x,y in combinations(V,2)}
assert len(planes)==35
coords=list(combinations(range(4),2))
def feature(x,y):
    return sum((((x>>i & y>>j)^(x>>j & y>>i))&1)<<k for k,(i,j) in enumerate(coords))
mask={L:feature(*sorted(L)[:2]) for L in planes}
counts=Counter()
for k in range(64):
    active=[L for L in planes if pop(mask[L]&k)%2]
    for L in active:
        X=V-set(L)
        available=[M for M in active if M.isdisjoint(L)]
        if set().union(*available)!=X:
            counts["uncovered"]+=1
            continue
        W={x for x in X if all(pop(feature(x,y)&k)%2==0 for y in L)}
        assert len(W)==3
        max_hits=max(len(M-W) for M in available)
        assert max_hits*8<2*len(X-W)
        counts["insufficient"]+=1
assert sum(counts.values())==35*32
print("q=4 connected, all form/active missing-line pairs",dict(counts))

# A disconnected cubic graph must give two K4 components. A binary
# quadratic on a three-space has six possible coefficients after Q(0)=0.
for k in range(64):
    f=lambda x:pop(k & (x | ((x&1 and x&2>0)<<3) |
                      ((x&1 and x&4>0)<<4) | ((x&2 and x&4>0)<<5)))%2
    for r in range(1,8):
        S=set(range(1,8))-{r}
        t=0
        for x in S:t ^= x
        assert t==r and sum(f(x) for x in S)%2==f(r)
print("q=4 disconnected, 448 three-space missing-point identities")

if len(sys.argv)>1:
    data=json.loads(Path(sys.argv[1]).read_text())
    freq=Counter()
    for x,y,z,w in data:
        assert x^y==z and 0<x<y<z<256
        assert sum(((x>>i)&1)*((y>>(i^1))&1) for i in range(8))%2==1
        for a in [x,y,z]:freq[a]+=w
    assert len({tuple(r[:3]) for r in data})==90
    assert Counter(r[-1] for r in data)=={1:10,2:80}
    assert len(freq)==255 and set(freq.values())=={2}
    print("90 distinct lines, 10 half, 80 unit, equal coverage of 255 points")
