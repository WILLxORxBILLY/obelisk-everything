"""Exact checks of the delayed Pauli comparison. Run beside ../tower,
or pass the tower directory as an argument. Python standard library.
"""
import json
import sys
from collections import Counter
from itertools import combinations, product
from pathlib import Path

if not __debug__:
    raise RuntimeError("Keep assertions enabled.")
root = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parent.parent / "tower"
rows = json.loads((root / "groups.json").read_text())
assert len(rows) == 17 and all(len(r) == 5 for r in rows)
planes = [frozenset([0]+t) for r in rows for t in r]
assert sorted(x for T in planes for x in T if x) == list(range(1,256))
assert all(len(T)==4 and all(x^y in T for x in T for y in T) for T in planes)
pop = getattr(int, "bit_count", lambda t: bin(t).count("1"))

# P(a) = i^(X_a . Z_a) X^X_a Z^Z_a. The exponent below is modulo 4.
def zx(a,b):
    return pop((a>>1) & b & 85)

def ph(a,b):
    return (zx(a,a) + zx(b,b) + 2*zx(a,b) - zx(a^b,a^b)) % 4

def B(a,b):
    return (zx(a,b)+zx(b,a)) % 2

assert all((ph(a,b) - ph(b,a))%4 == 2*B(a,b) for a in range(256) for b in range(256))
def add(U,V):
    return frozenset(x^y for x in U for y in V)

def rz(U):
    center = [x for x in U if all(not B(x,y) for y in U)]
    z = len(center).bit_length()-1
    r = (len(U).bit_length()-1-z)//2
    assert len(center) == 2**z and len(U)==2**(2*r+z)
    return r,z

pairs = Counter()
classes = set()
for (i,U),(j,V) in combinations(enumerate(planes),2):
    W = add(U,V)
    r,z = rz(W)
    pairs[r,z] += 1
    if not r:
        classes.add(W)
    if i//5 == j//5:
        assert not r
assert pairs == {(0,4):850,(2,0):2720}
assert len(classes)==85
first = [frozenset([0]+sum(row,[])) for row in rows]
assert len(set(first))==17 and set(first)<=classes
for i,L in enumerate(first):
    for j,U in enumerate(planes):
        if i == j//5:
            assert U <= L
        else:
            assert rz(add(U,L)) == (2,2)
            assert sum(rz(add(U,V))==(0,4) for V in planes[5*i:5*i+5])==1

# Signed Pauli expansions of the 16 rank-one joint projectors on each L.
# Coefficients have common denominator 16. Trace(P(a)P(b)) = 16 [a=b].
def signs(L):
    generated = {0:(1,0)}
    for v in sorted(L):
        if v in generated:
            continue
        b = len(generated)
        ext = {}
        for w,(s,idx) in generated.items():
            assert ph(w,v) in (0,2)
            ext[w^v]=(s*(-1)**(ph(w,v)//2),idx+b)
        generated.update(ext)
    assert set(generated)==L and len(L)==16
    return [{w:s*(-1)**pop(idx&t) for w,(s,idx) in generated.items()} for t in range(16)]

projectors = {L:signs(L) for L in classes}
for L in classes:
    u = projectors[L][0]
    assert all(u[x]*u[y]*(-1)**(ph(x,y)//2)==u[x^y] for x in L for y in L)
    assert all(sum(s[x]*t[x] for x in L)==16*(s==t)
               for s,t in product(projectors[L],repeat=2))
overlaps = Counter()
for L,M in combinations(classes,2):
    C = L & M
    assert len(C) in (1,4)
    r,z = rz(add(L,M))
    assert z == len(C).bit_length()-1 and r == 4-z
    values = Counter(sum(s[x]*t[x] for x in C)
                     for s,t in product(projectors[L],projectors[M]))
    assert values[len(C)] == 256//len(C) and set(values)<={0,len(C)}
    overlaps[(r,z)] += 1
assert overlaps == {(4,0):2720,(2,2):850}

# Class chosen uniformly at writing. P(v) expectation after the input
# displacement is chi_v(x)*s_L(v). Check all coefficients in the joint
# character table exactly. 0 iff the mask lies outside the selected L.
for v in range(1,256):
    at_zero = [projectors[L][0].get(v,0) for L in first]
    assert sum(s*s for s in at_zero)==1
    dual = ((v&85)<<1) | ((v>>1)&85)
    assert all(B(x,dual)==pop(x&v)%2 for x in range(256))
print("255 mask coefficients all 1/17. All 65280 single-input character tests passed.")
print("85 planes, 85 eligible classes, 17 in the chosen partition.")
print("Triple pairs by (r,z):",dict(sorted(pairs.items())))
print("Class pairs by (r,z):",dict(sorted(overlaps.items())))
print("All 913920 pairs of eigenprojectors across distinct eligible classes passed.")
