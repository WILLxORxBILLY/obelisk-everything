import sys; sys.argv=['x']
exec(open('covers.py').read().split("K4 = [")[0])
from collections import deque
K4 = [(0,1),(0,2),(0,3),(1,2),(2,3),(3,1)]; theta = [(0,1),(0,1),(0,1)]
def graph(nv, E):
    b, d = cover(nv, E, True); nodes = sorted(d); idx = {n: i for i, n in enumerate(nodes)}
    adj = {v: [] for v in range(nv)}
    for i, (u, v) in enumerate(E): adj[u].append((v, i)); adj[v].append((u, i))
    # rebuild edges of the cover with the same step rule
    src = open('covers.py').read()
    G = [set() for _ in nodes]
    # recompute step: reuse cover internals by re-running BFS with an edge log
    import types
    return nodes, idx
def cover_graph(nv, E):
    adj = {v: [] for v in range(nv)}
    for i, (u, v) in enumerate(E): adj[u].append((v, i)); adj[v].append((u, i))
    seen = {0}; tree = set(); q = deque([0])
    while q:
        u = q.popleft()
        for v, i in adj[u]:
            if v not in seen: seen.add(v); tree.add(i); q.append(v)
    gens = [i for i in range(len(E)) if i not in tree]; gi = {e: k for k, e in enumerate(gens)}; b = len(gens)
    nodes = [(v, h) for v in range(nv) for h in itertools.product((0, 1), repeat=b)]; ix = {n: i for i, n in enumerate(nodes)}
    G = [[] for _ in nodes]
    for (v, h) in nodes:
        for w, e in adj[v]:
            hh = list(h)
            if e in gi: hh[gi[e]] ^= 1
            G[ix[(v, h)]].append(ix[(w, tuple(hh))])
    return G
def props(G):
    n = len(G); deg = {len(a) for a in G}; simple = all(len(set(a)) == len(a) for a in G)
    def bfs(s):
        d = [-1] * n; d[s] = 0; q = deque([s])
        while q:
            u = q.popleft()
            for w in G[u]:
                if d[w] < 0: d[w] = d[u] + 1; q.append(w)
        return d
    diam = max(max(bfs(s)) for s in range(n))
    girth = 10 ** 9
    for s in range(n):
        d = [-1] * n; par = [-1] * n; d[s] = 0; q = deque([s])
        while q:
            u = q.popleft()
            for w in G[u]:
                if d[w] < 0: d[w] = d[u] + 1; par[w] = u; q.append(w)
                elif par[u] != w: girth = min(girth, d[u] + d[w] + 1)
    col = [-1] * n; col[0] = 0; bip = True; q = deque([0])
    while q:
        u = q.popleft()
        for w in G[u]:
            if col[w] < 0: col[w] = 1 - col[u]; q.append(w)
            elif col[w] == col[u]: bip = False
    # automorphisms: map vertex 0 to t, its ordered neighbours to a permutation of t's, extend by BFS (cubic, connected)
    def extend(t, perm):
        m = {0: t}; inv = {t: 0}; q = deque([0]); first = True
        while q:
            u = q.popleft(); mu = m[u]
            nb = G[u]; tb = G[mu]
            if first:
                pairs = list(zip(nb, [tb[p] for p in perm])); first = False
            else:
                # neighbours of u must map onto neighbours of m[u]; decided by already-mapped ones plus consistency: try all assignments
                return None
        return m
    # simpler: count automorphisms by backtracking over a vertex order
    order = []; seen = set(); q = deque([0]); seen.add(0)
    while q:
        u = q.popleft(); order.append(u)
        for w in G[u]:
            if w not in seen: seen.add(w); q.append(w)
    Gs = [set(a) for a in G]; count = 0; arcs = set()
    def bt(k, m, used):
        nonlocal count
        if k == n:
            count += 1; arcs.add((m[0], m[G[0][0]])); return
        u = order[k]
        cands = range(n) if k == 0 else set.intersection(*[Gs[m[w]] for w in G[u] if w in m]) if any(w in m for w in G[u]) else range(n)
        for c in cands:
            if c in used: continue
            if all((m[w] in Gs[c]) == True for w in G[u] if w in m) and all(((c in Gs[m[w]]) == (w in Gs[u])) for w in m):
                m[u] = c; used.add(c); bt(k + 1, m, used); del m[u]; used.discard(c)
    bt(0, {}, set())
    return dict(n=n, degree=deg, simple=simple, diameter=diam, girth=girth, bipartite=bip, automorphisms=count, arc_transitive=(len(arcs) == 3 * n))
print("theta mod 2:", props(cover_graph(2, theta)))
print("K4 mod 2:", props(cover_graph(4, K4)))
