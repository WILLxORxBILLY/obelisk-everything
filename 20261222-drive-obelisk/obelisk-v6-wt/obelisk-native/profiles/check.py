"""Exact endpoint-profile checks. Python 3.9+ standard library.

Run python3 -B check.py > check.log. No generated input is required.
"""
from collections import Counter, defaultdict, deque
from itertools import combinations, combinations_with_replacement, product


def compositions(total, bins):
    if bins == 1:
        yield (total,)
        return
    for first in range(total + 1):
        for tail in compositions(total - first, bins - 1):
            yield (first,) + tail


def tables(n, k):
    """Ground truth ignores paths and cuts. Enumerate unordered cell multisets."""
    cells = list(combinations_with_replacement(range(n), 2))
    result = defaultdict(list)
    for table in combinations_with_replacement(cells, k):
        r = tuple(sum(i == a for i, j in table) for a in range(n))
        c = tuple(sum(j == a for i, j in table) for a in range(n))
        result[r, c].append(table)
    return result


def network(r, c):
    """Return the chain flows, positive arcs, and possible cell paths."""
    n, stock = len(r), 0
    h, arcs = [], {}
    for j in range(n):
        stock += r[j] - c[j]
        if stock < 0:
            return None
        h.append(stock)
        if r[j]:
            arcs[-1, j] = r[j]
        if c[j]:
            arcs[j, n] = c[j]
        if stock:
            arcs[j, j + 1] = stock
    if stock:
        return None
    paths = {}
    for i, j in combinations_with_replacement(range(n), 2):
        edges = [(-1, i)] + [(p, p + 1) for p in range(i, j)] + [(j, n)]
        if all(e in arcs for e in edges):
            paths[i, j] = frozenset(e for e in edges if arcs[e] == 1)
    return h, arcs, paths


def flow_witnesses(n, arcs):
    """Integer augmenting paths. Return selected paths and the outgoing min cut."""
    src, dst = -1, n
    cap = {e: 1 if f == 1 else len(arcs) + 1 for e, f in arcs.items()}
    residual = Counter(cap)
    neighbors = defaultdict(list)
    for u, v in arcs:
        neighbors[u].append(v)
        neighbors[v].append(u)
    while True:
        via = {src: None}
        queue = deque([src])
        while queue:
            u = queue.popleft()
            for v in neighbors[u]:
                if residual[u, v] and v not in via:
                    via[v] = u
                    queue.append(v)
        if dst not in via:
            break
        v = dst
        while v != src:
            u = via[v]
            residual[u, v] -= 1
            residual[v, u] += 1
            v = u
    cut = {e for e in arcs if e[0] in via and e[1] not in via}
    assert all(arcs[e] == 1 for e in cut)
    remaining = Counter({e: cap[e] - residual[e] for e in arcs})
    chosen = []
    for _ in range(len(cut)):
        route = [src]
        while route[-1] != dst:
            u = route[-1]
            v = next(v for v in neighbors[u] if remaining[u, v])
            remaining[u, v] -= 1
            route.append(v)
        chosen.append((route[1], route[-2]))
    assert not any(remaining.values())
    return chosen, cut


def repeated_sink_first(r, c, h):
    return any(c[j] >= 2 and r[i] >= 2 and all(h[j:i])
               for j, i in combinations(range(len(r)), 2))


def check_profile(r, c, family):
    data = network(r, c)
    assert bool(family) == (data is not None)
    if not family:
        return "impossible"
    h, arcs, paths = data
    cells = set().union(*(set(t) for t in family))
    assert cells == set(paths)
    legal = {tuple(sorted(pair)) for t in family for pair in combinations(t, 2)}
    by_paths = {(a, b) for a, b in combinations_with_replacement(sorted(cells), 2)
                if paths[a].isdisjoint(paths[b])}
    assert legal == by_paths
    # For each possible cell, all alternatives sharing k-1 other entries
    # must have that same final entry. These are the equality gadgets.
    last = {}
    for t in family:
        for idx, a in enumerate(t):
            residual = t[:idx] + t[idx+1:]
            assert last.setdefault(residual, a) == a
    # A supported alternating cycle gives ambiguity, and conversely.
    components = list(range(2 * len(r)))
    cyclic = False
    for i, j in cells:
        left, right = components[i], components[len(r)+j]
        if left == right:
            cyclic = True
        else:
            components = [left if v == right else v for v in components]
    assert cyclic == (len(family) > 1)
    if any(a == b for a, b in legal):
        assert any(not z for z in paths.values())
        return "loop"
    k = sum(r)
    chosen, cut = flow_witnesses(len(r), arcs)
    color = {a: min(paths[a] & cut) for a in cells}
    assert all(color[a] != color[b] for a, b in legal)
    assert len(set(chosen)) == len(cut)
    assert all(tuple(sorted(pair)) in legal for pair in combinations(chosen, 2))
    assert k <= len(cut) <= max(k, 2*k - 4)
    assert (len(cut) > k) == repeated_sink_first(r, c, h)
    return len(cut)


def extremal(k):
    t = k - 2
    return (1,) * t + (2,) + (0,) * (t-1), (0,) * (t-1) + (2,) + (1,) * t


def check_examples():
    r, c = (1, 1, 0), (0, 1, 1)
    family = tables(3, 2)[r, c]
    assert len(family) == 2 and check_profile(r, c, family) == 2
    print("Two occurrences, no duplication, two different tables (zero-based bins)", family)
    r, c = extremal(5)
    family = tables(6, 5)[r, c]
    assert check_profile(r, c, family) == 6
    h, arcs, paths = network(r, c)
    chosen, cut = flow_witnesses(len(r), arcs)
    print("Five occurrences, six compatible cells (bins below start at one)")
    print("  radial", r, "vertical", c, "surplus", h[:-1])
    print("  clique", sorted((i+1, j+1) for i, j in chosen))
    print("  complete tables", len(family), "unit cut size", len(cut))
    print("  clique fits in a single row", any(set(chosen) <= set(t) for t in family))
    for k in range(1, 31):
        for gain in range(max(0, k-4)+1):
            if gain:
                r, c = extremal(gain+4)
                tail = (1,) * (k - 4 - gain)
                r, c = r + tail, c + tail
            else:
                r = c = (1,) * k
            h, arcs, paths = network(r, c)
            assert all(paths.values()) and sum(r) == sum(c) == k
            chosen, cut = flow_witnesses(len(r), arcs)
            assert len(cut) == k + gain == len(chosen)
            assert all(paths[a].isdisjoint(paths[b]) for a, b in combinations(chosen, 2))
    print("Every predicted value attained for k=1 through 30")


def main():
    print("Exhaustive table comparison, 1 to 5 ordered bins including unused bins")
    print(" k    profiles    impossible    loop    no-loop    ambiguous no-loop    max cut")
    total = 0
    for k in range(1, 7):
        stats = Counter()
        ambiguous = 0
        for n in range(1, 6):
            truth = tables(n, k)
            margins = list(compositions(k, n))
            for r, c in product(margins, repeat=2):
                fam = truth.get((r, c), ())
                kind = check_profile(r, c, fam)
                stats[kind] += 1
                if isinstance(kind, int) and len(fam) > 1:
                    ambiguous += 1
        valid = [v for v in stats if isinstance(v, int)]
        total += sum(stats.values())
        print(f"{k:2d} {sum(stats.values()):11d} {stats['impossible']:13d} "
              f"{stats['loop']:7d} {sum(stats[v] for v in valid):10d} "
              f"{ambiguous:20d} {max(valid, default='-'):10}")
    print("Total ordered margin pairs checked", total)
    check_examples()
    print("All finite checks passed.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Assertions must be enabled")
    main()
