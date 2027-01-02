#!/usr/bin/env python3
"""Step 300 (Maldacena session, Jan 2, 2027). Billy: "NO MORE FUCKING QUESTIONS" (do the work). An attack on the Ellis session's run
109 ("Join the records", closure/join): joined records unrolled where a ring closes only if each kind of fact is crossed as often forth
as back give the Laves net, three directions. Here the same patterns are unrolled in both ways of counting crossings.
A. Whole numbers (run 109's count, with each fact given a forth and a back): the least pattern gives run 109's shells exactly.
B. Mod 2 (the register's count: a place is a sum of facts over ZMod 2, so back is forth and twice is nothing): every pattern closes up
   into a finite world of (kinds) x 2^(rings) records, and no odd ring closes. Nothing grows: no directions.
C. The least pattern, mod 2: cubic, girth 6, diameter 5, bipartite, 192 symmetries, every directed tie alike. By the Foster census
   the only cubic symmetric graph on 32 vertices is the Dyck graph [Known]. Two kinds (three facts between them), mod 2: the cube.
D. Twins are in the pattern, not in the world: unrolled either way, each record's three facts lead to three different records, also
   for two kinds, where run 109 calls the three facts twins.
Prints OK lines; exits 1 on any failure. Deterministic."""
import itertools, sys
from collections import deque
fails = 0
def check(c, msg):
    global fails
    if not c: fails += 1; print("FAIL", msg)
PATTERNS = {"two kinds": (2, [(0, 1), (0, 1), (0, 1)]), "four kinds": (4, [(0, 1), (0, 2), (0, 3), (1, 2), (2, 3), (3, 1)]),
            "six kinds, K33": (6, [(0, 3), (0, 4), (0, 5), (1, 3), (1, 4), (1, 5), (2, 3), (2, 4), (2, 5)]),
            "six kinds, prism": (6, [(0, 1), (1, 2), (2, 0), (3, 4), (4, 5), (5, 3), (0, 3), (1, 4), (2, 5)])}
def setup(nv, E):
    adj = {v: [] for v in range(nv)}
    for i, (u, v) in enumerate(E): adj[u].append((v, i)); adj[v].append((u, i))
    seen = {0}; tree = set(); q = deque([0])
    while q:
        u = q.popleft()
        for v, i in adj[u]:
            if v not in seen: seen.add(v); tree.add(i); q.append(v)
    gens = [i for i in range(len(E)) if i not in tree]
    return adj, {e: k for k, e in enumerate(gens)}, len(gens)
def step(E, gi, node, w, e, mod2):
    v, h = node
    if e in gi:
        k = gi[e]; s = 1 if v == E[e][0] else -1
        h = list(h); h[k] = (h[k] + s) % 2 if mod2 else h[k] + s; h = tuple(h)
    return (w, h)
def unroll(nv, E, mod2, R=None):
    adj, gi, b = setup(nv, E); start = (0, (0,) * b); dist = {start: 0}; q = deque([start]); nbrs = {}
    while q:
        node = q.popleft(); nb = []
        for w, e in adj[node[0]]:
            nx = step(E, gi, node, w, e, mod2); nb.append(nx)
            if nx not in dist and (R is None or dist[node] < R): dist[nx] = dist[node] + 1; q.append(nx)
        nbrs[node] = nb
    return b, dist, nbrs
def shells(dist, upto=None):
    m = max(dist.values()) if upto is None else upto
    return [sum(1 for d in dist.values() if d == r) for r in range(m + 1)]
# A
b, d, nb = unroll(*PATTERNS["four kinds"], False, R=40)
sh = shells(d, 8); ball = sum(1 for x in d.values() if x <= 40)
check(b == 3 and sh == [1, 3, 6, 12, 24, 35, 48, 69, 86] and ball == 29590, "A four kinds")
b2, d2, _ = unroll(*PATTERNS["two kinds"], False, R=12)
check(b2 == 2 and shells(d2, 12) == [1] + [3 * r for r in range(1, 13)], "A two kinds")
print(f"OK A: whole numbers (run 109's count): the least pattern, {b} rings, gives 1, 3, 6, 12, 24, 35, 48, 69, 86 records at 0 to 8 facts and"
      f" {ball} within 40, as run 109 counts (the Laves net). Two kinds give 1, 3, 6, 9, ..., 3r: the flat net of hexagons, two directions")
# B
sizes = {}
for name, (nv, E) in PATTERNS.items():
    b, d, nbrs = unroll(nv, E, True)
    col = {}; bip = True
    for s in sorted(d, key=lambda x: d[x]):
        col.setdefault(s, d[s] % 2)
        for w in nbrs[s]:
            if w in col and col[w] == col[s]: bip = False
    sizes[name] = (len(d), b, max(d.values()), bip)
    check(len(d) == nv * 2 ** b and bip, "B " + name)
print("OK B: mod 2 (the register's count), every pattern closes into a finite world of kinds x 2^rings records, with no odd ring: "
      + "; ".join(f"{k}: {v[0]} records ({v[1]} rings), at most {v[2]} facts apart" for k, v in sizes.items()) + ". Nothing grows, so there are no directions")
# C
def as_graph(nv, E):
    b, d, nbrs = unroll(nv, E, True); nodes = sorted(d); ix = {x: i for i, x in enumerate(nodes)}
    return [[ix[w] for w in nbrs[x]] for x in nodes]
def props(G):
    n = len(G)
    def bfs(s):
        dd = [-1] * n; dd[s] = 0; q = deque([s])
        while q:
            u = q.popleft()
            for w in G[u]:
                if dd[w] < 0: dd[w] = dd[u] + 1; q.append(w)
        return dd
    diam = max(max(bfs(s)) for s in range(n)); girth = n + 1
    for s in range(n):
        dd = [-1] * n; par = [-1] * n; dd[s] = 0; q = deque([s])
        while q:
            u = q.popleft()
            for w in G[u]:
                if dd[w] < 0: dd[w] = dd[u] + 1; par[w] = u; q.append(w)
                elif par[u] != w: girth = min(girth, dd[u] + dd[w] + 1)
    order = []; seen = {0}; q = deque([0])
    while q:
        u = q.popleft(); order.append(u)
        for w in G[u]:
            if w not in seen: seen.add(w); q.append(w)
    Gs = [set(a) for a in G]; cnt = [0]; arcs = set()
    def bt(k, m, used):
        if k == n: cnt[0] += 1; arcs.add((m[0], m[G[0][0]])); return
        u = order[k]; done = [w for w in G[u] if w in m]
        cands = range(n) if not done else set.intersection(*[Gs[m[w]] for w in done])
        for c in cands:
            if c in used: continue
            if all((c in Gs[m[w]]) == (w in Gs[u]) for w in m):
                m[u] = c; used.add(c); bt(k + 1, m, used); del m[u]; used.discard(c)
    bt(0, {}, set())
    return dict(records=n, cubic=all(len(set(a)) == 3 == len(a) for a in G), diameter=diam, girth=girth, symmetries=cnt[0], every_tie_alike=len(arcs) == 3 * n)
pk = props(as_graph(*PATTERNS["four kinds"])); pt = props(as_graph(*PATTERNS["two kinds"]))
check(pk == dict(records=32, cubic=True, diameter=5, girth=6, symmetries=192, every_tie_alike=True), "C Dyck")
check(pt == dict(records=8, cubic=True, diameter=3, girth=4, symmetries=48, every_tie_alike=True), "C cube")
print(f"OK C: the least pattern mod 2: {pk}. These are the Dyck graph's numbers, and by the Foster census it is the only cubic symmetric graph"
      f" on 32 vertices [Known]: the skeleton of the Dyck map, 12 octagons on a surface of genus 3 [Known]. Two kinds mod 2: {pt}, the cube")
# D
okD = True
for name in ("two kinds", "four kinds"):
    nv, E = PATTERNS[name]
    for mod2, R in ((True, None), (False, 6)):
        b, d, nbrs = unroll(nv, E, mod2, R)
        okD &= all(len(set(nbrs[x])) == 3 for x in nbrs)
check(okD, "D")
print("OK D: unrolled either way, each record's three facts lead to three different records, for two kinds as well as four. In the two-kind"
      " pattern the three facts join the same two kinds, but in the world they are told apart by where they lead: twins only in the pattern")
print("ALL OK" if fails == 0 else f"{fails} FAILURES"); sys.exit(1 if fails else 0)
