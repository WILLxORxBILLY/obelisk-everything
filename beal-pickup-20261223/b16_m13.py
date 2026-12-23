"""p = 5 against m = 13: what the prime 13 forces (exact, mod 13).

b has prime length q = 13.  With b = x_1 + 13^k w in lowest form and s = sum w:
 type 1 (13 does not divide s): the list a (5 entries) would need residues z mod 13 with
        power sums p_1 = 0, p_2 = -5 sigma^2, p_3 = -10 sigma^3, p_4 = -15 sigma^4.
 type 2 (13 divides s): the centred residues of b need p_1 = p_2 = p_3 = p_4 = 0 mod 13.
"""
from itertools import combinations_with_replacement as cwr
q = 13
ps = lambda z, j: sum(pow(x, j, q) for x in z) % q
t1 = [z for z in cwr(range(q), 5) if (ps(z, 1), ps(z, 2), ps(z, 3), ps(z, 4)) == (0, (-5) % q, (-10) % q, (-15) % q)]
print("type 1: multisets of 5 residues mod 13 with the needed power sums (sigma = 1):", len(t1), t1[:5])
# type 2: count vectors n_r, sum 13, p_1..p_4 = 0, not all in one class.  DP over residues.
from functools import lru_cache
pats = []
def rec(r, left, acc, cur):
    if r == q:
        if left == 0 and acc == (0, 0, 0, 0) and max(cur) < q: pats.append(tuple(cur))
        return
    for c in range(left + 1):
        rec(r + 1, left - c, tuple((acc[j] + c * pow(r, j + 1, q)) % q for j in range(4)), cur + [c])
rec(0, q, (0, 0, 0, 0), [])
print("type 2: residue-count patterns for b mod 13:", len(pats))
from collections import Counter
print("  by number of distinct residues used:", dict(sorted(Counter(sum(1 for c in p if c) for p in pats).items())))
print("  the pattern 'every residue once' is one of them:", (1,) * q in pats)
import pickle; pickle.dump(pats, open('/tmp/claude-0/s/538813324337/scratchpad/m13_patterns.pkl', 'wb'))
