"""Derive persistence.  Conditions on a periodic binary reading s_j = B(l, g^j x):
  balanced   : equal numbers of 0 and 1 over the period (bias d = 0, section 7a);
  not forced : the current reading does not determine the next one (the record "this reading"
               does not cover the query "next reading", F15) - some value is followed by both.
  persistent : every run has length >= 2.
For every type of word of 1 to 3 F18 turns (in GF(2)^6, which covers every dimension), list
all readings with their properties; then ask what "balanced and not forced" leaves at the
least cost.  Also: the general fact behind it, checked over all binary periodic patterns.
"""
from functools import reduce
from itertools import product
m, N = 3, 64
def Bf(x, y):
    s = 0
    for i in range(m): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
    return s
T = lambda a, x: x ^ (a if Bf(a, x) else 0)

def canon(seq):
    P = len(seq); per = next(p for p in range(1, P + 1) if P % p == 0 and seq[p:] + seq[:p] == seq)
    seq = seq[:per]
    return min("".join(map(str, seq[i:] + seq[:i])) for i in range(per))
def props(p):
    s = [int(c) for c in p]; n = len(s)
    balanced = 2 * sum(s) == n
    follow = {0: set(), 1: set()}
    for j in range(n): follow[s[j]].add(s[(j + 1) % n])
    forced = all(len(v) <= 1 for v in follow.values())
    runs = []; st = next((i for i in range(n) if s[i] != s[i - 1]), None)
    if st is None: return balanced, forced, False
    r = 1
    for j in range(1, n + 1):
        if s[(st + j) % n] == s[(st + j - 1) % n]: r += 1
        else: runs.append(r); r = 1
    return balanced, forced, min(runs) >= 2

def readings(word):
    def g(x):
        for a in reversed(word): x = T(a, x)
        return x
    out = set()
    for x in range(1, N):
        orb = [x]; y = g(x)
        while y != x: orb.append(y); y = g(y)
        for l in range(1, N):
            seq = [Bf(l, z) for z in orb]
            if len(set(seq)) == 2: out.add(canon(seq))
    return out

def relations(word):
    k = len(word)
    return tuple(mask for mask in range(1, 1 << k)
                 if not reduce(lambda u, i: u ^ (word[i] if (mask >> i) & 1 else 0), range(k), 0))
types = {}
for k in (1, 2, 3):
    for word in product(range(1, N), repeat=k):
        key = (k, tuple(Bf(word[i], word[j]) for i in range(k) for j in range(i + 1, k)), relations(word))
        types.setdefault(key, word)

print("== every non-constant reading of every word type, with (balanced, not forced, persistent)")
by_cost = {1: set(), 2: set(), 3: set()}
for key, word in sorted(types.items()):
    k, gram, rel = key
    rs = sorted(readings(word), key=lambda p: (len(p), p))
    if not rs: continue
    by_cost[k] |= {(p, key) for p in rs}
    desc = f"{k} turn(s), comparisons {list(gram)}, relations {list(rel) or 'none'}"
    print(f" {desc}: " + ", ".join(f"{p}{'' if not props(p)[0] else ' B'}{'' if props(p)[1] else ' U'}{' P' if props(p)[2] else ''}" for p in rs))
print(" (B = balanced, U = not forced, P = persistent)")

print("\n== what 'balanced and not forced' leaves, by cost")
for k in (1, 2, 3):
    good = sorted({p for p, key in by_cost[k] if props(p)[0] and not props(p)[1]}, key=lambda p: (len(p), p))
    print(f" {k} turn(s): {good or 'nothing'}" + (f"; all persistent: {all(props(p)[2] for p in good)}" if good else ""))

print("\n== the general fact: which balanced, unforced periodic patterns are not persistent?")
bad = {}
for n in range(2, 13):
    for bits in product((0, 1), repeat=n):
        p = canon(list(bits))
        if len(p) != n: continue
        b, f, pe = props(p)
        if b and not f and not pe: bad.setdefault(n, []).append(p)
print(" shortest periods with a balanced, unforced pattern that has a run of length 1:",
      {n: v[:4] for n, v in list(bad.items())[:4]})

print("\n== the two survivors in the entropy frame (section 7a/7b): record = current reading, query = next reading")
from fractions import Fraction as Fr
from math import acos, degrees, log2
for p in ("0011", "000111", "01", "001"):
    s = [1 - 2 * int(c) for c in p]; n = len(s)
    fib = {1: [], -1: []}
    for j in range(n): fib[s[j]].append(s[(j + 1) % n])
    U = sum(Fr(len(v), n) * (1 - Fr(sum(v), len(v)) ** 2) for v in fib.values())
    ms = {k: Fr(sum(v), len(v)) for k, v in fib.items()}
    h = lambda q: 0 if q in (0, 1) else -q * log2(q) - (1 - q) * log2(1 - q)
    H = sum(len(v) / n * h((1 + float(sum(v)) / len(v)) / 2) for v in fib.values())
    angles = sorted({round(degrees(acos(float(mm))), 2) for mm in ms.values()})
    print(f" {p}: bias d = {Fr(abs(sum(s)), n)}; unresolved U = {U}; H(next | current) = {H:.4f} bit; turn angle per step {angles} degrees")
