"""What fixes the joint law of several readings? In each family (families_check.py), with its own uniform weight, take
k = 2 or 3 probes in the family and record the pattern counts of their readings of a uniform member. Claim: the law is
fixed by how the probes compare with each other and whether one is the sum of the others; in the full family the
comparisons do not matter (only the sums), in every other family they do. Exhaustive at rank 4; at rank 6, all
pairs and 6,000 random triples per family (fixed seed). Own code, Python 3."""
import random
from itertools import combinations, permutations
random.seed(1)
src = open(__file__.replace('probe_relations_check.py', 'families_check.py')).read().split('for name, S, B in family_list():')[0]
exec(src)
def canon(s, S, B):
    k = len(s); best = None
    for perm in permutations(range(k)):
        tri = tuple(B(s[perm[i]], s[perm[j]]) for i in range(k) for j in range(i + 1, k))
        cnt = {}
        for w in S:
            pat = tuple(B(s[perm[i]], w) for i in range(k)); cnt[pat] = cnt.get(pat, 0) + 1
        key = (tri, tuple(sorted(cnt.items())))
        if best is None or key < best: best = key
    return best
for name, S, B in family_list():
    d = int(name.split()[1].rstrip(','))
    full = len(S) == 2 ** d - 1
    for k in (2, 3):
        sets = list(combinations(S, k))
        if len(sets) > 6000: sets = random.sample(sets, 6000)
        by_rel = {}; by_dep = {}
        for s in sets:
            tri, law = canon(s, S, B)
            # in the edges-on-an-even-number-of-marks model a set and its complement are one element
            M = max(x.bit_length() for x in S); ALL = (1 << M) - 1
            even_marks = name.startswith('rank') and 'edges' in name and M % 2 == 0
            dep = (k == 3 and ((s[0] ^ s[1]) == s[2] or (even_marks and (s[0] ^ s[1] ^ ALL) == s[2])))
            by_rel.setdefault((tri, dep), set()).add(law)
            by_dep.setdefault(dep, set()).add(law)
        fixed = all(len(v) == 1 for v in by_rel.values())
        if full:
            res = fixed and all(len(v) == 1 for v in by_dep.values())
            check(' %-36s k = %d (%d sets): the law is fixed by the sums alone; the comparisons do not matter' % (name, k, len(sets)), res)
        elif not connected(S, B):
            print('NOTE  %-36s k = %d: not connected (the six-point set), law fixed by comparisons and sums: %s' % (name, k, fixed)); continue
        else:
            differs = len({next(iter(v)) for v in by_rel.values()}) > len(by_dep)
            check(' %-36s k = %d (%d sets): the law is fixed by comparisons and sums, and the comparisons matter' % (name, k, len(sets)), fixed and differs)
print('ALL PASS' if ok else 'SOME FAIL')
