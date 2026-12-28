"""The loop theorem, checked. Claim (proof in open-questions/FORMULATIONS.md): for any law L(u, v) that reads profiles
only (decision 4), run under reading I from one item per nonzero meaning, where each round performs every selected
ordered pair of distinct existing items not yet performed and leaves a trace with profile T_u(v): the process never
stops exactly when the arrows x -> T_x(y) (if L(x, y)) and x -> T_y(x) (if L(y, x)), y any nonzero profile, followed
from the first round's products, reach a loop; and otherwise it stops by round 1 + (longest arrow path).
Checked on every one-anchor law (bare_law closure with one anchor) and every two-anchor class law, N = 16."""
from itertools import combinations_with_replacement
def B(u, v):
    s = 0
    for i in range(2):
        a, b = (u >> 2 * i) & 1, (u >> 2 * i + 1) & 1
        c, d = (v >> 2 * i) & 1, (v >> 2 * i + 1) & 1
        s ^= (a & d) ^ (b & c)
    return s
P = list(range(16)); nz = P[1:]
T = lambda a, x: x ^ (a if B(a, x) else 0)
def run(L, rounds=12):
    prev = {x: 0 for x in nz}; cur = {x: 1 for x in nz}; grew = []
    for r in range(rounds):
        nxt = dict(cur); g = 0
        for u in nz:
            for v in nz:
                if not L(u, v): continue
                d = (cur[u] * cur[v] - (cur[u] if u == v else 0)) - (prev[u] * prev[v] - (prev[u] if u == v else 0))
                if d: nxt[T(u, v)] += d; g += d
        prev, cur = cur, nxt; grew.append(g)
    return grew
def predict(L):
    first = {T(u, v) for u in nz for v in nz if u != v and L(u, v)}
    arrows = {x: {T(x, y) for y in nz if L(x, y)} | {T(y, x) for y in nz if L(y, x)} for x in nz}
    reach = set(); st = list(first)
    while st:
        x = st.pop()
        if x in reach: continue
        reach.add(x); st += list(arrows[x])
    # cycle in the reachable part (depth-first colouring)
    colour = {}
    def dfs(x):
        colour[x] = 1
        for y in arrows[x]:
            if colour.get(y) == 1: return True
            if colour.get(y) is None and dfs(y): return True
        colour[x] = 2; return False
    loop = any(colour.get(x) is None and dfs(x) for x in reach)
    if loop: return 'never', None
    # longest path among reachable (acyclic)
    memo = {}
    def lp(x):
        if x not in memo: memo[x] = max([1 + lp(y) for y in arrows[x]] or [0])   # longest path in arrows
        return memo[x]
    return 'stops', 1 + max([lp(x) for x in first] or [0])
ok = True; tested = 0; exact = 0; stopped = 0
def test(L):
    global ok, tested, stopped, exact
    if not any(L(u, v) for u in nz for v in nz if u != v): return
    tested += 1
    grew = run(L)
    kind, bound = predict(L)
    if kind == 'never': ok &= grew[-1] > 0
    else:
        last = max([i + 1 for i, g in enumerate(grew) if g] or [0])
        ok &= grew[-1] == 0 and last <= bound
        stopped += 1; exact += (last == bound)
# one-anchor laws: all Boolean functions of (B(u,v), B(w,u), B(w,v)) vanishing at 000, plus their versions
w = 1
from itertools import product
for f in product((0, 1), repeat=8):
    if f[0]: continue
    test(lambda u, v, f=f: f[B(u, v) * 4 + B(w, u) * 2 + B(w, v)])
n1 = tested
# two-anchor class laws (positive pairs only), both anchor cases
for w1, w2 in ((1, 4), (1, 2)):
    cls = lambda x, w1=w1, w2=w2: (B(w1, x), B(w2, x))
    classes = [(a, b) for a in (0, 1) for b in (0, 1)]
    cps = list(combinations_with_replacement(classes, 2))
    for mask in range(1, 1 << len(cps)):
        A = {frozenset(cp) for i, cp in enumerate(cps) if mask >> i & 1}
        test(lambda u, v, A=A, cls=cls: B(u, v) and frozenset({cls(u), cls(v)}) in A)
print('laws that stop: %d; stopping round equal to the bound 1 + longest arrow path: %d' % (stopped, exact))
print(('PASS' if ok else 'FAIL') + ' the loop theorem holds on all %d laws tested (%d one-anchor laws, silent pairs included; %d two-anchor class laws): never stops exactly when a loop is reachable from the first products, and otherwise stops by round 1 + longest arrow path' % (tested, n1, tested - n1))
