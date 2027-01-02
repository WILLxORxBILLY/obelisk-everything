"""Audit 3, own code. Follow-ups to mixed.py."""
from collections import Counter
from runs import *
def space(k):
    def Bk(u, v):
        s = 0
        for i in range(k):
            a, b, c, d = u >> 2*i & 1, u >> 2*i+1 & 1, v >> 2*i & 1, v >> 2*i+1 & 1
            s ^= (a & d) ^ (b & c)
        return s
    return Bk
print('H2. N = 16, one anchor w, silent pairs may be performed. Trace of (u,v) defined as T_u(v) (FORMULATIONS.md:8) or as T_v(u):')
Bk = space(2); nz = range(1, 16); w = 1; T = lambda a, x: x ^ a if Bk(a, x) else x
def counts(law, out, n):
    prev = Counter(); cur = Counter({m: 1 for m in nz})
    for _ in range(n):
        nx = Counter(cur)
        for u in nz:
            for v in nz:
                if law(u, v): nx[out(u, v)] += (cur[u]*cur[v] - (cur[u] if u == v else 0)) - (prev[u]*prev[v] - (prev[u] if u == v else 0))
        prev, cur = cur, nx
    return [cur[m] for m in nz]
laws = {'actor other to w': lambda u, v: Bk(w, u), 'target other to w': lambda u, v: Bk(w, v), 'both other to w': lambda u, v: Bk(w, u) & Bk(w, v), 'everything (constant 1)': lambda u, v: 1, 'positive pairs only': Bk}
for k, L in laws.items():
    a = counts(L, lambda u, v: T(u, v), 1); b = counts(L, lambda u, v: T(v, u), 1)
    print(f'  {k}: same items after one round: {a == b}' + ('' if a == b else f'\n     T_u(v): {a}\n     T_v(u): {b}'))
print('J2. A law that reads history: "a trace is not compared with its own part". Start {is, isnt}. Four keepers, four runs?')
own = {'target': lambda t: {troot(t)}, 'actor': lambda t: {aroot(t)}, 'both': leaves, 'nobody': lambda t: {t}}
for name, o in own.items():
    items = {0: (1, 0, 0), 1: (0, 1, 0)}; done = set(); sizes = [2]
    for _ in range(3):
        L = list(items.items()); new = {}
        for ta, a in L:
            for tx, x in L:
                if ta != tx and B(a, x) and (ta, tx) not in done and not (o(ta) & o(tx)):
                    done.add((ta, tx)); new[(ta, tx)] = mul(quat, a, x)
        items.update(new); sizes.append(len(items))
    print('  ', name, sizes)
print('N. Three factorizations (conversation/main.md:3445): pairs (u,v) with T_u T_v = T_a T_x, for a positive pair (a,x)')
for k in (1, 2, 3):
    Bk = space(k); N = 4 ** k; T = lambda a, x: x ^ a if Bk(a, x) else x
    nzk = range(1, N); ok = tot = 0
    import random; rr = random.Random(1); P = [(a, x) for a in nzk for x in nzk if Bk(a, x)]; P = P if len(P) < 200 else rr.sample(P, 12)
    maps = {}
    for u in nzk:
        for v in nzk:
            maps.setdefault(tuple(T(u, T(v, z)) for z in (1 << i for i in range(2*k))), []).append((u, v))
    for a, x in P:
        S = maps[tuple(T(a, T(x, z)) for z in (1 << i for i in range(2*k)))]; tot += 1; ok += sorted(S) == sorted([(a, x), (a ^ x, a), (x, a ^ x)])
    print(f'  N = {N}: exactly (a,x), (a+x,a), (x,a+x): {ok}/{tot}')
print('O. Word order and keeper together: news of part "is" in round 1 of {is, isnt}')
for order in ('a.x', 'x.a'):
    for keep in ('target', 'actor'):
        i, j = (1, 0, 0), (0, 1, 0); f = (lambda a, x: mul(quat, a, x)) if order == 'a.x' else (lambda a, x: mul(quat, x, a))
        t = [(f(i, j), 1 if keep == 'target' else 0), (f(j, i), 0 if keep == 'target' else 1)]
        print('  trace written', order, '| keeper', keep, '| news of part is:', ['-' * w[2] + 'both' for w, p in t if p == 0])
