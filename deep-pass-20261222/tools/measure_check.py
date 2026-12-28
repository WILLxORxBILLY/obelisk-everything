"""What the bare process gives as weights. Own code, plain Python 3.
Bare process (SYMMETRY-PREMISE.md, adopted): every positive comparison among existing items is performed; under
reading I each performed comparison (u, v) leaves a new item, its trace, with profile produce(u, v) = u + v.
Questions: how many items carry each meaning (profile) after each round; which weights on items are fixed by every
symmetry (Q316, applied to a choice of weights); what a single reading then gives."""
from itertools import permutations
from fractions import Fraction as Fr
import math
def space(k):
    def B(u, v):
        s = 0
        for i in range(k):
            a, b = (u >> 2 * i) & 1, (u >> 2 * i + 1) & 1
            c, d = (v >> 2 * i) & 1, (v >> 2 * i + 1) & 1
            s ^= (a & d) ^ (b & c)
        return s
    return list(range(2 ** (2 * k))), B
ok = True
def check(name, c):
    global ok
    ok &= c; print(('PASS ' if c else 'FAIL ') + name)
for k in (1, 2):
    P, B = space(k); N = len(P); nz = [v for v in P if v]
    print('N =', N)
    # counts per profile by the recurrence: all pairs present at round r are performed; new ones leave traces
    prev = {w: 0 for w in nz}; cur = {w: 1 for w in nz}; hist = [dict(cur)]
    for r in range(4):
        nxt = dict(cur)
        for u in nz:
            for v in nz:
                if B(u, v):
                    nxt[u ^ v] += cur[u] * cur[v] - prev[u] * prev[v]
        prev, cur = cur, nxt; hist.append(dict(cur))
    sizes = [sorted(set(h.values())) for h in hist]
    check(' 1 starting with one item per nonzero meaning, every meaning has the same number of items after every round: %s' % [s[0] for s in sizes], all(len(s) == 1 for s in sizes))
    c = [s[0] for s in sizes]
    check(' 2 that number follows c(r+1) = c(r) + (N/2)(c(r)^2 - c(r-1)^2)',
          all(c[r + 1] == c[r] + (N // 2) * (c[r] ** 2 - (c[r - 1] if r else 0) ** 2) for r in range(len(c) - 1)))
    if N == 4:
        # direct enumeration of items for three rounds, compared with the recurrence
        world = [('b', p) for p in nz]; done = set(); per = []
        pr = lambda it: it[1] if it[0] == 'b' else it[1] ^ it[2]
        for r in range(3):
            todo = [(i, j) for i in range(len(world)) for j in range(len(world)) if (i, j) not in done and B(pr(world[i]), pr(world[j]))]
            for i, j in todo:
                done.add((i, j)); world.append(('t', pr(world[i]), pr(world[j])))
            per.append(sorted({sum(1 for it in world if pr(it) == w) for w in nz}))
        check(' 3 direct enumeration of every item agrees with the recurrence for three rounds: %s' % per, [p[0] for p in per] == c[1:4] and all(len(p) == 1 for p in per))
    # the turns move any nonzero meaning to any other
    T = lambda a, x: x ^ (a if B(a, x) else 0)
    orb = {nz[0]}; fr = [nz[0]]
    while fr:
        x = fr.pop()
        for a in P:
            y = T(a, x)
            if y not in orb: orb.add(y); fr.append(y)
    check(' 4 the turns move any nonzero meaning to any other (one orbit of %d)' % len(orb), orb == set(nz))
    # so the symmetries act transitively on items: same-meaning items swap freely, meanings are moved by turns, and
    # every meaning has the same number of items. The only weights fixed by every symmetry are equal weights per item.
    # their image on meanings: equal weight on the N-1 nonzero meanings. A reading by a probe p:
    p = nz[0]
    frac = Fr(sum(B(p, w) for w in nz), len(nz))
    h = -(frac * math.log2(frac) + (1 - frac) * math.log2(1 - frac))
    check(' 5 a probe reads 1 on a share %s = (N/2)/(N-1) of items, entropy %.4f bit; 1/2 would need the zero meaning, which is never produced'
          % (frac, h), frac == Fr(N // 2, N - 1) and all(prod != 0 for u in nz for v in nz if B(u, v) for prod in [u ^ v]))
# 6. transitivity on items, checked by brute force at N = 4 after round 1 (9 items)
P, B = space(1); nz = [1, 2, 3]
items = [('b', q) for q in nz] + [('t', u, v) for u in nz for v in nz if B(u, v)]
pr = lambda it: it[1] if it[0] == 'b' else it[1] ^ it[2]
n = len(items); M = [[B(pr(items[i]), pr(items[j])) for j in range(n)] for i in range(n)]
orbit0 = {s[0] for s in permutations(range(n)) if all(M[s[i]][s[j]] == M[i][j] for i in range(n) for j in range(i + 1, n))}
check(' 6 N = 4, after round 1: the symmetries carry item 0 to all %d items, so equal weight is the only symmetric weight' % n, orbit0 == set(range(n)))
# 7. with the constant 1 supplied, the law 'everything' also performs silent comparisons; produce of a silent pair is
#    0 (the .obl produce B(x,y)(x+y)). Zero-meaning items are silent to everything, so they multiply.
for k in (1, 2):
    P, B = space(k); N = len(P)
    prev = {w: 0 for w in P}; cur = {w: (1 if w else 0) for w in P}; shares = []
    for r in range(4):
        nxt = dict(cur)
        for u in P:
            for v in P:
                nxt[(u ^ v) if B(u, v) else 0] += cur[u] * cur[v] - prev[u] * prev[v]
        prev, cur = cur, nxt
        shares.append(Fr(sum(cur[w] for w in P if B(1, w)), sum(cur.values())))
    check(' 7 N = %d, constant 1 ("everything"), IF a silent comparison left a new item of profile 0 (withdrawn reading): the share falls %s; zero takes over (%.4f)'
          % (N, [round(float(s), 4) for s in shares], cur[0] / sum(cur.values())),
          all(b < a for a, b in zip(shares, shares[1:])) and cur[0] / sum(cur.values()) > 0.9)
# 8. (added after audit) the same, with a silent comparison's trace = the turned target T_x(y) = y (the other branch's
#    definition): no zero-meaning items, and the share does not move
P, B = space(1)
prev = {w: 0 for w in P}; cur = {w: (1 if w else 0) for w in P}; sh = []
for r in range(4):
    nxt = dict(cur)
    for u in P:
        for v in P:
            nxt[(u ^ v) if B(u, v) else v] += cur[u] * cur[v] - prev[u] * prev[v]
    prev, cur = cur, nxt; sh.append(Fr(sum(cur[w] for w in P if B(1, w)), sum(cur.values())))
check(' 8 N = 4, constant 1, silent trace = turned target: share %s every round, zero-meaning items %d' % (sh[0], cur[0]), len(set(sh)) == 1 and cur[0] == 0)
# 9. (added after audit) from the minimal start of F2 (items x and y only, N = 4) the counts do not even out
nz = [1, 2, 3]; prev = {w: 0 for w in nz}; cur = {1: 1, 2: 1, 3: 0}; hist = [[1, 1, 0]]
for r in range(4):
    nxt = dict(cur)
    for u in nz:
        for v in nz:
            if B(u, v): nxt[u ^ v] += cur[u] * cur[v] - prev[u] * prev[v]
    prev, cur = cur, nxt; hist.append([cur[w] for w in nz])
check(' 9 from the minimal start (x and y only) the counts stay unequal: %s, so equal weight per item is not forced there' % hist,
      any(len(set(h)) > 1 for h in hist[1:]))
print('ALL PASS' if ok else 'SOME FAIL')
