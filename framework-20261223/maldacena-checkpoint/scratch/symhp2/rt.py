# independent rebuild of the midnight runtime (P1-P5) and the 768 maps; count kept sends over ALL 6561 states
import itertools
X = range(16); ask = lambda q, f: (f >> q) & 1
sup = lambda prof: frozenset(f for f in X if all(p is None or ask(q, f) == p for q, p in enumerate(prof)))
P = sorted({sup(p) for p in itertools.product([None, 0, 1], repeat=4)}, key=sorted); assert len(P) == 81
def forced(U, q):
    v = {ask(q, f) for f in U}; return v.pop() if len(v) == 1 else None
def sends(A, B):            # committed, productive sends
    out = []
    for d, S, R in (("AB", A, B), ("BA", B, A)):
        for q in range(4):
            v = forced(S, q)
            if v is None: continue
            if not any(ask(q, f) == v for f in R): continue      # refused: not a move
            if forced(R, q) == v: continue                        # not productive
            out.append((d, q, v))
    return out
maps = []
for p in itertools.permutations(range(4)):
    for m in range(16):
        for r in (0, 1):
            fmap = [sum(((f >> i) & 1) << p[i] for i in range(4)) ^ m for f in X]
            maps.append((p, m, r, fmap))
def st(g, s):
    p, m, r, fm = g; A, B = frozenset(fm[f] for f in s[0]), frozenset(fm[f] for f in s[1])
    return (B, A) if r else (A, B)
def sd(g, x):
    p, m, r, fm = g; d, q, v = x
    return ({"AB": "BA", "BA": "AB"}[d] if r else d, p[q], v ^ ((m >> p[q]) & 1))
# every one of the 768 maps keeps the rules: checked on a generating set, and the group they generate has 768 elements
gens = [g for g in maps if (g[0], g[1], g[2]) in {((1, 0, 2, 3), 0, 0), ((1, 2, 3, 0), 0, 0), ((0, 1, 2, 3), 1, 0), ((0, 1, 2, 3), 0, 1)}]
bad = sum(1 for A in P for B in P for g in gens if {sd(g, x) for x in sends(A, B)} != set(sends(*st(g, (A, B)))))
def perm(g): return tuple(g[3][f] + 16 * 0 for f in X) + (g[2],)
elems = {tuple(range(16)) + (0,)}; frontier = list(elems)
gp = [perm(g) for g in gens]
def comp(a, b): return tuple(a[b[f]] for f in range(16)) + (a[16] ^ b[16],)
while frontier:
    nf = []
    for e in frontier:
        for g in gp:
            c = comp(g, e)
            if c not in elems: elems.add(c); nf.append(c)
    frontier = nf
print("maps keep the rules:", bad, "broken; group generated:", len(elems), "; distinct maps listed:", len({perm(g) for g in maps}))
cnt = {"agree": {}, "disagree": {}}
ex = None
for A in P:
    for B in P:
        s = (A, B); pr = sends(A, B)
        if not pr: continue
        H = [g for g in maps if st(g, s) == s]
        kept = [x for x in pr if all(sd(g, x) == x for g in H)]
        k = "agree" if A & B else "disagree"; key = min(len(kept), 2)
        cnt[k][key] = cnt[k].get(key, 0) + 1
        if key == 2 and ex is None: ex = (sorted(A), sorted(B), kept)
print("kept sends (0, 1, 2 or more) over states with a productive send:", cnt)
print("first state with two or more kept:", ex)
