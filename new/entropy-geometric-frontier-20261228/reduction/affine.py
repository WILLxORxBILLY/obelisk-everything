"""Exact six-entry checks of the affine cost and parity-promise classification."""
from itertools import combinations, product
import sys
if not __debug__:
    raise RuntimeError("Enable assertions.")
def dot(x,y):
    return (x&y).bit_count()%2
def pf(t):
    return dot(t>>3,t&7)
def span(B):
    A={0}
    for x in B:
        A|={a^x for a in A}
    return A
V=range(64)
low={a for a in V if a and not pf(a)}
high={a for a in V if pf(a)}
assert len(low)==35 and len(high)==28
planes={frozenset((a,b,a^b)) for a,b in combinations(high,2) if pf(a^b)}
assert len(planes)==56
for a in high:
    shifts={a^b for b in high if pf(a^b)}
    assert len(shifts)==12
    assert sum(a in plane for plane in planes)==6
    for b in shifts:
        assert all(any(not pf(c^d) for d in span([a,b])) for c in V)
print("Python",sys.version.split()[0])
print("Fixed nonzero parities",len(high),"compatible homogeneous planes",len(planes))

# Every deterministic completion in the normal coordinates w = z, x,y uniform.
A=list(product(range(4),repeat=2))
def mask(u,v):
    return sum((dot(u,x)^dot(v,y))<<i for i,(x,y) in enumerate(A))
banned=[mask(u,v) for u,v in A if not dot(u,v)]
good={m for m in range(1<<16) if all((m^b).bit_count()==8 for b in banned)}
assert good=={mask(u,v)^c for u,v in A if dot(u,v) for c in [0,65535]}
for m in good:
    S=set()
    for i,(x,y) in enumerate(A):
        z=(m>>i)&1
        S.add((x|z<<2) | ((y|z<<2)<<3))
    assert len(S)==16
    assert all(sum(dot(s,a) for s in S)==8 for a in low)
    assert len(span([s^min(S) for s in S]))==16
print("All 65536 sign tables checked, minimizing completions",len(good))

# Check all 64 minimum populations for full affine span without assuming
# any shape for T(R) other than the forced uniformity of R.
n=0
for T in product(*[[t for t in range(8) if dot(s,t)] for s in range(1,8)]):
    D=(0,)+T
    if not all(dot(s^r,D[s]^D[r]) for s,r in combinations(range(8),2)):
        continue
    n+=8
    assert len(span([s|(t<<3) for s,t in enumerate(D)]))==64
assert n==64
print("Full affine dimension of three-bit populations, checked",n)

# The shear removing a linear bias sign preserves exactly the test ranks.
for l in range(4):
    for a in V:
        # Frequency on w contributes l to the x coefficients.
        # Frequency v on y contributes v.l to the z coefficient.
        b=a^((a>>5)*l)^(dot(a>>3,l)<<2)
        assert pf(a)==pf(b)
print("All four sign shears preserve the rank classes")
