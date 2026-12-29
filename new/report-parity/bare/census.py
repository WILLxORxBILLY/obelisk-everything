"""Three meanings, arbitrary local permutations. Run python3 -IB census.py."""
from collections import Counter
from itertools import combinations, permutations, product
from math import factorial

M = range(3)
P = tuple(permutations(M))
CYCLE = (1, 2, 0)
REFLECT = (0, 2, 1)


def latin_pairs(q):
    perms = tuple(permutations(range(q)))
    squares = [a for a in product(perms, repeat=q)
               if all(len(set(col)) == q for col in zip(*a))]
    # Store both products with the lower meaning's coordinate on the row.
    pairs = [(a, b) for a, b in product(squares, repeat=2)
             if all(a[x][y] != b[x][y] for x, y in product(range(q), repeat=2))]
    print("fibre", q, "Latin squares", len(squares), "disjoint ordered pairs", len(pairs))
    return pairs


def tables(q):
    # State i*q+x has meaning i and local index x. -1 marks an inactive entry.
    for choice in product(latin_pairs(q), repeat=3):
        t = [[-1] * (3 * q) for _ in range(3 * q)]
        for (i, j), (a, b) in zip(combinations(M, 2), choice):
            base = (3 - i - j) * q
            for x, y in product(range(q), repeat=2):
                u, v = i * q + x, j * q + y
                t[u][v], t[v][u] = base + a[x][y], base + b[x][y]
        yield tuple(map(tuple, t))


def relabelings(q):
    for sigma in P:
        for local in product(permutations(range(q)), repeat=3):
            yield sigma, tuple(sigma[i] * q + local[i][x] for i in M for x in range(q))


def renamed(t, f, active):
    a = [[-1] * len(t) for _ in t]
    for x, y in active:
        a[f[x]][f[y]] = f[t[x][y]]
    return tuple(map(tuple, a))


def closure(t, x, y):
    seen = {x, y}
    while True:
        new = {t[i][j] for i in seen for j in seen if t[i][j] >= 0} - seen
        if not new:
            return seen
        seen.update(new)


def then(f, g):
    return tuple(g[i] for i in f)


def splits(aut, identity):
    # A compatible choice of lifts for a rotation and a reflection.
    for a in aut[CYCLE]:
        aa = then(a, a)
        if then(aa, a) == identity:
            for b in aut[REFLECT]:
                if then(b, b) == identity and then(then(b, a), b) == aa:
                    return True
    return False


def turn_data(t, active, left):
    orders, squares = Counter(), [set() for _ in t]
    bad = carriers = wrong_reverse = 0
    for c in range(len(t)):
        f = tuple(x if t[x][c] < 0 else t[c][x] if left else t[x][c]
                  for x in range(len(t)))
        assert sorted(f) == list(range(len(t)))
        misses = sum(f[t[x][y]] != t[f[x]][f[y]] for x, y in active)
        bad += misses
        carriers += (misses == 0)
        ff = then(f, f)
        for x, y in active:
            if y == c:
                z, period = f[x], 1
                while z != x:
                    z, period = f[z], period + 1
                orders[period] += 1
                squares[x].add(ff[x])
            if t[t[x][y]][c] >= 0:
                wrong_reverse += ff[t[x][y]] != t[y][x]
    return bad, carriers, dict(sorted(orders.items())), sorted({len(z) for z in squares}), wrong_reverse


def model(q, slope, delta=0):
    def entry(x, y):
        i, a = divmod(x, q)
        j, b = divmod(y, q)
        if i == j:
            return -1
        k = 3 - i - j
        e = (1 if j == (i + 1) % 3 else -1) if q == 3 else int(j != (i + 1) % 3)
        return k * q + (slope * (a + b) + delta * k + e) % q
    return tuple(tuple(entry(x, y) for y in range(3 * q)) for x in range(3 * q))


def census(q):
    states = tuple(range(3 * q))
    active = [(x, y) for x in states for y in states if x // q != y // q]
    group = list(relabelings(q))
    todo = set(tables(q))
    total = len(todo)
    assert total == {2: 8, 3: 13824}[q]
    print("labelled", total, "renamings", len(group))
    examples = {"binary": model(2, 1)} if q == 2 else {
        "plus": model(3, 1), "minus0": model(3, -1),
        "minus1": model(3, -1, 1), "minus2": model(3, -1, 2)}
    classes, labelled = Counter(), Counter()
    results = {}
    while todo:
        t = next(iter(todo))
        orbit = set()
        aut = {sigma: [] for sigma in P}
        for sigma, f in group:
            w = renamed(t, f, active)
            orbit.add(w)
            if w == t:
                aut[sigma].append(f)
        assert orbit <= todo
        todo.difference_update(orbit)
        size = len(orbit)
        autos = [f for fs in aut.values() for f in fs]
        assert size * len(autos) == factorial(3) * factorial(q)**3
        lifts = sum(bool(fs) for fs in aut.values())
        classes[lifts] += 1
        labelled[lifts] += size
        # These properties survive all local and global renamings.
        assert all(closure(t, x, y) == set(states) for x, y in active)
        r = turn_data(t, active, False)
        l = turn_data(t, active, True)
        if q == 3:
            assert r[1] == l[1] == 0
        if lifts != 6:
            continue
        name, = [k for k, w in examples.items() if w in orbit]
        assert name not in results
        back = sum(t[y][t[x][y]] == x for x, y in active)
        pair_orbit = len({(f[0], f[q]) for f in autos})
        results[name] = (size, len(autos), splits(aut, states), pair_orbit == len(active),
                         back, r, l)
    assert set(results) == set(examples)
    print("lifted subgroup sizes -> (classes, labelled)",
          {n: (classes[n], labelled[n]) for n in sorted(classes)})
    print("all active starts generate all states, checked classes", sum(classes.values()))
    if q == 3:
        print("no carrying actor on either side across all", total, "tables")
    print("round tests", len(active), "carry tests", len(active) * len(states),
          "reversal tests", len(active) * 2 * q)
    for name in examples:
        size, g, split, transitive, back, r, l = results[name]
        print(name, "labelled", size, "automorphisms", g, "split", split,
              "transitive on active pairs", transitive, "round successes", back)
        for side, (bad, count, periods, widths, wrong) in zip("RL", (r, l)):
            print(" ", side, "carry failures", bad, "carriers", count,
                  "active periods", periods, "distinct doubles per state", widths,
                  "reversal failures", wrong)
    if q == 2:
        print()


if __name__ == "__main__":
    census(2)
    census(3)
