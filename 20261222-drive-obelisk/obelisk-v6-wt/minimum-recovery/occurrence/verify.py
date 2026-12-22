"""Rebuild the repository witness and enumerate all shortest XOR recipes."""
from itertools import combinations, product
from pathlib import Path
import sys
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "balance"))
from audit import twisted, hit

if not __debug__:
    raise RuntimeError("Assertions required")
I = range(64)
R = [sum(twisted(divmod(a,8),divmod(t,8)) << t for t in I) for a in I]
F = R[4] ^ R[39]
assert len(set(R)) == 64
assert 0 < F < 2**64-1 and F not in R and ((2**64-1) ^ F) not in R
pairs = [(a,b) for a,b in combinations(I,2) if R[a]^R[b] == F]
assert len(pairs) == 16 and len(set(sum(pairs,()))) == 32
print(f"2016 pairs checked, F = {F:016x}, {len(pairs)} disjoint shortest XOR recipes")
q = (1,2,12,24)
assert all((F >> t) & 1 == 0 for t in q)
codes = {}
for a,b in pairs:
    code = tuple(hit(R,a,t) for t in q)
    assert code == tuple(hit(R,b,t) for t in q)
    assert hit(R,a,b) == 1-code[0]
    assert code not in codes
    codes[code] = (a,b)
assert set(codes) == set(product(range(2), repeat=4))
for c,(a,b) in sorted(codes.items()):
    print(''.join(map(str,c)), f"{a:2d} {b:2d}  D(a,b) = {hit(R,a,b)}")
print("All 16 codes, 8 positive pairs. First bit is the complement of the mutual reading.")
# Independent fixed-size check of the derivative across all four-name tables.
edges = list(combinations(range(4),2))
n = 0
for colors in product(range(4), repeat=4):
    def value(d):
        return sum(((d >> k) & 1) * (((colors[a]>>1)*(colors[b]&1)) +
                  ((colors[b]>>1)*(colors[a]&1))) for k,(a,b) in enumerate(edges)) % 2
    outputs = list(map(value,range(64)))
    for k,(a,b) in enumerate(edges):
        link = 0 != colors[a] != colors[b] != 0
        for d in range(64):
            assert (outputs[d] != outputs[d ^ (1 << k)]) == link
            n += 1
print(n, "edge flips verified across all four-name tables and parity assignments")
