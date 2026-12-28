"""Finite checks for ANONYMOUS.md. Run with python3 -IB Anonymous.py."""
from collections import Counter, deque
from itertools import combinations, permutations

SITES = tuple(range(6))
EDGES = tuple(combinations(SITES, 2))
STATES = tuple(permutations(SITES, 2))
INDEX = {x: n for n, x in enumerate(STATES)}
PERMS = tuple(permutations(SITES))


def active(x, y):
    return len(set(x) & set(y)) == 1


def internal(sites):
    return len({i // 3 for i in sites}) == 1


def turn(x, c, twist=True):
    """Concatenate at the common vertex, counting both input reversals."""
    if not active(x, c):
        return x
    j, = set(x) & set(c)
    i = x[0] if x[1] == j else x[1]
    k = c[1] if c[0] == j else c[0]
    flip = (x[1] != j) ^ (c[0] != j) ^ (twist and internal((i, j, k)))
    return (k, i) if flip else (i, k)


def relabel(p, x):
    return p[x[0]], p[x[1]]


def odd(p):
    return sum(p[i] > p[j] for i, j in EDGES) % 2


def action(c, twist=True):
    return tuple(INDEX[turn(x, c, twist)] for x in STATES)


def then(u, v):
    return tuple(v[i] for i in u)


def closure(generators):
    identity = tuple(range(len(STATES)))
    seen = {identity}
    queue = deque([identity])
    while queue:
        g = queue.popleft()
        for c in generators:
            h = then(g, c)
            if h not in seen:
                queue.append(h)
                seen.add(h)
    return seen


def check_table():
    pairs = [(x, y) for x in STATES for y in STATES if active(x, y)]
    assert len(pairs) == 480
    for x, y in pairs:
        z = turn(x, y)
        assert turn(y, x) == z[::-1]
        assert turn(y, z) == x and turn(z, x) == y
    failures = []
    for c in STATES:
        for x in STATES:
            y = turn(x, c)
            assert turn(y, c[::-1]) == x
            assert turn(y, c) == (x[::-1] if active(x, c) else x)
        failures.append(sum(turn(turn(x, y), c) != turn(turn(x, c), turn(y, c))
                            for x, y in pairs))
    assert all(n == (144 if internal(c) else 96) for n, c in zip(failures, STATES))
    x, y, c = (3, 0), (0, 1), (1, 2)
    assert turn(turn(x, y), c) == (3, 2)
    assert turn(turn(x, c), turn(y, c)) == (2, 3)
    print("480 active pairs pass reversal and both returns. All 30 turns have order four.")
    print("Transport failures per actor (failures, number of actors)", sorted(Counter(failures).items()))

    def bad(path):
        i, j, k, l = path
        a, b, c = (i, j), (j, k), (k, l)
        return turn(turn(a, b), c) != turn(a, turn(b, c))

    paths = tuple(permutations(SITES, 4))
    failed = {path for path in paths if bad(path)}
    assert len(failed) == 144
    for path in paths:
        assert (path in failed) == (sum(i < 3 for i in path) in (1, 3))
    # Any lift must preserve the failed paths, since a lift preserves both products.
    candidates = {p for p in PERMS if all(tuple(p[i] for i in t) in failed for t in failed)}
    assert len(candidates) == 72
    for p in candidates:
        assert all(relabel(p, turn(x, c)) == turn(relabel(p, x), relabel(p, c))
                   for x, c in pairs)
    orbits = {frozenset(tuple(sorted(relabel(p, e))) for p in candidates) for e in EDGES}
    assert sorted(map(len, orbits)) == [6, 9]
    print("144 of 360 paths fail. Exactly 72 site permutations lift. Edge orbits have sizes 6 and 9.")
    return candidates


def check_observations(lifts):
    def view(x):
        return x[0]

    for x in STATES:
        i, j = x
        children = Counter(turn(x, c) for c in STATES)
        assert children == Counter({x: 14, **{y: 1 for y in STATES if active(x, y)}})
        counts = Counter(view(turn(x, c)) for c in STATES)
        assert counts == Counter({k: 18 if k == i else 4 if k == j else 2 for k in SITES})
    print("Each anonymous row has 14 self-loops and all 16 signed neighbours once.")
    print("Each first-endpoint histogram has multiplicities 18, 4, 2, 2, 2, 2.")
    # One additional actor, selected after the current observation.
    def transcript(x):
        i = view(x)
        return i, view(turn(x, ((i + 3) % 6, i)))

    assert len({transcript(x) for x in STATES}) == 30
    assert all(len({(view(x), view(turn(x, c))) for x in STATES}) < 30 for c in STATES)
    print("One adaptive turn identifies all 30 readings. No fixed single turn does.")

    columns = {tuple(view(turn(x, c)) for x in STATES) for c in STATES}
    assert len(columns) == 30
    matching = set()
    for p in PERMS:
        assert all(view(relabel(p, x)) == p[view(x)] for x in STATES)
        left = {tuple(p[v] for v in col) for col in columns}
        right = {tuple(view(turn(relabel(p, x), c)) for x in STATES) for c in STATES}
        if left == right:
            matching.add(p)
    assert matching == lifts
    print("A common one-turn column relabeling works for exactly the same 72 site permutations.")


def check_group():
    crossing = closure([action(c) for c in STATES if not internal(c)])
    assert len(crossing) == 11520
    assert all(action(c, False) in crossing for c in STATES)
    pure = {p for p in PERMS if tuple(INDEX[relabel(p, x)] for x in STATES) in crossing}
    assert pure == {p for p in PERMS if not odd(p)}
    print("Crossing subgroup size 11520. It contains every untwisted turn and all 360 pure even relabelings.")

    masks = set()
    for c in STATES:
        p = tuple(c[1] if i == c[0] else c[0] if i == c[1] else i for i in SITES)
        flips = 0
        for x in EDGES:
            direct = relabel(p, x)
            assert turn(x, c) in (direct, direct[::-1])
            flips += turn(x, c) != direct
        assert flips % 2 == odd(p)
        # Undo the site motion and the ordinary sign with an untwisted inverse.
        diff = then(action(c), action(c[::-1], False))
        mask = set()
        for x, n in zip(STATES, diff):
            assert STATES[n] in (x, x[::-1])
            if STATES[n] != x:
                mask.add(tuple(sorted(x)))
        if internal(c):
            assert len(mask) == 2 and active(*mask)
            masks.add(frozenset(mask))
        else:
            assert not mask
    generators = {sum(1 << EDGES.index(tuple(sorted(relabel(p, e)))) for e in m)
                  for p in pure for m in masks}
    assert len(generators) == 60
    span = {0}
    for g in generators:
        span |= {s ^ g for s in span}
    assert span == {m for m in range(1 << 15) if bin(m).count("1") % 2 == 0}
    print("All generators satisfy parity. Pure even conjugates give 60 adjacent pairs spanning 16384 masks.")
    print("Word group order from mask kernel and site projection", len(span) * len(PERMS))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions required")
    check_observations(check_table())
    check_group()
    print("PASS")
