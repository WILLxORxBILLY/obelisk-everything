# tracker #86 review probe (starscream): independent exact supply (trimmed, and trimmed-consecutive) per wording.
import sys, io, contextlib, statistics as st
from itertools import combinations
src = open(sys.argv[2]).read()
g = {'__name__': 'lib'}; sys.argv = [sys.argv[0], sys.argv[1]]
with contextlib.redirect_stdout(io.StringIO()): exec(src, g)
build, G, w1, w2, ess, docs = (g[x] for x in 'build G w1 w2 ess docs'.split())
# rules on date lists -> list of looks (each a list of dates)
def keep_from_gaps(ds, kept_first, kept_last): return [[d] for d in ds[kept_first:kept_last + 1]]
def A(k):
    return lambda ds: [[d] for d in (ds[1:] if len(ds) >= 3 and G(ds)[0] >= k * st.median(G(ds)[1:]) else ds)]
def E(k):
    return lambda ds: [[d] for d in (ds[1:] if len(ds) >= 3 and G(ds)[0] >= k * max(G(ds)[1:]) else ds)]
def B(D):
    return lambda ds: [[d] for d in (ds[1:] if len(ds) >= 3 and G(ds)[0] >= D else ds)]
def C(f):
    def r(ds):
        if len(ds) < 2: return [[d] for d in ds]
        t = f * max(G(ds)); L = [[ds[0]]]
        for a, b in zip(ds, ds[1:]):
            (L.append([b]) if (b - a).days >= t else L[-1].append(b))
        return L
    return r
I = lambda ds: [[d] for d in ds]
def supply(Sd, rule, k, consec=False):
    cand = []
    for key, (ds, es) in Sd.items():
        looks = [frozenset(e for e in es if ess[e] in set(cl)) for cl in rule(ds)]
        if len(looks) >= k:
            if consec: opts = [frozenset().union(*looks[j:j + k]) for j in range(len(looks) - k + 1)]
            else: opts = [frozenset().union(*c) for c in combinations(looks, k)]
            cand.append(opts)
    best = [0]
    def rec(i, used, n):
        if n + len(cand) - i <= best[0]: return
        if i == len(cand): best[0] = max(best[0], n); return
        seen = set()
        for o in cand[i]:
            if o & used: continue
            key = o & allother[i]
            if key in seen: continue
            seen.add(key)
            rec(i + 1, used | o, n + 1)
        rec(i + 1, used, n)
    allother = []
    for i in range(len(cand)):
        u = set()
        for j, c in enumerate(cand):
            if j != i:
                for o in c: u |= o
        allother.append(frozenset(u))
    rec(0, frozenset(), 0)
    return len(cand), best[0]
R = [('I', I), ('a3', A(3)), ('a5', A(5)), ('a10', A(10)), ('e3', E(3)), ('b28', B(28)), ('b60', B(60)), ('c5', C(.05))]
for nm, lvl, wf, kw in [('clause W1', 'unit', w1, {}), ('clause W2', 'unit', w2, {}), ('clause shown', 'unit', w1, {'shown_only': True}),
                        ('section W1', 'section', w1, {}), ('section W2', 'section', w2, {}), ('section shown', 'section', w1, {'shown_only': True})]:
    Sd = build(lvl, wf, **kw)
    print(nm, ' '.join(f"{r}: {supply(Sd, f, 4)}/{supply(Sd, f, 6)} c5,6={supply(Sd, f, 5, True)[1]},{supply(Sd, f, 6, True)[1]}" for r, f in R))
