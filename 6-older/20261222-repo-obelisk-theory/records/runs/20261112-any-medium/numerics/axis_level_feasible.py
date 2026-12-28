# tracker #181. Agent-written (alpha-trion, session e13cf057, 2026-11-12). Float check of the
# encoding only (no data). Round the axis: is there a lossless medium that sends each place's
# volume only to its own two cast cells (or only within its strip) and makes the arrival per unit
# area level? A max-flow feasibility test: source -> place (capacity = volume), place -> allowed
# cells, cell -> sink (capacity = level value x ring area). Level is feasible iff the flow = total volume.
from collections import deque
def maxflow(N, edges, s, t):
    cap = {}; adj = [[] for _ in range(N)]
    for u, v, c in edges:
        if (u, v) not in cap: adj[u].append(v); adj[v].append(u); cap[(u, v)] = 0.0; cap.setdefault((v, u), 0.0)
        cap[(u, v)] += c
    flow = 0.0
    while True:
        par = [-1] * N; par[s] = s; q = deque([s])
        while q and par[t] == -1:
            u = q.popleft()
            for v in adj[u]:
                if par[v] == -1 and cap[(u, v)] > 1e-15: par[v] = u; q.append(v)
        if par[t] == -1: return flow
        b = float("inf"); v = t
        while v != s: b = min(b, cap[(par[v], v)]); v = par[v]
        v = t
        while v != s: cap[(par[v], v)] -= b; cap[(v, par[v])] += b; v = par[v]
        flow += b
for n in (2, 4, 8, 12):
    pl = [(i, j) for i in range(n) for j in range(i + 1)]
    vol = [(1.0 if j < i else 0.5) * ((i + 0.5) / n) / n**2 for i, j in pl]
    area = [((k + 0.5) / n) / n for k in range(n)]
    V = sum(vol); A = sum(area); c = V / A
    for name, allowed in (("cast cells only", lambda i, j: {i, j}), ("whole strip", lambda i, j: set(range(j, i + 1)))):
        P = len(pl); s = 0; t = 1 + P + n
        edges = [(s, 1 + x, vol[x]) for x in range(P)]
        for x, (i, j) in enumerate(pl):
            for k in allowed(i, j): edges.append((1 + x, 1 + P + k, 1e9))
        edges += [(1 + P + k, t, c * area[k]) for k in range(n)]
        f = maxflow(t + 1, edges, s, t)
        print(f"n={n:2d} {name:15s}: level value {c:.6f}; max flow {f:.9f} of total volume {V:.9f}; level feasible: {abs(f - V) < 1e-12}")
