"""Exact Obelisk controls, including the minimum number of interior points."""
import json
from collections import Counter
from fractions import Fraction as Q
from itertools import product, combinations, permutations
from random import Random
from records import reconstruct, corners, matches
from solver.fold import solve
from repair import unilateral, residual

a, b = Q(1,2), Q(3,4)
A, B, C = corners(a, b)
I = b, a


def exhaust_profiles():
    rows = list(combinations("abcde", 3))
    depths = [(a,b), (b,Q(1)), (a,Q(1)), (Q(1,8),Q(1,4))]
    rng = Random(2031)
    cases = 0
    for _ in range(500):
        data = [(*rng.choice(depths), *rng.choice(rows)) for _ in range(rng.randint(1, 6))]
        names = sorted(set().union(*(set(row[2:]) for row in data)))
        # Exhaust triples of actual coordinates per name, with no bit equations.
        possible = {x: next(corners(q, r) for q,r,*t in data if x in t) for x in names}
        valid = []
        for tup in product(*(possible[x] for x in names)):
            assignment = dict(zip(names, tup))
            if all(matches(q,r,[assignment[x] for x in t]) for q,r,*t in data):
                valid.append(assignment)
        ans = reconstruct(data)
        assert len(valid) == ans["count"]
        if valid:
            expected = {tuple(x for x in names if all(m[x] == m[y] for m in valid)) for y in names}
            assert expected == set(map(tuple, ans["forced_classes"]))
            cases += 1
    print("Independent checks of 500 mixed-seed inputs | feasible", cases)


def cubic(step):
    edges = [(i,(i+1)%5) for i in range(5)] + [(5+i,5+(i+step)%5) for i in range(5)]
    edges += [(i,5+i) for i in range(5)]
    return [tuple(i for i,e in enumerate(edges) if v in e) for v in range(10)]


def run(step):
    rows = cubic(step)
    # A cell name occurs in two triples. A rare radial endpoint and a rare
    # vertical endpoint each select a perfect matching.
    matchings = [set(m) for m in combinations(range(15),5)
                 if all(len(set(row).intersection(m)) == 1 for row in rows)]
    for first in matchings:
        other = unilateral(rows, first)
        assert (other is not None) == any(not first & v for v in matchings)
        if other is not None:
            assert other in matchings and not first & other
        if step == 2:
            graph = residual(rows, first)
            assert all(len(g) == 2 for g in graph.values())
            remain, components = set(graph), []
            while remain:
                todo = [remain.pop()]
                n = 0
                while todo:
                    n += 1
                    new = graph[todo.pop()] & remain
                    remain -= new
                    todo.extend(new)
                components.append(n)
            assert components == [5, 5]
    histogram, locations = Counter(), Counter()
    for r,v in product(matchings,repeat=2):
        points = [(b if i in r else a, a if i in v else b) for i in range(15)]
        assert all(matches(a,b,[points[j] for j in t],False) for t in rows)
        inner = {i for i, (x,y) in enumerate(points) if x>y}
        assert inner == r & v
        assert all(points[i]==I for i in inner)
        histogram[len(inner)] += 1
        if len(inner)==1:
            locations.update(inner)
    assert solve(15, rows).count == histogram[0]
    assert reconstruct([(a,b,*map(str,t)) for t in rows])["count"] == histogram[0]
    if step==2:
        assert min(histogram)==1 and all(locations[i]==2 for i in range(15))
        assert histogram=={1:30,5:6}
    else:
        assert histogram[0]==30
    print(["", "Prism", "Petersen"][step], "| matchings",len(matchings),
          "| relaxed assignments",sum(histogram.values()),
          "| interior-count histogram",dict(sorted(histogram.items())))
    if step==2:
        print("  each fixed cover leaves two five-cycles")
        print("  one interior point, by individual location", [locations[i] for i in range(15)])


def main():
    square=(A,B,C,I)
    relaxed = [t for t in product(square,repeat=3) if matches(a,b,t,False)]
    cells = [t for t in relaxed if matches(a,b,t)]
    assert set(cells) == set(permutations((A,B,C)))
    assert set(relaxed) == set(cells) | set(permutations((C,C,I)))
    print("One row, 64 ordered triples | same record",len(relaxed),"| all cells",len(cells))
    assert (C[1],1-C[0])==(Q(3,4),Q(1,2))
    assert (I[1],1-I[0])==(Q(1,2),Q(1,4))
    run(1)
    run(2)
    exhaust_profiles()
    print("All endpoint and interior controls passed.")


if __name__ == "__main__":
    main()
