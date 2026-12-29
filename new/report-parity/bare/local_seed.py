"""Seed actors on three meanings. Run python3 -IB local_seed.py."""
from collections import Counter
from itertools import product


def data(sizes):
    tag = tuple(i for i, size in enumerate(sizes) for _ in range(size))
    pairs = {(a, b): [z for z in range(len(tag)) if tag[z] == 3 - i - j]
             for a, i in enumerate(tag) for b, j in enumerate(tag) if i != j}
    return range(len(tag)), {0, sizes[0]}, pairs


def generated(op, seeds):
    seen = set(seeds)
    while True:
        more = {v for (a, b), v in op.items() if a in seen and b in seen} - seen
        if not more:
            return seen
        seen.update(more)


def carriers(op, states, left):
    good = set()
    for c in states:
        f = [op.get((c, a) if left else (a, c), a) for a in states]
        if all(f[z] == op[f[a], f[b]] for (a, b), z in op.items()):
            good.add(c)
    return good


def small():
    print("sizes | labelled | generated | both seed R | all R and L among seed R")
    total = Counter()
    for n in range(3, 6):
        for i in range(1, n - 1):
            for j in range(1, n - i):
                sizes = i, j, n - i - j
                states, seeds, pairs = data(sizes)
                counts = Counter()
                for values in product(*pairs.values()):
                    op = dict(zip(pairs, values))
                    counts["all"] += 1
                    if generated(op, seeds) != set(states):
                        continue
                    counts["generated"] += 1
                    r = carriers(op, states, False)
                    if seeds <= r:
                        counts["seed"] += 1
                        assert r == carriers(op, states, True) == set(states)
                        counts["full"] += 1
                total.update(counts)
                print(sizes, *(counts[k] for k in ("all", "generated", "seed", "full")))
    assert total == Counter(all=808, generated=613, seed=4, full=4)
    print("totals", *[total[k] for k in ("all", "generated", "seed", "full")])


def balanced(states, seeds, pairs):
    # Partition all 2^24 tables by their two right seed columns. These
    # determine the two maps f. Propagate each assignment by f(a*b)=f(a)*f(b).
    def extend(maps, old, todo):
        table = old.copy()
        while todo:
            cell, value = todo.pop()
            if cell in table:
                if table[cell] != value:
                    return
                continue
            assert value in pairs[cell]
            table[cell] = value
            a, b = cell
            todo.extend(((f[a], f[b]), f[value]) for f in maps)
        if len(table) == len(pairs):
            yield table
            return
        cell = next(p for p in pairs if p not in table)
        for value in pairs[cell]:
            yield from extend(maps, table, [(cell, value)])

    columns = [p for p in pairs if p[1] in seeds]
    for values in product(*(pairs[p] for p in columns)):
        assigned = dict(zip(columns, values))
        maps = [[assigned.get((a, c), a) for a in states] for c in seeds]
        yield from extend(maps, {}, list(assigned.items()))


def relabel(op, f):
    return {(f[a], f[b]): f[v] for (a, b), v in op.items()}


def six():
    states, seeds, pairs = data((2, 2, 2))
    counts = Counter()
    witnesses = []
    for op in balanced(states, seeds, pairs):
        counts["seed"] += 1
        r = carriers(op, states, False)
        assert seeds <= r
        if generated(op, seeds) != set(states):
            continue
        counts["generated"] += 1
        l = carriers(op, states, True)
        if r == set(states):
            assert l == set(states) or not l
            counts["both" if l else "only_R"] += 1
        else:
            assert r == l == {0, 1, 2, 3}
            witnesses.append(op)
    assert counts == Counter(seed=44, generated=10, both=2, only_R=2)
    print("balanced raw tables", 2**len(pairs), "both seed R", counts["seed"])
    print("generated among those", counts["generated"], "all R and L", counts["both"],
          "all R but no L", counts["only_R"], "fail both at Z", len(witnesses))

    # The seeds are 0 and 2. Ordinary answers are 1,3,5. Special Z is 4.
    expected = []
    for special in ({(0, 2)}, {(2, 0)}, {(0, 2), (2, 0)}):
        op = {p: options[0 if p in special else 1] for p, options in pairs.items()}
        expected.extend((op, relabel(op, (0, 1, 2, 3, 5, 4))))
        swap = any(relabel(op, f) == op for f in ((2, 3, 0, 1, 4, 5), (2, 3, 0, 1, 5, 4)))
        assert swap == (len(special) == 2)
        print("special orders", sorted("xy" if a == 0 else "yx" for a, b in special),
              "seed swap lifts", swap)
    assert len(witnesses) == len(expected) == 6
    assert all(op in witnesses for op in expected)


if __name__ == "__main__":
    small()
    six()
