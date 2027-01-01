"""Integer audit of the modulation obstruction. Only the Python standard library."""
from itertools import combinations, product
from pathlib import Path
import json

assert __debug__
old = json.loads((Path(__file__).resolve().parents[2] / 'bank24/defect.json').read_text())
cells = [0, 0, 0, 5, 13, 12, 14, 10]
assert old['cells'] == cells
even = {x for x in range(32) if x.bit_count() % 2 == 0}
def proj(x):
    assert x % 2 == 0
    return sum(((x >> p) & 1) << j for j, p in enumerate(cells[3:]))
V = {0}
for x in old['basis']:
    V |= {v ^ proj(x) for v in V}
q = proj(old['q'])
assert V == even and q not in V
def lam(x):
    return ((8 - 2*x.bit_count()) // 4) % 2
assert all(((8 - 2*(v ^ q).bit_count()) % 4) == 2 for v in V)
assert all(lam(v ^ w) ^ lam(v) ^ lam(w) == (v & w).bit_count() % 2
           for v in V for w in V)
assert all(any((v & w).bit_count() % 2 for w in V) for v in V if v)
print('PASS six-cell restriction, all 16 even masks, nonsingular signed polar')

def forms(d):
    """One quadratic representative per nonzero alternating matrix."""
    X = range(1 << d)
    pairs = list(combinations(range(d), 2))
    L = [sum(((a & x).bit_count() % 2) << x for x in X) for a in X]
    for mask in range(1, 1 << len(pairs)):
        rows = [0]*d
        for k, (i, j) in enumerate(pairs):
            if mask >> k & 1:
                rows[i] |= 1 << j
                rows[j] |= 1 << i
        R = rows.copy()
        Q = r = 0
        while any(R):
            i = next(i for i, t in enumerate(R) if t)
            j = (R[i] & -R[i]).bit_length() - 1
            u, v = R[i], R[j]
            Q ^= L[u] & L[v]
            r += 2
            R = [t ^ (v if u>>b & 1 else 0) ^ (u if v>>b & 1 else 0)
                 for b, t in enumerate(R)]
        for k, (i, j) in enumerate(pairs):
            assert ((Q >> ((1<<i) | (1<<j))) ^ (Q >> (1<<i)) ^
                    (Q >> (1<<j)) ^ (mask >> k)) & 1 == 0
        assert all(((Q >> x) & 1) == 0 for x in X
                   if not any((v & x).bit_count() % 2 for v in rows))
        yield mask, r, Q, [L[v] for v in rows] + [(1 << (1 << d))-1]

def audit(d, rank):
    F = list(forms(d))
    pairs = list(combinations(range(d), 2))
    tag = 1 if rank == 2 else 1 | (1 << pairs.index((2, 3)))
    _, _, A, P = F[tag-1]
    total = odd = passed = 0
    for i, (_, r, B, R) in enumerate(F):
        AB = A & B
        for _, s, C, S in F[i:]:
            total += 1
            if (AB & C).bit_count() % 2 == 0:
                continue
            odd += 1
            if any((AB & t).bit_count() % 2 for t in S): continue
            if any((A & t & C).bit_count() % 2 for t in R): continue
            if any((t & B & C).bit_count() % 2 for t in P): continue
            if d == 4:
                if any((A & t & u).bit_count() % 2 for t, u in product(R, S)): continue
                if any((t & B & u).bit_count() % 2 for t, u in product(P, S)): continue
                if any((t & u & C).bit_count() % 2 for t, u in product(P, R)): continue
            # Other substitutions have total degree below d.
            assert (d,rank,r,s) == (5,4,4,4)
            passed += 1
    print('dimension', d, 'first rank', rank, 'ordered B <= C', total,
          'odd products', odd, 'pass all polar-row tests', passed)
    assert total == len(F)*(len(F)+1)//2
    return passed

assert [audit(d, r) for d in (4, 5) for r in (2, 4)] == [0, 0, 0, 240]

# A genuine d = 5 modulation witness. This is not a witness to a circuit.
def pi(x,y,z,w):
    return (3*x) ^ (6*y) ^ (24*z) ^ (15*w)
U = [(pi(a,b,c,d), pi(a,e,c,d), pi(a,b^e,c,d))
     for a,b,c,d,e in product(range(2),repeat=5)]
assert len(set(U)) == 32 and all(set(v) == even for v in zip(*U))
for t in product(even, repeat=3):
    assert sum(lam(x ^ t[0])*lam(y ^ t[1])*lam(z ^ t[2]) for x,y,z in U) % 2
print('PASS five-dimensional counterexample, 4096 translations')
