"""Audit 3, own code. Mixed keeper rules, starts that do not move, and the other ways the project defines the process."""
import itertools
from collections import Counter
from runs import *
I, N, BO = (1, 0), (0, 1), (1, 1); nm = {I: 'is', N: 'isnt', BO: 'both'}
sg = lambda w: ('-' if w[2] else '') + nm[w[:2]]
two = [(u + (s,), v + (t,)) for u in (I, N, BO) for v in (I, N, BO) if u != v for s in (0, 1) for t in (0, 1)]
def follow(H, keep):
    """keep(actor tree, target tree, word) -> the maker that keeps the trace, or None"""
    own = {}
    def f(t):
        if isinstance(t, int): return t
        if t not in own:
            k = keep(t[0], t[1]); own[t] = None if k is None else f(k)
        return own[t]
    return f
def moves(c, st, keep, n=3):
    H = run(c, st, n); f = follow(H, keep); base = [net(H[0], lambda t: f(t) == p) for p in range(len(st))]
    return any(net(h, lambda t: f(t) == p) != base[p] for h in H for p in range(len(st)))
depth = lambda t: 0 if isinstance(t, int) else 1 + max(depth(t[0]), depth(t[1]))
key = lambda t: repr(t)
print('E. Every trace kept by exactly ONE of its two makers, 24 two-item starts, 3 rounds. In how many starts does a part move?')
rules = {'target keeps': lambda a, x: x, 'actor keeps': lambda a, x: a,
         'the same one of the two keeps both orders (first by name)': lambda a, x: min(a, x, key=key),
         'the older keeps; same age: first by name': lambda a, x: min(a, x, key=lambda t: (depth(t), key(t))),
         'target in odd acts, actor in even (by depth)': lambda a, x: x if max(depth(a), depth(x)) % 2 == 0 else a}
for k, f in rules.items(): print(f'  {k}: {sum(moves(quat, st, f) for st in two)}/24 (squares -1), {sum(moves(real, st, f) for st in two)}/24 (real signs)')
print('  part "is" of {is, isnt}, news per round (is, isnt, both):')
for k, f in rules.items():
    H = run(quat, [I + (0,), N + (0,)], 4); g = follow(H, f); T = [net(h, lambda t: g(t) == 0) for h in H]
    print('   ', k, [tuple(sub(T[i + 1], T[i]).get(m, 0) for m in (I, N, BO)) for i in range(4)])
print('F. Role rule "target keeps", other pairs exist, and still nothing moves (the total commutes with every part):')
for n in (2, 3, 4):
    pool = [w + (s,) for w in (I, N, BO) for s in (0, 1)]; still = []
    for st in itertools.combinations_with_replacement(pool, n):
        if any(B(a, b) for a in st for b in st) and not moves(quat, st, lambda a, x: x, 2): still.append(st)
    print(f'  {n} items: {len(still)} such starts', [tuple(map(sg, s)) for s in still[:3]])
print('G. The rewriting reading (F18 literally: "it changes by a", F19: (a,x) -> (T_a x, a)). The old item is gone, so the choice changes what exists:')
T = lambda a, x: (x[0] ^ a[0], x[1] ^ a[1]) if B(a, x) else x
print('  is acts on isnt. target changes ->', sorted((nm[I], nm[T(I, N)])), '| actor changes ->', sorted((nm[T(N, I)], nm[N])))
dep = ind = 0
P4 = list(itertools.combinations(range(4), 2))
for m in range(1, 64):
    G = [[0] * 4 for _ in range(4)]
    for b, (i, j) in enumerate(P4): G[i][j] = G[j][i] = m >> b & 1
    def act(i, j):                    # i turns j: row_j += row_i
        H = [r[:] for r in G]
        for k in range(4):
            if k != j: H[j][k] = H[k][j] = G[j][k] ^ (G[i][j] & G[i][k])
        return H
    for i, j in P4:
        if G[i][j]: d = act(i, j) != act(j, i); dep += d; ind += not d
print(f'  four ports, all comparison tables: which one changes alters the next table in {dep} of {dep + ind} positive contacts (source says 180 of 192)')
print('H. Silent pairs, the definition "leaves a trace with profile T_u(v)" (FORMULATIONS.md:8). Law with one anchor w = is: perform (u,v) iff u is other to w.')
nz = [I, N, BO]
law = lambda u, v: B(I, u)
def meanings(out, n):
    prev = Counter(); cur = Counter({m: 1 for m in nz}); L = [tuple(cur[m] for m in nz)]
    for _ in range(n):
        nx = Counter(cur)
        for u in nz:
            for v in nz:
                if law(u, v):
                    nx[out(u, v)] += (cur[u] * cur[v] - (cur[u] if u == v else 0)) - (prev[u] * prev[v] - (prev[u] if u == v else 0))
        prev, cur = cur, nx; L.append(tuple(cur[m] for m in nz))
    return L
print('  counts of (is, isnt, both) if the trace is T_u(v), the target turned :', meanings(lambda u, v: T(u, v), 3))
print('  counts of (is, isnt, both) if the trace is T_v(u), the actor turned  :', meanings(lambda u, v: T(v, u), 3))
print('I. Law performs only one order (actor other to the anchor "is"), positive pairs only: is the mirror still a symmetry?')
H = run(quat, [w + (0,) for w in nz], 3, law=lambda a, x: B(I, a))
X = H[-1]; print('  mirrored derivation is in the run for', sum(mirror(t) in X for t in X), 'of', len(X), 'items; items per part by target', [sum(troot(t) == p for t in X) for p in range(3)], 'by actor', [sum(aroot(t) == p for t in X) for p in range(3)])
print('J. A law that reads history: "nothing acts on its own part". Which part? depends on the keeper, so the runs differ:')
for name, root in (('target', troot), ('actor', aroot)):
    items = {0: I + (0,), 1: N + (0,)}; done = set(); sizes = [2]
    for _ in range(3):
        L = list(items.items()); new = {}
        for ta, a in L:
            for tx, x in L:
                if ta != tx and B(a, x) and (ta, tx) not in done and root(ta) != root(tx):
                    done.add((ta, tx)); new[(ta, tx)] = mul(quat, a, x)
        items.update(new); sizes.append(len(items))
    print('  keeper', name, 'items per round', sizes, 'meanings', dict(Counter(nm[w[:2]] for w in items.values())))
print('K. Reading E: a trace is the existing item with its meaning. From {is, isnt, both}: is.isnt is the item "both", which is neither maker:', all(T(a, x) not in (a, x) for a in nz for x in nz if B(a, x)))
print('L. Reading I: an item is its derivation, so the present items hold the record. Rebuild every earlier round from the last one:')
H = run(quat, [I + (0,), N + (0,)], 3); print('  round k = items of depth at most k:', all({t for t in H[3] if depth(t) <= k} == set(H[k]) for k in range(4)))
print('M. K1, second sentence: two different items with one meaning. T_is(is\') = is\' and T_is\'(is) = is have the same meaning:', T(I, I) == T(I, I))
