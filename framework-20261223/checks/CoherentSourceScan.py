"""What decides whether two enacted contacts commute, and which sources carry the coherent phase bit. Step 232, by trying.
Agent-written, Jan 1, 2027 (Maldacena session), for the joint handoff 20f037ea1 (lane claude/obelisk-framework-walkthrough, checkpoint ff000d232).
Things: vectors of 2m bits, pairs (2i, 2i+1), the usual form B. A world is all that a start makes by making (two others make their sum).
1. Independent recheck of the cross-matrix criterion of MIXED-CONTACT-CONCURRENCY (32e210f9): on four independent involutions, u = a x + b y and v = c z + d w
   commute up to a scalar just when the four cross bits are alike. All 16 cross patterns, all 16 sign choices; exact integer arithmetic.
2. The worlds of step 224. Largest chart of independent things that are all other to each other: pairs alone (m = 1 to 4) and linked (m = 2, 3).
3. Same made things, different parents: for every two silent made things of the linked world (m = 2), do independent parents give all three cross classes?
   For two made things that are other: is the cross pattern always mixed?
4. The chart of four (all six contacts): literal effects and signed actions, exact arithmetic with sqrt 2 kept as a power."""
import itertools
def B(u, v, m): return sum(((u >> 2*i) & 1) & ((v >> 2*i+1) & 1) ^ ((u >> 2*i+1) & 1) & ((v >> 2*i) & 1) for i in range(m)) & 1
def world(start, m):
    K = list(dict.fromkeys(start)); s = set(K); i = 0
    while i < len(K):
        for j in range(i):
            w = K[i] ^ K[j]
            if B(K[i], K[j], m) and w not in s: s.add(w); K.append(w)
        i += 1
    return K
def indep(vs):
    rows = []
    for v in vs:
        for r in rows: v = min(v, v ^ r)
        if v == 0: return False
        rows.append(v)
    return True
ok = True
# 1. the criterion, charge algebra on 4 involutions with commutation bits C
def mul(A, Bv, C, N=4):
    out = {}
    for s, ca in A.items():
        for t, cb in Bv.items():
            sg = 0
            for i in range(N):
                if t >> i & 1:
                    for j in range(i + 1, N):
                        if s >> j & 1: sg ^= C[i][j]
            k = s ^ t; out[k] = out.get(k, 0) + (-1 if sg else 1) * ca * cb
    return {k: v for k, v in out.items() if v}
crit = True
for pat in itertools.product((0, 1), repeat=4):
    C = [[0]*4 for _ in range(4)]; C[0][1] = C[1][0] = C[2][3] = C[3][2] = 1
    for (i, j), bit in zip(((0, 2), (0, 3), (1, 2), (1, 3)), pat): C[i][j] = C[j][i] = bit
    for a, b, c, d in itertools.product((1, -1), repeat=4):
        UV = mul({1: a, 2: b}, {4: c, 8: d}, C); VU = mul({4: c, 8: d}, {1: a, 2: b}, C)
        lam = [l for l in (1, -1) if UV == {k: l*v for k, v in VU.items()}]; const = len(set(pat)) == 1
        crit &= (len(lam) > 0) == const and (not const or lam[0] == (1 if pat[0] == 0 else -1))
print("1. cross-matrix criterion, 16 patterns x 16 sign choices:", "holds" if crit else "FAILS"); ok &= crit
# 2. charts
def max_chart(W, m):
    best = 1
    for k in range(2, 2*m + 1):
        if any(indep(c) and all(B(a, b, m) for a, b in itertools.combinations(c, 2)) for c in itertools.combinations(W, k)): best = k
        else: break
    return best
def chart(m):
    V = range(1, 1 << 2*m)
    def go(c):
        if len(c) == 2*m: return c
        for v in V:
            if (not c or v > c[-1]) and all(B(v, x, m) for x in c) and indep(c + [v]):
                r = go(c + [v])
                if r: return r
    return go([])
for m in (1, 2, 3, 4):
    a = [1 << 2*i for i in range(m)]; b = [1 << 2*i+1 for i in range(m)]; P = [v for i in range(m) for v in (a[i], b[i])]
    al = max_chart(world(P, m), m); print(f"2. m = {m}: pairs alone ({3*m} things): largest chart {al}" + (f"; linked ({(1 << 2*m) - 1} things): a chart of {len(chart(m))}: {chart(m)}" if m in (2, 3) else "")); ok &= al == 2
# 3. same made things
m = 2; W = world([1, 2, 4, 8, 1 | 4], m); cls = lambda t: "zero" if t == (0, 0, 0, 0) else "one" if t == (1, 1, 1, 1) else "mixed"
found = {}; other = 0; allmixed = True
for e in W:
    for f in W:
        if e == f: continue
        for x in W:
            y = x ^ e
            if y not in W or not B(x, y, m): continue
            for z in W:
                w = z ^ f
                if w not in W or not B(z, w, m): continue
                t = (B(x, z, m), B(x, w, m), B(y, z, m), B(y, w, m))
                if B(e, f, m): other += 1; allmixed &= cls(t) == "mixed"
                elif indep([x, y, z, w]): found.setdefault((e, f), set()).add(cls(t))
full = sum(len(v) == 3 for v in found.values())
print(f"3. linked world, two silent made things: {full} of {len(found)} ordered pairs have all three cross classes among independent parents; made things other: {other} parent choices, all mixed: {allmixed}")
ok &= full == len(found) and allmixed
# 4. literal effects on the chart of four
N = 4
def lmul(a, b):
    na, ca = a; nb, cb = b; out = [0]*16
    for s in range(16):
        if not ca[s]: continue
        for t in range(16):
            if not cb[t]: continue
            sg = 0
            for i in range(N):
                if t >> i & 1:
                    for j in range(i + 1, N):
                        if s >> j & 1: sg ^= 1
            out[s ^ t] += (-1 if sg else 1) * ca[s] * cb[t]
    n = na + nb
    while n >= 2 and all(c % 2 == 0 for c in out): out = [c // 2 for c in out]; n -= 2
    return (n, tuple(out))
one = (0, tuple(int(k == 0) for k in range(16))); gen = lambda s: (0, tuple(int(k == s) for k in range(16)))
lifts = [(1, tuple(int(k in (1 << i, 1 << j)) for k in range(16))) for i, j in itertools.combinations(range(N), 2)]
G = {one}; fr = [one]
while fr:
    nx = []
    for x in fr:
        for u in lifts:
            y = lmul(x, u)
            if y not in G: G.add(y); nx.append(y)
    fr = nx
Gl = sorted(G); inv = {x: next(y for y in Gl if lmul(x, y) == one) for x in Gl}
acts = {tuple(lmul(lmul(x, gen(1 << k)), inv[x]) for k in range(N)) for x in Gl}
print(f"4. chart of four, all six contacts: literal effects {len(G)}, signed actions {len(acts)}, kernel {len(G) // len(acts)}"); ok &= len(G) == 384 and len(acts) == 192
print("as proved" if ok else "NOT as proved")
