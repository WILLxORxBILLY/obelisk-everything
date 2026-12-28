"""Enumerate all firing histories from the 36 rows and test every exchange."""
from collections import Counter
from itertools import combinations
from math import comb
from platform import python_version

print("Python", python_version())
rows = {(r, i): set() for r in "RSTE" for i in range(9)}
# A label denotes one column. Indexed copies remain separate columns.
for i in range(9):
    rows["R", i].update({("z", i), ("b", i)})
    rows["S", i].update({("b", i), ("z", (i + 1) % 9)})
    rows["T", i].update({("b", i), ("c", i // 3)})
    rows["E", i].add(("z", i))
for triple, count in [("012", 269), ("345", 1), ("015", 17), ("234", 1), ("678", 1)]:
    for k in range(count):
        for i in map(int, triple):
            rows["E", i].add(("x" + triple, k))
cols = set.union(*rows.values())
hits = {p: {r for r, J in rows.items() if p in J} for p in cols}
assert len(cols) == 310 and all(len(I) == 3 for I in hits.values())


def histories(uncovered, chosen):
    if not uncovered:
        yield chosen
        return
    r = next(r for r in rows if r in uncovered)
    for p in sorted(rows[r]):
        if hits[p] <= uncovered:
            yield from histories(uncovered - hits[p], chosen | {p})


H = list(histories(set(rows), frozenset()))
assert len(H) == len(set(H)) == 287
for h in H:
    assert len(h) == 12 and all(len(h & J) == 1 for J in rows.values())
early = frozenset(p for p in cols if p[0] in {"z", "c"})
assert early in H and all(not (early & h) for h in H if h != early)
print(len(cols), "columns,", len(rows), "unit rows,", len(H), "feasible histories")


def connected(vertices, links):
    left = set(vertices)
    sizes = []
    while left:
        start = left.pop()
        reached = {start}
        todo = [start]
        while todo:
            for y in links[todo.pop()] & left:
                left.remove(y)
                reached.add(y)
                todo.append(y)
        sizes.append(len(reached))
    return sorted(sizes)


def is_circuit(diff):
    # Every active row of the symmetric difference has two endpoints,
    # one in each half of the trade. Connectivity forces one scalar.
    links = {p: set() for p in diff}
    for p in diff:
        for r in hits[p]:
            q, = (rows[r] & diff) - {p}
            links[p].add(q)
    return connected(diff, links) == [len(diff)]


freq = Counter()
edges = {}
for a, b in combinations(H, 2):
    change = a ^ b
    k = len(change)
    assert is_circuit(change)
    assert (k == 24) == (early in (a, b))
    freq[k] += 1
    edges[a, b] = k
assert freq == {2: comb(269, 2) + comb(17, 2), 4: 269 * 17, 24: 286}
print(len(edges), "primitive trades, costs and counts", sorted(freq.items()))
for threshold, expect in [(1, [1] * 287), (2, [1, 17, 269]),
                          (4, [1, 286]), (23, [1, 286]), (24, [287])]:
    graph = {h: set() for h in H}
    for (a, b), k in edges.items():
        if k <= threshold:
            graph[a].add(b)
            graph[b].add(a)
    sizes = connected(H, graph)
    assert sizes == expect
    print("cost at most", threshold, "component size and frequency", sorted(Counter(sizes).items()))

pool = set(H)
for h in H:
    if h != early:
        change = h ^ early
        assert {v for v in H if v ^ change in pool} == {early, h}
print("All 286 cross masks valid at precisely their two endpoints")
print("PASS")
