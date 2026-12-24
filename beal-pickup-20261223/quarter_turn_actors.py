"""Which three-turn words give the quarter turn 0011 and which give 000111 (Sp(4,2))?
For every word T_a T_b T_c (three nonzero actors): the reading patterns with persistence
>= 2, against the comparison graph of the three actors (edges = positive comparisons)."""
from collections import Counter, defaultdict
m, N = 2, 16
def Bf(x, y):
    s = 0
    for i in range(m): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
    return s
T = lambda a, x: x ^ (a if Bf(a, x) else 0)
def rank(vs):
    rows = list(vs); r = 0
    while rows:
        p = rows.pop()
        if p:
            r += 1; lb = p & -p; rows = [x ^ p if x & lb else x for x in rows]
    return r
def pattern_set(g):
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
            if min(runs) >= 2:
                out.add(min("".join(map(str, seq[i:] + seq[:i])) for i in range(per)))
    return out
table = defaultdict(Counter)
for a in range(1, N):
    for b in range(1, N):
        for c in range(1, N):
            g = lambda x, a=a, b=b, c=c: T(a, T(b, T(c, x)))
            pats = pattern_set(g)
            if not pats: continue
            edges = Bf(a, b) + Bf(b, c) + Bf(a, c)
            shape = {0: "no positive pair", 1: "one positive pair + a silent actor",
                     2: "a chain a-b-c of positive comparisons", 3: "a triangle"}[edges]
            if edges == 2:
                mid = [u for u, (p, q) in ((a, (b, c)), (b, (a, c)), (c, (a, b))) if Bf(u, p) and Bf(u, q)][0]
                shape += f" (middle of the chain is the {'second' if mid == b else 'first or third'} turn)"
            table[(shape, rank([a, b, c]))][tuple(sorted(pats))] += 1
for (shape, r), c in sorted(table.items()):
    print(f" {shape}, actors span {r} dimensions: " + "; ".join(f"{list(p)} x{n}" for p, n in c.items()))
