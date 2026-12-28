"""Exhaustive finite controls for tree sweeps and arbitrary multiplicities."""
from collections import Counter
from itertools import combinations, permutations, product
import sys

if not __debug__:
    raise RuntimeError("run with assertions enabled")


def prediction(n, support):
    # Check connectivity by saturating from 0. The multigraph excludes loops.
    if len(support) != n-1 or any(m % 2 == 0 for m in support.values()):
        return False
    reached = {0}
    for _ in range(n):
        for a, b in support:
            if a in reached or b in reached:
                reached.update((a, b))
    repeated = [x for e, m in support.items() if m > 1 for x in e]
    return len(reached) == n and len(repeated) == len(set(repeated))


def properties(n, word):
    # At phase t, a token labeled i is the trajectory that started at i.
    # Store only visible visits before each command and the final permutation.
    token = list(range(n))
    visits = [[0] * n for _ in range(n)]
    for a, b in word:
        for vertex, source in enumerate(token):
            visits[source][vertex] += 1
        token[a], token[b] = token[b], token[a]
    # token is the inverse product. The cycles have the same supports.
    todo = set(range(n))
    cycles = 0
    while todo:
        cycles += 1
        counts = [0] * n
        i = next(iter(todo))
        while i in todo:
            todo.remove(i)
            for j, k in enumerate(visits[i]):
                counts[j] += k
            i = token[i]
        if len(set(counts)) != 1:
            return (False, False)
    return (cycles == 1, True)


def exhaustive(n, limit):
    alphabet = list(combinations(range(n), 2))
    for k in range(1, limit+1):
        robust = {}
        orders = 0
        for word in product(alphabet, repeat=k):
            key = tuple(sorted(word))
            orders += 1
            cyc, eq = properties(n, word)
            old_cyc, old_eq = robust.get(key, (True, True))
            robust[key] = old_cyc and cyc, old_eq and eq
        for key, observed in robust.items():
            yes = prediction(n, Counter(key))
            assert observed == (yes, yes), (n, key, observed, yes)
        print("vertices", n, "length", k, "orders", orders, "multisets",
              len(robust), "robust", sum(c for c, _ in robust.values()))


print("Python", sys.version.split()[0])
exhaustive(4, 7)
exhaustive(5, 5)
assert all(properties(3, w) == (False, True) for w in
           permutations(combinations(range(3), 2)))
print("Three-vertex triangle: every order is uniform, no single-cycle product")
# A packet tree, two odd bundles on disjoint edges, and one four-cycle trap.
n = 294
tree = [(f, 286) for f in range(286)] + [(0, c) for c in range(287, n)]
assert prediction(n, Counter(tree)) and properties(n, tree) == (True, True)
extra = [(1, 286), (0, 287)]
word = extra + tree + extra
assert prediction(n, Counter(word)) and properties(n, word) == (True, True)
tour = [0, 286, 1, 287]
remaining = set(product(range(286), range(286,n)))
for i, u in enumerate(tour):
    remaining.remove(tuple(sorted((u, tour[(i+1)%4]))))
word = []
visits = Counter()
for i, u in enumerate(tour):
    idle = sorted(e for e in remaining if u not in e)
    remaining.difference_update(idle)
    word.extend(idle)
    word.append(tuple(sorted((u, tour[(i+1)%4]))))
assert len(set(word)) == len(word) == 2288
x = 0
for a, b in word:
    visits[x] += 1
    x = b if x == a else a if x == b else x
assert x == 0 and set(visits) == set(tour)
print("294 records: tree, length", len(tree), "and doubled matching addition, length",
      len(tree) + 4, "both single cycles")
print("Full actor set, once each. Start = end = 0. Visits", sorted(visits.items()))
# Cover every curved profile on the trapped circuit, one tick each.
tour = [v for i in range(8) for v in (i,286+i)]
remaining = set(product(range(286), range(286,n)))
for i,u in enumerate(tour):
    remaining.remove(tuple(sorted((u,tour[(i+1)%16]))))
fair = []
for i,u in enumerate(tour):
    if u < 286:
        idle = sorted(e for e in remaining if u not in e)
        remaining.difference_update(idle)
        fair.extend(idle)
    fair.append(tuple(sorted((u,tour[(i+1)%16]))))
assert len(set(fair)) == len(fair) == 2288
x = 0
visits.clear()
for a,b in fair:
    visits[x] += 1
    x = b if x==a else a if x==b else x
assert x == 0 and set(visits)==set(tour) and all(visits[i]==1 for i in range(286,294))
print("Full actor set, equal curved counts. Start = end = 0. Visits", sorted(visits.items()))
print("PASS")
