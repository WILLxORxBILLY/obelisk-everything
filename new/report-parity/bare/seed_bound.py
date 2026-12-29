"""Closure from the two actors, then all generated quotients. No dependencies."""
from collections import Counter
from itertools import combinations, product


# A tag consists of meaning, sign, first leaf (omitted for both sides),
# and kind 0=seed, 1=direct product of seeds, 2=other product.
def fire(a, b):
    i, j = a[0], b[0]
    assert i != j
    return (3 - i - j, a[1] ^ b[1] ^ int(i == (j + 1) % 3), a[2],
            1 if a[3] == b[3] == 0 else 2)


def saturate(both):
    # Only the meanings are consulted when generating or merging. Tags
    # independently check the resulting classes after the table closes.
    words = ["x", "y"]
    meaning = [0, 1]
    edges = []
    parent = [0, 1]

    def find(i):
        while i != parent[i]:
            i = parent[i]
        return i

    def merge(x, y):
        i, j = find(x), find(y)
        if i == j:
            return False
        assert meaning[i] == meaning[j]
        parent[max(i, j)] = min(i, j)
        return True

    def close():
        while True:
            table = {}
            changed = False
            for a, b, d in edges:
                key = find(a), find(b)
                changed |= merge(table.setdefault(key, find(d)), d)
            if changed:
                continue
            for c in (0, 1):
                for left in range(1 + both):
                    def turn(a):
                        if meaning[a] == meaning[c]:
                            return a
                        return table.get((c, a) if left else (a, c))

                    for (a, b), d in table.items():
                        x = turn(d)
                        y = table.get((turn(a), turn(b)))
                        if x is not None and y is not None:
                            changed |= merge(x, y)
            if not changed:
                return table

    table = {}
    for level in range(1, 6):
        roots = sorted(set(map(find, parent)))
        add = [(a, b) for a, b in product(roots, repeat=2)
               if meaning[a] != meaning[b] and (a, b) not in table]
        if not add:
            break
        for a, b in add:
            d = len(parent)
            parent.append(d)
            meaning.append(3 - meaning[a] - meaning[b])
            words.append(f"[{words[a]},{words[b]}]")
            edges.append((a, b, d))
        table = close()
        print("layer", level, "trees", len(parent), "classes", len(set(map(find, parent))))
    else:
        raise AssertionError("incomplete table")

    tags = [(0, 0, 0, 0), (1, 0, int(not both), 0)]
    for a, b, d in edges:
        assert d == len(tags)
        tags.append(fire(tags[a], tags[b]))
    assert all(tags[i] == tags[find(i)] for i in range(len(parent)))
    assert len(roots) == len(set(tags)) == (10 if both else 16)
    print("representatives", " ".join(words[i] for i in roots))
    numbers = {r: i for i, r in enumerate(roots)}
    op = {(numbers[a], numbers[b]): numbers[d] for (a, b), d in table.items()}
    print("active cells", len(op))
    return [tags[i] for i in roots], op


def congruences(tags, op):
    # Start discrete. Each branch identifies one same-meaning pair, then
    # propagates through every common partner on either side.
    states = tuple(range(len(tags)))

    def adjoin(part, i, j):
        todo = [(i, j)]
        while todo:
            a, b = todo.pop()
            x, y = sorted((part[a], part[b]))
            if x == y:
                continue
            assert tags[x][0] == tags[y][0]
            part = tuple(x if t == y else t for t in part)
            for c in states:
                if (x, c) in op:
                    todo.extend([(op[x, c], op[y, c]), (op[c, x], op[c, y])])
        return part

    known, todo = {states}, [states]
    while todo:
        p = todo.pop()
        for x, y in combinations(sorted(set(p)), 2):
            if tags[x][0] == tags[y][0]:
                q = adjoin(p, x, y)
                if q not in known:
                    known.add(q)
                    todo.append(q)
    return known


def classify(both):
    print("Both sides" if both else "Right only")
    tags, op = saturate(both)
    states = tuple(range(len(tags)))
    assert set(op) == {(i, j) for i, j in product(states, repeat=2) if tags[i][0] != tags[j][0]}
    parts = congruences(tags, op)
    good = Counter()
    for p in parts:
        # Directly check compatibility of each partition.
        assert all(p[d] == p[op[p[a], p[b]]] for (a, b), d in op.items())

        def carries(c, left):
            f = [op.get((c, t) if left else (t, c), t) for t in states]
            return all(p[f[d]] == p[op[f[a], f[b]]] for (a, b), d in op.items())

        r = {i for i in states if carries(i, False)}
        l = {i for i in states if carries(i, True)}
        assert {0, 1} <= r and (not both or {0, 1} <= l)
        good[len(r) == len(tags), len(l) == len(tags)] += 1

        # Classify the partition by reading off the fields it retains.
        def value(m, s, h):
            return p[tags.index((m, s, h, 2))]

        sign = value(0, 0, 0) != value(0, 1, 0)
        first = not both and value(0, 0, 0) != value(0, 0, 1)
        ordinary = [value(m, s, h) for m, s, h, _ in tags]
        keys = [(m, s and sign, h and first) for m, s, h, _ in tags]
        assert all((ordinary[i] == ordinary[j]) == (keys[i] == keys[j])
                   for i, j in product(states, repeat=2))
        assert all(p[i] == ordinary[i] or p[i] not in ordinary for i in states)
        direct = [op[0, 1], op[1, 0]]
        special = [p[i] != ordinary[i] for i in direct]
        if any(special):
            assert all(p[i] != ordinary[i] for i in (0, 1))
        if all(special) and p[direct[0]] == p[direct[1]]:
            assert not sign and not first
        assert r == {i for i in states if not any(special) or tags[i][0] != 2}
        assert l == (set() if first else r)

        # Two seed comparisons, independent of the tag classification.
        z, w = direct
        matches = p[z] == p[op[0, op[0, w]]] and p[w] == p[op[1, op[1, z]]]
        assert matches == (len(r) == len(tags))
        cross = p[z] == p[op[1, op[1, w]]] and p[w] == p[op[0, op[0, z]]]
        assert cross == (len(r) == len(l) == len(tags))

    print("congruences", len(parts))
    print("by size", dict(sorted(Counter(len(set(p)) for p in parts).items())))
    print("all R and L", good[True, True], "all R alone", good[True, False],
          "neither global", good[False, False])
    assert len(parts) == (15 if both else 29) and good[False, True] == 0


if __name__ == "__main__":
    classify(False)
    classify(True)
