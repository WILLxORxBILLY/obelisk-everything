"""Existence of a quarter-turn reading in every carrier (14s): can the start x and the reading l be
taken from the span of the three actors, so that all their comparisons are fixed by the actors'
own comparisons (no nondegeneracy, no Witt)?  Same Boolean model as lean/Necessity.lean."""
from itertools import product
def law(gab, gac, gbc, ax, bx, cx, la, lb, lc, lx, word, steps=8):
    def step(s, l):
        a, b, c = s; p, q, r = l
        ba = ax ^ ((b & gab) ^ (c & gac)); bb = bx ^ ((a & gab) ^ (c & gbc)); bc = cx ^ ((a & gac) ^ (b & gbc))
        co = (p & ba) ^ (q & bb) ^ (r & bc)
        return (a ^ (co & p), b ^ (co & q), c ^ (co & r))
    def stw(s):
        for l in reversed(word): s = step(s, l)
        return s
    sts = [(0, 0, 0)]
    for _ in range(steps + 2): sts.append(stw(sts[-1]))
    rd = lambda s: lx ^ (s[0] & la) ^ (s[1] & lb) ^ (s[2] & lc)
    return all(rd(sts[n + 2]) == 1 - rd(sts[n]) for n in range(steps)), sts
W = [(1, 0, 0), (0, 1, 0), (0, 0, 1)]
for gram in [(0, 1, 1), (1, 0, 1), (1, 1, 0), (1, 1, 1)]:
    gab, gac, gbc = gram
    G = {(0, 1): gab, (0, 2): gac, (1, 2): gbc}
    def Bv(u, v):   # comparison of two combinations of the actors
        s = 0
        for i in range(3):
            for j in range(3):
                if u[i] and v[j] and i != j: s ^= G[(min(i, j), max(i, j))]
        return s
    E = [(1, 0, 0), (0, 1, 0), (0, 0, 1)]
    hits = []
    for x in product((0, 1), repeat=3):
        for l in product((0, 1), repeat=3):
            ax, bx, cx = (Bv(e, x) for e in E); la, lb, lc = (Bv(l, e) for e in E); lx = Bv(l, x)
            ok, _ = law(gab, gac, gbc, ax, bx, cx, la, lb, lc, lx, W)
            if ok: hits.append((x, l))
    print(f"Gram (ab, ac, bc) = {gram}: starts and readings in the actors' span that obey the law: {hits[:4]}{' ...' if len(hits) > 4 else ''} ({len(hits)})")

print("\nWhich comparison data work (any carrier where a start and a reading with these comparisons exist):")
for gram in [(0, 1, 1), (1, 0, 1), (1, 1, 0), (1, 1, 1)]:
    gab, gac, gbc = gram
    G = {(0, 1): gab, (0, 2): gac, (1, 2): gbc}
    def Bv(u, v):
        s = 0
        for i in range(3):
            for j in range(3):
                if u[i] and v[j] and i != j: s ^= G[(min(i, j), max(i, j))]
        return s
    E = [(1, 0, 0), (0, 1, 0), (0, 0, 1)]
    span_patterns = {tuple(Bv(e, v) for e in E) for v in product((0, 1), repeat=3)}
    ok_x = set(); ok_l = set(); pairs = []
    for ax, bx, cx, la, lb, lc, lx in product((0, 1), repeat=7):
        good, _ = law(gab, gac, gbc, ax, bx, cx, la, lb, lc, lx, W)
        if good:
            ok_x.add((ax, bx, cx)); ok_l.add((la, lb, lc)); pairs.append(((ax, bx, cx), (la, lb, lc), lx))
    print(f" Gram {gram}: patterns of comparisons the actors' span can give: {sorted(span_patterns)}")
    print(f"   start patterns that work: {sorted(ok_x)}; all outside the span: {not (ok_x & span_patterns)}")
    print(f"   reading patterns that work: {sorted(ok_l)}; in the span's patterns too: {sorted(ok_l & span_patterns)}")

print("\nStart in the actors' span (reading free), and reading in the span (start free):")
for gram in [(0, 1, 1), (1, 0, 1), (1, 1, 0), (1, 1, 1)]:
    gab, gac, gbc = gram
    G = {(0, 1): gab, (0, 2): gac, (1, 2): gbc}
    def Bv(u, v):
        s = 0
        for i in range(3):
            for j in range(3):
                if u[i] and v[j] and i != j: s ^= G[(min(i, j), max(i, j))]
        return s
    E = [(1, 0, 0), (0, 1, 0), (0, 0, 1)]
    x_in = 0
    for x in product((0, 1), repeat=3):
        ax, bx, cx = (Bv(e, x) for e in E)
        for la, lb, lc in product((0, 1), repeat=3):
            lx = (x[0] & la) ^ (x[1] & lb) ^ (x[2] & lc)           # B(l, x) for x in the span
            if law(gab, gac, gbc, ax, bx, cx, la, lb, lc, lx, W)[0]: x_in += 1
    l_in = 0
    for l in product((0, 1), repeat=3):
        la, lb, lc = (Bv(l, e) for e in E)
        for ax, bx, cx in product((0, 1), repeat=3):
            lx = (l[0] & ax) ^ (l[1] & bx) ^ (l[2] & cx)           # B(l, x) for l in the span
            if law(gab, gac, gbc, ax, bx, cx, la, lb, lc, lx, W)[0]: l_in += 1
    print(f" Gram {gram}: start in span works in {x_in} cases; reading in span works in {l_in} cases")

print("\nStart = one of the actors; readings that work (their comparisons with a, b, c):")
for gram in [(0, 1, 1), (1, 0, 1), (1, 1, 0), (1, 1, 1)]:
    gab, gac, gbc = gram
    G = {(0, 1): gab, (0, 2): gac, (1, 2): gbc}
    def Bv(u, v):
        s = 0
        for i in range(3):
            for j in range(3):
                if u[i] and v[j] and i != j: s ^= G[(min(i, j), max(i, j))]
        return s
    E = [(1, 0, 0), (0, 1, 0), (0, 0, 1)]
    span_patterns = {tuple(Bv(e, v) for e in E) for v in product((0, 1), repeat=3)}
    for k, x in enumerate(E):
        ax, bx, cx = (Bv(e, x) for e in E)
        good = []
        for la, lb, lc in product((0, 1), repeat=3):
            lx = (x[0] & la) ^ (x[1] & lb) ^ (x[2] & lc)
            ok, sts = law(gab, gac, gbc, ax, bx, cx, la, lb, lc, lx, W)
            if ok: good.append(((la, lb, lc), sts[4] == sts[0]))
        print(f" Gram {gram}, start = actor {'abc'[k]}: readings {[g for g, _ in good]}, "
              f"none a span pattern: {all(g not in span_patterns for g, _ in good)}, orbit period 4: {all(p for _, p in good)}")

print("\nDoes a working reading rule out every linear dependence among the actors?")
from itertools import product as P_
allok = True
for gram in [(0, 1, 1), (1, 0, 1), (1, 1, 0), (1, 1, 1)]:
    gab, gac, gbc = gram
    work = [(ax, bx, cx, la, lb, lc, lx) for ax, bx, cx, la, lb, lc, lx in P_((0, 1), repeat=7)
            if law(gab, gac, gbc, ax, bx, cx, la, lb, lc, lx, W)[0]]
    # each dependence forces relations on the comparisons (all comparisons are additive)
    deps = {
        "a = 0": lambda d: gab == 0 and gac == 0 and d[0] == 0 and d[3] == 0,
        "b = 0": lambda d: gab == 0 and gbc == 0 and d[1] == 0 and d[4] == 0,
        "c = 0": lambda d: gac == 0 and gbc == 0 and d[2] == 0 and d[5] == 0,
        "a = b": lambda d: gab == 0 and gac == gbc and d[0] == d[1] and d[3] == d[4],
        "a = c": lambda d: gac == 0 and gab == gbc and d[0] == d[2] and d[3] == d[5],
        "b = c": lambda d: gbc == 0 and gab == gac and d[1] == d[2] and d[4] == d[5],
        "a + b + c = 0": lambda d: (gac == gab) and (gbc == gab) and (d[0] ^ d[1] ^ d[2]) == 0 and (d[3] ^ d[4] ^ d[5]) == 0,
    }
    clash = [name for name, f in deps.items() if any(f(d) for d in work)]
    allok &= not clash
    print(f" Gram {gram}: {len(work)} working data; dependences consistent with some of them: {clash or 'none'}")
print(f" every working reading rules out every dependence: {allok}")
