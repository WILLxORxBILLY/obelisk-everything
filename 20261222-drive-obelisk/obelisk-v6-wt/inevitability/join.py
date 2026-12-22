"""Direct test of the 12 unit counters. Python 3.9+, no libraries required."""
from fractions import Fraction
from itertools import product, combinations
from pathlib import Path
import json
from switch import Graph, coloring

DATA = json.loads(Path(__file__).with_name('counters.json').read_text())


def compile_record(omit):
    packets = {k: p for k, p in DATA['packets'].items() if k != omit}
    rows = [tuple(k for k, p in packets.items() if a in p['hits'])
            for a in DATA['counters']]
    g = Graph()
    f, t, spare = g.triangle()
    vids = {k: g.vertex(spare) for k in packets}

    def add(i, j):
        if j not in g.adj[i]:
            g.edge(i, j)
    for row in rows:
        if len(row) == 1:
            add(f, vids[row[0]])
        elif len(row) == 2:
            add(vids[row[0]], vids[row[1]])
        else:
            raise ValueError("This direct construction needs one or two choices per counter")
    n, m = g.check()
    print(f"Removed {omit or 'nothing'} | graph {n} vertices, {m} edges")
    histories = set()
    for values in product((0, 1), repeat=len(packets)):
        trial = dict(zip(packets, values))
        valid = all(sum(trial[k] for k in row) == 1 for row in rows)
        pins = [(f, 0), (t, 1), (spare, 2)] + [(vids[k], v) for k, v in trial.items()]
        assert (coloring(g, pins) is not None) == valid
        if valid:
            active = tuple(k for k, v in trial.items() if v)
            early = sum(packets[k]['early'] for k in active)
            u = Fraction(early, 6)
            assert len(active) == 4 and (early == 4) == (trial['b0'] == 0)
            print(f"  {active}  early {early}, 12u^2 = {12*u*u}, b0 = {trial['b0']}")
            histories.add(active)
    rel = {(i, j) for i, j in product(range(3), repeat=2)
           if coloring(g, [(f, i), (vids['b0'], j)]) is not None}
    all_pairs = set(product(range(3), repeat=2))
    equal = {(i, i) for i in range(3)}
    assert rel == (all_pairs if omit is None else equal)
    print(f"  {len(rel)}/9 port pairs, shortest connected replacement has {shortest[frozenset(rel)]} edges")
    return histories


def minima():
    # Exhaust all connected simple graphs on n<=6, with <=5 edges.
    # Connectedness forces n<=6 in this range. The two ports are 0 and 1.
    best = {}
    tested = 0
    for n in range(2, 7):
        for m in range(n-1, 6):
            for edges in combinations(combinations(range(n), 2), m):
                g = Graph()
                for _ in range(n):
                    g.vertex()
                for x, y in edges:
                    g.edge(x, y)
                reached = {0}
                for _ in range(n):
                    reached |= set().union(*(g.adj[v] for v in reached))
                if len(reached) != n:
                    continue
                tested += 1
                # Equal and unequal are the two orbits under color permutations.
                ok = [coloring(g, [(0, 0), (1, j)]) is not None for j in (0, 1)]
                rel = frozenset((i, j) for i, j in product(range(3), repeat=2) if ok[i != j])
                best[rel] = min(m, best.get(rel, 6))
    print(f"{tested} connected labeled graphs through 5 edges")
    assert {len(r): m for r, m in best.items()} == {6: 1, 9: 2, 3: 5}
    return best


if __name__ == '__main__':
    shortest = minima()
    a = compile_record(None)
    b = compile_record('x0')
    assert len(a) == 2 and len(b) == 1 and b < a
    print("All histories, projections and minimum counts agree.")
