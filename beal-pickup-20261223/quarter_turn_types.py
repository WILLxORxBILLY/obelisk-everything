"""Words of at most three F18 turns, in every dimension (checked in GF(2)^6, which is enough:
a k-turn word moves only inside the span of its actors, so 2k dimensions realize every
reading).  Up to the symplectic group (Witt), a word is fixed by the comparison values and
the linear relations of its actors; one representative per type is tested.
Reading = comparison with a fixed profile l; persistence = every run of the periodic
reading has length >= 2."""
from collections import defaultdict
from itertools import product
m, N = 3, 64
def Bf(x, y):
    s = 0
    for i in range(m): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
    return s
T = lambda a, x: x ^ (a if Bf(a, x) else 0)
def patterns(word):
    def g(x):
        for a in reversed(word): x = T(a, x)
        return x
    out = set()
    for x in range(1, N):
        orb = [x]; y = g(x)
        while y != x: orb.append(y); y = g(y)
        for l in range(1, N):
            seq = [Bf(l, z) for z in orb]; P = len(seq)
            per = next(p for p in range(1, P + 1) if P % p == 0 and seq[p:] + seq[:p] == seq); seq = seq[:per]
            if len(set(seq)) < 2: continue
            st = next(i for i in range(per) if seq[i] != seq[i - 1]); runs = []; r = 1
            for j in range(1, per + 1):
                if seq[(st + j) % per] == seq[(st + j - 1) % per]: r += 1
                else: runs.append(r); r = 1
            out.add((min(runs), min("".join(map(str, seq[i:] + seq[:i])) for i in range(per))))
    return out
def relations(word):
    k = len(word)
    return tuple(sorted(mask for mask in range(1, 1 << k)
                        if not __import__('functools').reduce(lambda u, i: u ^ (word[i] if (mask >> i) & 1 else 0), range(k), 0)))
types = {}
for k in (1, 2, 3):
    for word in product(range(1, N), repeat=k):
        key = (k, tuple(Bf(word[i], word[j]) for i in range(k) for j in range(i + 1, k)), relations(word))
        types.setdefault(key, word)
print(f"{len(types)} types of words with 1 to 3 turns")
best = {}
for key, word in sorted(types.items()):
    k, gram, rel = key
    pats = patterns(word)
    pers = sorted(p for r, p in pats if r >= 2)
    edges = sum(gram)
    desc = f"{k} turn(s), positive comparisons {list(gram)} (pairs 12,13,23), linear relations {list(rel) or 'none'}"
    if pers:
        print(f" {desc}: persistent readings {pers}")
    for r, p in pats:
        best.setdefault(r, set())
print("\nwords with at most 2 turns and a persistent reading:",
      [key for key, w in types.items() if key[0] <= 2 and any(r >= 2 for r, p in patterns(w))] or "none")
