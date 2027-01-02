import itertools
from collections import deque
def cover(nv, edges, mod2=True, R=None):
    # spanning tree by BFS; non-tree edges get generators
    adj = {v: [] for v in range(nv)}
    for i, (u, v) in enumerate(edges): adj[u].append((v, i)); adj[v].append((u, i))
    seen = {0}; tree = set(); q = deque([0])
    while q:
        u = q.popleft()
        for v, i in adj[u]:
            if v not in seen: seen.add(v); tree.add(i); q.append(v)
    gens = [i for i in range(len(edges)) if i not in tree]; b = len(gens); gi = {e: k for k, e in enumerate(gens)}
    def step(node, e, fwd):
        v, h = node; u0, v0 = edges[e]
        w = v0 if v == u0 else u0
        if e in gi:
            k = gi[e]; s = 1 if (v == u0) else -1
            h = list(h); h[k] = (h[k] + s) % 2 if mod2 else h[k] + s; h = tuple(h)
        return (w, h)
    start = (0, (0,) * b); dist = {start: 0}; q = deque([start])
    while q:
        node = q.popleft()
        if R is not None and dist[node] >= R: continue
        for w, e in adj[node[0]]:
            nx = step(node, e, True)
            if nx not in dist: dist[nx] = dist[node] + 1; q.append(nx)
    return b, dist
def shells(dist):
    m = max(dist.values()); return [sum(1 for d in dist.values() if d == r) for r in range(m + 1)]
K4 = [(0,1),(0,2),(0,3),(1,2),(2,3),(3,1)]; theta = [(0,1),(0,1),(0,1)]
K33 = [(0,3),(0,4),(0,5),(1,3),(1,4),(1,5),(2,3),(2,4),(2,5)]; prism = [(0,1),(1,2),(2,0),(3,4),(4,5),(5,3),(0,3),(1,4),(2,5)]
for name, nv, E in (("theta (two kinds)", 2, theta), ("K4 (four kinds)", 4, K4), ("K33", 6, K33), ("prism", 6, prism)):
    b, d = cover(nv, E, True); print(name, "rings", b, "mod 2: knots", len(d), "shells", shells(d))
b, d = cover(4, K4, False, R=8); print("K4 whole numbers: shells to 8", shells(d))
b, d = cover(2, theta, False, R=8); print("theta whole numbers: shells to 8", shells(d))
