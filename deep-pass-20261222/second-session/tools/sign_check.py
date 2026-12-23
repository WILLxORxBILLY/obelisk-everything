"""This session's own check (not code from the collection).
Core's README gives the product of two signed words:  (x,z,p)(a,b,q) = (x XOR a, z XOR b, (p+q+2*parity(z AND a)) mod 4).
The register's item F8 gives the comparison on the charge plane:  B(u,v) = u1*v2 XOR u2*v1, extended bit by bit.
Claim checked here, for every pair of words on 1, 2 and 3 cells:
  (1) the mask part of the product is XOR (the register's `other`);
  (2) two words that change places differ by a sign, and that sign is -1 exactly when B = 1;
  (3) on one cell, the phase bit that a product picks up is z AND a (the crossing; the register's `change`)."""
from itertools import product
def par(m): return bin(m).count('1') & 1
def mul(u, v):
    (x, z, p), (a, b, q) = u, v
    return (x ^ a, z ^ b, (p + q + 2 * par(z & a)) % 4)
def B(u, v):
    (x, z, _), (a, b, _) = u, v
    return par(x & b) ^ par(z & a)
for n in (1, 2, 3):
    M = range(1 << n); pairs = 0
    for x, z, a, b in product(M, M, M, M):
        u, v = (x, z, 0), (a, b, 0)
        uv, vu = mul(u, v), mul(v, u)
        assert uv[0] == x ^ a and uv[1] == z ^ b and uv[:2] == vu[:2]          # (1)
        sign = (uv[2] - vu[2]) % 4                                               # 0 = same, 2 = opposite sign
        assert sign in (0, 2) and (sign == 2) == (B(u, v) == 1)                  # (2)
        if n == 1: assert uv[2] == 2 * (z & a)                                   # (3)
        pairs += 1
    print(f'cells {n}: {pairs} pairs of words checked; all three statements hold')
# the F8 table, with is = (1,0), isn't = (0,1), both = (1,1), neither = (0,0)
names = {'is': (1, 0, 0), "isn't": (0, 1, 0), 'both': (1, 1, 0), 'neither': (0, 0, 0)}
print('F8 table from the sign rule:', {a + '/' + b: B(names[a], names[b]) for a in names for b in names})
