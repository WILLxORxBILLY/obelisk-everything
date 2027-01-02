"""Own check for the answers to run 109's attack (a) (framework session, Jan 2, 2027).
Lincoln: the symmetry law read at a knot is strong isotropy, every shuffle of a knot's three ties extends to a symmetry, and that rules
out six kinds. Checked here for simple patterns with three ties at each knot: is the pattern vertex-transitive, and does the stabiliser of
a knot act on its three ties as all six shuffles? Every symmetry of a pattern lifts to its unrolled net (the largest cover where every
ring opens is the same for every symmetry), so a pattern that passes gives a net where every shuffle extends.
Also Finster's count: a record with d facts where each two kinds share one fact has d + 1 kinds, d(d + 1)/2 facts and d(d - 1)/2 rings."""
import itertools
def automorphisms(n, edges):
    adj = [set() for _ in range(n)]
    for a, b in edges: adj[a].add(b); adj[b].add(a)
    out = []
    def extend(m):
        k = len(m)
        if k == n: out.append(tuple(m)); return
        for v in range(n):
            if v in m: continue
            if all(((j in adj[k]) == (m[j] in adj[v])) for j in range(k)):
                extend(m + [v])
    extend([]); return out, adj
def check(name, n, edges):
    auts, adj = automorphisms(n, edges)
    orbit0 = {g[0] for g in auts}
    stab = [g for g in auts if g[0] == 0]
    star = sorted(adj[0])
    shuffles = {tuple(g[x] for x in star) for g in stab}
    r = len(edges) - n + 1
    print(f'{name}: kinds {n}, directions {r}, symmetries {len(auts)}, one orbit of knots: {len(orbit0) == n}, '
          f'shuffles of a knot\'s ties that extend: {len(shuffles)} of 6')
check('four kinds each with each (K4)', 4, list(itertools.combinations(range(4), 2)))
check('six kinds, two threes each with each (K3,3)', 6, [(a, b) for a in (0, 1, 2) for b in (3, 4, 5)])
check('six kinds, the prism', 6, [(0, 1), (1, 2), (2, 0), (3, 4), (4, 5), (5, 3), (0, 3), (1, 4), (2, 5)])
check('eight kinds, the cube', 8, [(a, a ^ (1 << i)) for a in range(8) for i in range(3) if a < a ^ (1 << i)])
pet = [(i, (i + 1) % 5) for i in range(5)] + [(5 + i, 5 + (i + 2) % 5) for i in range(5)] + [(i, 5 + i) for i in range(5)]
check('ten kinds, the Petersen pattern', 10, pet)
for d in range(1, 7):
    print(f'd = {d}: kinds {d + 1}, facts {d * (d + 1) // 2}, rings {d * (d - 1) // 2}, rings equal to d: {d * (d - 1) // 2 == d}')
