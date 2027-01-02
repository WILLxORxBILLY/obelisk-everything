import itertools
def B(u, v): return sum(((u >> 2*i & 1) & (v >> (2*i+1) & 1)) ^ ((u >> (2*i+1) & 1) & (v >> 2*i & 1)) for i in range(2)) & 1
def beta(u, v):
    s = 0
    for i in range(4):
        for j in range(4):
            if u >> i & 1 and v >> j & 1 and (i == j or (i % 2 == 1 and j == i - 1)): s ^= 1
    return s
def mul(a, b):
    o = {}
    for s, x in a.items():
        for t, y in b.items():
            o[s ^ t] = o.get(s ^ t, 0) + x * y * (-1 if beta(s, t) else 1)
    return {k: v for k, v in o.items() if v}
def rank(vs):
    bs = []
    for v in vs:
        for x in bs: v = min(v, v ^ x)
        if v: bs.append(v)
    return len(bs)
neg = lambda a: {k: -v for k, v in a.items()}
stats = {}
for a, b in itertools.combinations(range(1, 16), 2):
    if not B(a, b): continue
    for c, d in itertools.combinations(range(1, 16), 2):
        if not B(c, d) or {a, b} == {c, d}: continue
        r = rank([a, b, c, d])
        if r == 4: continue
        shared = len({a, b} & {c, d})
        M = (B(a, c), B(a, d), B(b, c), B(b, d))
        ue, uf = {a: 1, b: 1}, {c: 1, d: 1}
        ef, fe = mul(ue, uf), mul(uf, ue)
        rel = "commute" if ef == fe else ("anticommute" if ef == neg(fe) else "none")
        if shared: kind = "share a parent"
        elif a ^ b ^ c ^ d == 0: kind = "four add to nothing"
        else: kind = "three add to nothing"
        key = (kind, "M constant" if len(set(M)) == 1 else "M mixed", rel)
        stats[key] = stats.get(key, 0) + 1
for k in sorted(stats): print(k, stats[k])
print("--- only contacts whose lift squares to a nonzero number (the two parents square alike) ---")
sq = lambda v: mul({v: 1}, {v: 1})[0]
stats = {}
for a, b in itertools.combinations(range(1, 16), 2):
    if not B(a, b) or sq(a) != sq(b): continue
    for c, d in itertools.combinations(range(1, 16), 2):
        if not B(c, d) or {a, b} == {c, d} or sq(c) != sq(d): continue
        r = rank([a, b, c, d])
        M = (B(a, c), B(a, d), B(b, c), B(b, d)); shared = len({a, b} & {c, d})
        ef, fe = mul({a: 1, b: 1}, {c: 1, d: 1}), mul({c: 1, d: 1}, {a: 1, b: 1})
        rel = "commute" if ef == fe else ("anticommute" if ef == neg(fe) else "none")
        kind = "independent" if r == 4 else ("share a parent" if shared else ("four add to nothing" if a ^ b ^ c ^ d == 0 else "three add to nothing"))
        mk = "M constant" if len(set(M)) == 1 else ("M 0110/1001" if M in ((0,1,1,0),(1,0,0,1)) else "M other mixed")
        key = (kind, mk, rel); stats[key] = stats.get(key, 0) + 1
for k in sorted(stats): print(k, stats[k])
