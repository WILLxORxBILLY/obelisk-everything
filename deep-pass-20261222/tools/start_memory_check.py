"""Does the bare process forget its start? Own code, plain Python 3, exact integers and fractions.
Bare process under P1, P2 and reading I: every positive comparison among existing items is performed once; each leaves
a new item with profile u + v. Track how many items each meaning has, round after round."""
from fractions import Fraction as Fr
def space(k):
    def B(u, v):
        s = 0
        for i in range(k):
            a, b = (u >> 2 * i) & 1, (u >> 2 * i + 1) & 1
            c, d = (v >> 2 * i) & 1, (v >> 2 * i + 1) & 1
            s ^= (a & d) ^ (b & c)
        return s
    return list(range(2 ** (2 * k))), B
def run(P, B, start, rounds):
    nz = [v for v in P if v]
    prev = {w: 0 for w in nz}; cur = {w: start.count(w) for w in nz}; out = [dict(cur)]
    for r in range(rounds):
        nxt = dict(cur)
        for u in nz:
            for v in nz:
                if B(u, v): nxt[u ^ v] += cur[u] * cur[v] - prev[u] * prev[v]
        prev, cur = cur, nxt; out.append(dict(cur))
    return out
def closure(B, start):
    S = set(start)
    while True:
        new = {u ^ v for u in S for v in S if B(u, v)} - S
        if not new: return S
        S |= new
ok = True
def check(name, c):
    global ok
    ok &= c; print(('PASS ' if c else 'FAIL ') + name)
# 1. N = 4, F2's minimal start {x, y}: the ratio (x+y share) / (x share) flips to its reciprocal, and is never 1
P, B = space(1)
h = run(P, B, [1, 2], 12)
rho = [Fr(c[3], c[1]) for c in h[2:]]
prods = [float(rho[i] * rho[i + 1]) for i in range(len(rho) - 1)]
check(' 1 N = 4, start {x, y}: the share ratio of x+y to x flips each round (products of successive ratios -> 1: %s), and stays away from 1 (%.4f, %.4f)'
      % ([round(p, 6) for p in prods[-3:]], float(rho[-2]), float(rho[-1])), abs(prods[-1] - 1) < 1e-12 and abs(float(rho[-1]) - 1) > 0.5)
# 2. the meanings ever reached are exactly the positive closure of the start (N = 16, several starts)
P, B = space(2)
starts = {'basis e1 f1 e2 f2': [1, 2, 4, 8], 'three items e1 f1 e2': [1, 2, 4], 'e1 f1 and e1+e2': [1, 2, 5], 'every nonzero meaning': [v for v in P if v]}
for name, st in starts.items():
    h = run(P, B, st, 6)
    reached = {w for w, c in h[-1].items() if c}
    check(' 2 N = 16, start %s: meanings reached = positive closure of the start (%d meanings)' % (name, len(reached)), reached == closure(B, st))
# 3. an item silent to every other item never takes part: its share goes to 0
h = run(P, B, [1, 2, 4], 8)
tot = sum(h[-1].values())
check(' 3 N = 16, start e1 f1 e2: e2 is silent to the rest and never takes part (share %.2e after 8 rounds)' % (h[-1][4] / tot), h[-1][4] == 1)
# 4. (corrected after the third audit) a start with one item per member of a closed family stays uniform on it;
#    the full start is one case, and a single triangle is another; the basis start of two silent planes is not
h = run(P, B, [v for v in P if v], 6)
check(' 4 N = 16, one item per nonzero meaning: uniform after every round', all(len(set(c.values())) == 1 for c in h))
h = run(P, B, [1, 2, 3], 6)
check(' 4b N = 16, one item per member of the triangle e1, f1, e1+f1: uniform on it after every round', all(len({c[w] for w in (1, 2, 3)}) == 1 for c in h))
h = run(P, B, [1, 2, 4, 8], 8)
sh = sorted({Fr(c, sum(h[-1].values())) for c in h[-1].values() if c})
check(' 5 N = 16, basis start: never uniform; the reached meanings keep %d different shares' % len(sh), len(sh) > 1)
# 6. (added after the third audit) every basis at N = 16 reaches 6 or 10 meanings, never all 15
from itertools import combinations
def rank(vs):
    sp = {0}
    for x in vs: sp |= {y ^ x for y in sp}
    return len(sp)
cnt = {}
for b in combinations([v for v in P if v], 4):
    if rank(b) == 16:
        k = len(closure(B, list(b))); cnt[k] = cnt.get(k, 0) + 1
check(' 6 N = 16, all %d bases: reach sizes %s, never all 15' % (sum(cnt.values()), dict(sorted(cnt.items()))), set(cnt) == {6, 10})
print('ALL PASS' if ok else 'SOME FAIL')
