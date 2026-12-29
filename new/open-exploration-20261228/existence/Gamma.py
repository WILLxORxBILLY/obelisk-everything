"""Check all directed guards, closed futures, and the small graph census."""
from itertools import combinations, permutations


def graph(n, edges):
    rows = [0] * n
    for i, j in edges:
        assert i != j and not rows[i] & (1 << j)
        rows[i] |= 1 << j
        rows[j] |= 1 << i
    return tuple(rows)


def sends(g):
    """Selector.ready on every pair, then Reconstruction.turn."""
    degree = [row.bit_count() for row in g]
    leaves = sum(1 << v for v, d in enumerate(degree) if d == 1)
    menu = {}
    for j, row in enumerate(g):
        if not row & leaves:
            continue
        for i, source in enumerate(g):
            if not row & (1 << i):
                continue
            shared = source & row
            if sum(d < degree[i] and bool(shared & (1 << v))
                   for v, d in enumerate(degree)) != 1:
                continue
            h = list(g)
            for v in range(len(g)):
                if v != j and source & (1 << v):
                    h[j] ^= 1 << v
                    h[v] ^= 1 << j
            menu[i, j] = tuple(h)
    return menu


def closure(start):
    todo = [start]
    result = {}
    while todo:
        g = todo.pop()
        if g not in result:
            result[g] = sends(g)
            todo.extend(result[g].values())
    return result


def viable(table):
    keep = set(table)
    while True:
        new = {s for s in keep if keep.intersection(table[s].values())}
        if new == keep:
            return keep
        keep = new


def futures(table):
    """Refine the partition by every legal label and successor class."""
    classes = dict.fromkeys(table, 0)
    while True:
        ids = {}
        refined = {}
        for g, menu in table.items():
            signature = tuple(sorted((a, classes[h]) for a, h in menu.items()))
            refined[g] = ids.setdefault(signature, len(ids))
        if refined == classes:
            return refined
        classes = refined


def source_check():
    cycle = [(8, 48, 88, 101, 102, 90, 60), (8, 48, 80, 81, 110, 82, 60),
             (8, 56, 88, 55, 110, 90, 52)]
    for k, i in enumerate((6, 4, 5)):
        assert sends(cycle[k]) == {(i, 3): cycle[(k + 1) % 3]}
        assert not cycle[k][3] & (1 << (6, 4, 5)[(k + 1) % 3])
    print('archived selector cycle verified')


def small():
    g = (54, 13, 3, 2, 1, 1)
    h = (58, 13, 2, 3, 1, 1)
    table = closure(g)
    assert len(table) == 4 and viable(table) == {g, h}
    for s, other, end in ((g, h, (54, 57, 1, 2, 3, 3)),
                          (h, g, (58, 53, 2, 1, 3, 3))):
        assert table[s] == {(1, 0): other, (0, 1): end}
        assert not table[end]
        assert s[1] & 17 == 1 and end[1] & 17 == 17
    assert futures(table)[g] == futures(table)[h]
    print('six ports verified')


def census():
    for n, expected in enumerate(((0, 0), (0, 0), (0, 0), (0, 0),
                                  (60, 0), (1800, 360)), 1):
        edges = list(combinations(range(n), 2))
        table = {}
        for mask in range(1 << len(edges)):
            g = graph(n, (e for k, e in enumerate(edges) if mask & (1 << k)))
            table[g] = sends(g)
        assert len(table) == 1 << len(edges)
        live = viable(table)
        # First exit from a viable state, then arbitrary viable prefixes.
        exits = {g for g in live if set(table[g].values()) - live}
        mixed = exits.copy()
        while True:
            prev = {s for s in live if mixed.intersection(table[s].values())}
            if prev <= mixed:
                break
            mixed.update(prev)
        assert (len(live), len(mixed)) == expected
        if n == 6:
            pattern = [(0, 1), (0, 2), (0, 4), (0, 5), (1, 2), (1, 3)]
            orbit = {graph(n, ((p[i], p[j]) for i, j in pattern))
                     for p in permutations(range(n))}
            assert exits == mixed == orbit
        print('ports', n, 'graphs', len(table), 'viable', len(live), 'mixed', len(mixed))


def strong():
    names = 'tLsxyCBePQdabDh'
    edges = ('tL ts tx tC te tP tQ td tD th '
             'sx sy sC sB Ce CD CB Be BD Px Pd Pa Qx Qd Qb Da Db ay by bh')
    root = graph(len(names), (tuple(map(names.index, e)) for e in edges.split()))
    table = closure(root)
    # Suppress the common receiver only after checking every legal edge.
    assert all(j == 0 for menu in table.values() for i, j in menu)
    assert all(len(set(g)) == len(g) for g in table)
    moves = {g: {names[i]: h for (i, j), h in menu.items()}
             for g, menu in table.items()}
    other = moves[root]['s']
    assert root != other and viable(table) == {root, other}
    part = futures(table)
    assert len(table) == 14 and len(set(part.values())) == 8
    for live, alt, c, b in ((root, other, 'C', 'B'), (other, root, 'B', 'C')):
        assert set(moves[live]) == {'s', 'P', 'Q', c}
        assert moves[live]['s'] == alt
        p, q, lost = (moves[live][a] for a in ('P', 'Q', c))
        assert set(moves[p]) == {c, 'D'} and set(moves[q]) == {c}
        assert part[p] != part[q]
        assert set(moves[lost]) == {'P', 'Q'}
        u, v = moves[lost]['P'], moves[lost]['Q']
        assert u != v and not moves[u] and not moves[v] and part[u] == part[v]
        assert moves[p][c] == u and moves[q][c] == v
        assert moves[moves[p]['D']] == {b: v}
    print('15 ports', len(table), 'reachable', len(set(part.values())), 'future classes')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run without -O to check the assertions')
    source_check()
    small()
    census()
    strong()
