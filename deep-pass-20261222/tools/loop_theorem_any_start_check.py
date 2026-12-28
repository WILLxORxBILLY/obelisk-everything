"""The loop theorem from any start (extends loop_theorem_check.py, which used the full start). Start: one item per meaning
in a set S0 of nonzero profiles. Claim: let S* be the closure of S0 under the law (add T_u(v) for u != v in the set
with L(u, v), until nothing new). Take the arrows x -> T_x(y) (if L(x, y)) and x -> T_y(x) (if L(y, x)) with y in S*
(y = x included, which needs x to have two items by then; that is not always so: for lopsided laws that select a
pair of same-meaning items the theorem can fail, counterexample at N = 4 in open-questions/FORMULATIONS.md, corrected Dec 28,
audit M4b-20). Then the process never stops exactly when these arrows, followed from the
first round's products, reach a loop; otherwise it stops by round 1 + (longest arrow path), as from the full start.
Checked on the same laws as loop_theorem_check.py, over many starts, N = 16 (these laws and starts only). Own code, Python 3, exact integers."""
import random
from itertools import product, combinations_with_replacement
def B(u, v):
    s = 0
    for i in range(2):
        a, b = (u >> 2 * i) & 1, (u >> 2 * i + 1) & 1
        c, d = (v >> 2 * i) & 1, (v >> 2 * i + 1) & 1
        s ^= (a & d) ^ (b & c)
    return s
nz = list(range(1, 16))
T = lambda a, x: x ^ (a if B(a, x) else 0)
def run(L, S0, rounds):
    prev = {x: 0 for x in nz}; cur = {x: int(x in S0) for x in nz}; grew = []
    for r in range(rounds):
        nxt = dict(cur); g = 0
        for u in nz:
            if not cur[u]: continue
            for v in nz:
                if not cur[v] or not L(u, v): continue
                d = (cur[u] * cur[v] - (cur[u] if u == v else 0)) - (prev[u] * prev[v] - (prev[u] if u == v else 0))
                if d: nxt[T(u, v)] += d; g += d
        prev, cur = cur, nxt; grew.append(g)
    return grew
def predict(L, S0):
    S = set(S0); fill = 0
    while True:
        new = {T(u, v) for u in S for v in S if u != v and L(u, v)} - S
        if not new: break
        S |= new; fill += 1
    first = {T(u, v) for u in S0 for v in S0 if u != v and L(u, v)}
    arrows = {x: {T(x, y) for y in S if L(x, y)} | {T(y, x) for y in S if L(y, x)} for x in S}
    reach = set(); st = list(first)
    while st:
        x = st.pop()
        if x in reach: continue
        reach.add(x); st += list(arrows[x])
    colour = {}
    def dfs(x):
        colour[x] = 1
        for y in arrows[x]:
            if colour.get(y) == 1 or (colour.get(y) is None and dfs(y)): return True
        colour[x] = 2; return False
    if any(colour.get(x) is None and dfs(x) for x in reach): return 'never', None
    memo = {}
    def lp(x):
        if x not in memo: memo[x] = max([1 + lp(y) for y in arrows[x]] or [0])
        return memo[x]
    return 'stops', 1 + max([lp(x) for x in first] or [0])
laws = []
w = 1
for f in product((0, 1), repeat=8):
    if not f[0]: laws.append(lambda u, v, f=f: f[B(u, v) * 4 + B(w, u) * 2 + B(w, v)])
n1 = len(laws)
for w1, w2 in ((1, 4), (1, 2)):
    cls = lambda x, w1=w1, w2=w2: (B(w1, x), B(w2, x))
    classes = [(a, b) for a in (0, 1) for b in (0, 1)]
    cps = list(combinations_with_replacement(classes, 2))
    for mask in range(1, 1 << len(cps)):
        A = {frozenset(cp) for i, cp in enumerate(cps) if mask >> i & 1}
        laws.append(lambda u, v, A=A, cls=cls: B(u, v) and frozenset({cls(u), cls(v)}) in A)
random.seed(20261226)
starts = [[1, 2], [1, 2, 4, 8], [1, 2, 4, 9], [3, 5, 6]] + [random.sample(nz, random.randint(2, 8)) for _ in range(12)]
ok = True; tested = stopped = within = exact = 0; bad = []
for i, L in enumerate(laws):
    for S0 in (starts if i < n1 else starts[:6]):
        if not any(L(u, v) for u in S0 for v in S0 if u != v): continue
        kind, bound = predict(L, S0)
        grew = run(L, S0, 14 if kind == 'never' else max(14, bound + 3))
        tested += 1
        if kind == 'never':
            good = grew[-1] > 0
        else:
            last = max([j + 1 for j, g in enumerate(grew) if g] or [0])
            good = grew[-1] == 0 and last <= bound; stopped += 1; within += good; exact += (last == bound)
        if not good and len(bad) < 3: bad.append((i, S0, kind, bound, grew))
        ok &= good
print('law-start pairs tested %d (one-anchor laws x %d starts, two-anchor class laws x 6 starts); stopping %d; stop round equal to the bound %d' % (tested, len(starts), stopped, exact))
for b in bad: print('  counterexample:', b)
print(('PASS' if ok else 'FAIL') + ' the loop theorem holds from every start tested, with the arrow graph taken on the closure S* of the start')
