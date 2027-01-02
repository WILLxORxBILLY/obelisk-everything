import sys
def form(m): return lambda u, v: sum(((u >> 2*i & 1) & (v >> (2*i+1) & 1)) ^ ((u >> (2*i+1) & 1) & (v >> 2*i & 1)) for i in range(m)) & 1
def beta(m):
    def b(u, v):
        s = 0
        for i in range(2*m):
            if u >> i & 1:
                for j in range(2*m):
                    if v >> j & 1 and (i == j or (i % 2 == 1 and j == i - 1)): s ^= 1
        return s
    return b
def dp(m, start, D):
    """state (meaning, sign, depth) -> {parity: least acts}; exact, because acts add and depth is max + 1."""
    B, bt = form(m), beta(m)
    st = {}
    for s in start: st.setdefault((s, 0, 0), {})[0] = 0
    for d in range(1, D + 1):
        new = {}
        items = list(st.items())
        for (m1, s1, d1), P1 in items:
            for (m2, s2, d2), P2 in items:
                if max(d1, d2) != d - 1 or not B(m1, m2): continue
                key = (m1 ^ m2, s1 ^ s2 ^ bt(m1, m2), d)
                for p1, a1 in P1.items():
                    for p2, a2 in P2.items():
                        a = a1 + a2 + 1; par = a & 1; cur = new.setdefault(key, {})
                        if par not in cur or a < cur[par]: cur[par] = a
        if not new: break
        st.update(new)
    return st
worlds = [("one pair", 1, [1, 2]), ("two pairs alone", 2, [1, 2, 4, 8]), ("two pairs and one link", 2, [1, 2, 4, 8, 5]),
          ("three pairs and two links", 3, [1, 2, 4, 8, 16, 32, 5, 20])]
for name, m, start in worlds:
    D = int(sys.argv[1]) if len(sys.argv) > 1 else 10
    st = dp(m, start, D)
    rec = {}
    for (mean, sg, d), P in st.items():
        r = rec.setdefault((mean, sg), {"e": d, "par": set(), "L": 10**9})
        r["e"] = min(r["e"], d); r["par"] |= set(P); r["L"] = min(r["L"], min(P.values()))
    both = sum(1 for r in rec.values() if len(r["par"]) > 1)
    law = {}
    bad = 0
    for k, r in rec.items():
        law[r["L"] - r["e"]] = law.get(r["L"] - r["e"], 0) + 1
    maxd = max(k[2] for k in st)
    print(f"{name}: {len(rec)} records (meaning, sign) reached by depth {maxd}; least acts - round end: {law}; records with words of both parities: {both}")
