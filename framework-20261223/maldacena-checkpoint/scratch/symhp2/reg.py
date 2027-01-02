import itertools, sys
def Bform(m):
    lo = int("01" * m, 2)
    return lambda u, v: bin(u & (((v & lo) << 1) | ((v >> 1) & lo))).count("1") & 1
def mean(w): return w if isinstance(w, int) else mean(w[0]) ^ mean(w[1])
def world(m, start):
    B = Bform(m)
    auts = [p for p in itertools.permutations(start) if all(B(a, b) == B(p[i], p[j]) for i, a in enumerate(start) for j, b in enumerate(start))]
    return B, [dict(zip(start, p)) for p in auts]
def relabel(w, pi): return pi[w] if isinstance(w, int) else (relabel(w[0], pi), relabel(w[1], pi))
def rev(w): return w if isinstance(w, int) else (rev(w[1]), rev(w[0]))
def group(auts, with_rev):
    return [(pi, r) for pi in auts for r in ((0, 1) if with_rev else (0,))]
def gw(g, w):
    pi, r = g; x = relabel(w, pi); return rev(x) if r else x
def ready(state, B):
    return [(u, v) for u in state for v in state if B(mean(u), mean(v)) and (u, v) not in state]
def analyse(m, start, with_rev, K):
    B, auts = world(m, start); G = group(auts, with_rev)
    key = lambda s: min(tuple(sorted(map(repr, (gw(g, w) for w in s)))) for g in G)
    s0 = frozenset(start); layer = {key(s0): s0}; seen = set(layer); tally = {}; example2 = None
    for k in range(K + 1):
        nxt = {}
        for s in layer.values():
            rd = ready(s, B)
            if not rd: continue
            H = [g for g in G if frozenset(gw(g, w) for w in s) == s]
            kept = [a for a in rd if all(gw(g, a) == a for g in H)]   # an act is the word it makes
            c = tally.setdefault(k, [0, 0, 0]); c[min(len(kept), 2)] += 1
            if len(kept) >= 2 and example2 is None: example2 = (k, sorted(map(repr, s)), len(H), kept[:2])
            if k < K:
                for a in rd:
                    t = s | {a}; kt = key(t)
                    if kt not in seen: seen.add(kt); nxt[kt] = t
        layer = nxt
    return len(G), tally, example2
for name, m, start, K in (("bare frame (x, y)", 1, [1, 2], 5), ("two pairs alone", 2, [1, 2, 4, 8], 3),
                          ("two pairs and one link", 2, [1, 2, 4, 8, 5], 3), ("three pairs and two links", 3, [1, 2, 4, 8, 16, 32, 5, 20], 2)):
    for wr in (True, False):
        nG, tally, ex = analyse(m, start, wr, K)
        print(f"{name}, {nG} symmetries ({'with' if wr else 'without'} reversal): states by acts made -> [no kept act, one, two or more]:", tally)
        if ex and wr: print("   first with two or more kept:", ex)
