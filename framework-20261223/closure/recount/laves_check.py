"""Own recount for the Ellis session's run 109 (framework session, Jan 2, 2027), written from its message alone.
A pattern of kinds is a small graph: records are knots, facts are ties. The net is unrolled so that a ring closes only if it must:
each tie of the pattern that is not on a chosen spanning tree gets its own step in Z^r (r = ties - knots + 1, the independent rings),
and a knot of the net is (knot of the pattern, point of Z^r). This is the largest cover in which every ring of the pattern opens.
Counted from one knot: the shells (how many knots at each number of ties away), the shortest ring through it, and the directions r."""
from collections import deque
import itertools
def unroll(knots, ties):
    parent = {knots[0]: None}; tree = set(); order = [knots[0]]
    for k in order:
        for i, (a, b) in enumerate(ties):
            for x, y in ((a, b), (b, a)):
                if x == k and y not in parent: parent[y] = k; tree.add(i); order.append(y)
    free = [i for i in range(len(ties)) if i not in tree]; r = len(free)
    step = {i: tuple(1 if free.index(i) == j else 0 for j in range(r)) if i in free else (0,) * r for i in range(len(ties))}
    def nbrs(node):
        k, p = node
        for i, (a, b) in enumerate(ties):
            s = step[i]
            if a == k: yield (b, tuple(u + v for u, v in zip(p, s)))
            if b == k: yield (a, tuple(u - v for u, v in zip(p, s)))
    return r, nbrs
def shells(nbrs, start, depth):
    seen = {start: 0}; q = deque([start]); out = [0] * (depth + 1)
    while q:
        x = q.popleft()
        if seen[x] == depth: continue
        for y in nbrs(x):
            if y not in seen: seen[y] = seen[x] + 1; out[seen[y]] += 1; q.append(y)
    return out[1:]
def shortest_ring(nbrs, start, limit):
    best = None; dist = {start: 0}; par = {start: None}; q = deque([start])
    while q:
        x = q.popleft()
        if dist[x] > limit: break
        for y in nbrs(x):
            if y not in dist: dist[y] = dist[x] + 1; par[y] = x; q.append(y)
            elif par[x] != y:
                L = dist[x] + dist[y] + 1
                if best is None or L < best: best = L
    return best
start = lambda r: (0, (0,) * r)
patterns = {
    'two kinds, three ties between them (the flat net of hexagons)': ([0, 1], [(0, 1)] * 3),
    'four kinds, each with each other (run 109)': ([0, 1, 2, 3], list(itertools.combinations(range(4), 2))),
    'six kinds, as two threes each with each (K3,3)': (list(range(6)), [(a, b) for a in (0, 1, 2) for b in (3, 4, 5)]),
    'six kinds, as a prism': (list(range(6)), [(0, 1), (1, 2), (2, 0), (3, 4), (4, 5), (5, 3), (0, 3), (1, 4), (2, 5)]),
}
for name, (knots, ties) in patterns.items():
    r, nb = unroll(knots, ties)
    print(f'{name}: directions {r} (= ties {len(ties)} - knots {len(knots)} + 1); shells {shells(nb, start(r), 8)}; shortest ring {shortest_ring(nb, start(r), 12)}')
