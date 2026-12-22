"""Exact all-cut and all-fold checks on the graph construction for K_(p,p).

Run python3 -B width.py from this directory. Only the standard library is used.
Enumerating cuts and optimizing over all binary folds is for small controls.
"""

from itertools import product


def require(condition, reason):
    if not condition:
        raise AssertionError(reason)


def optimum(cost):
    """Minimum over rooted binary folds of their largest node cost.

    Every split is examined once by putting the lowest set bit on the right.
    A subset and its complement refer to the original full label set.
    """
    best = cost.copy()
    for s in range(1, len(cost)):
        rest = s & (s - 1)
        if not rest:
            continue
        a = rest
        minimum = len(cost)
        while a:
            candidate = max(best[a], best[s ^ a])
            if candidate < minimum:
                minimum = candidate
                if minimum <= cost[s]:
                    break  # the cost at this node already dominates
            a = (a - 1) & rest
        best[s] = max(minimum, cost[s])
    return best[-1]


def singleton_indices(p, side):
    """Match every original vertex in side to an opposite-class vertex outside."""
    groups = [range(p), range(p, 2*p)]
    chosen = [[], []]
    for group in (0, 1):
        inside = [x for x in groups[group] if side & (1 << x)]
        outside = [x for x in groups[1-group] if not side & (1 << x)]
        require(len(inside) <= len(outside), "not enough partners")
        for v, w in zip(inside, outside):
            i, j = sorted((v, w))
            row = i*p + j - p
            private_inside = side & (1 << (2*p + row))
            singleton_group = (1-group) if private_inside else group
            chosen[singleton_group].append(row)
    return max(chosen, key=len)


def check(p):
    vertices = 2*p
    edges = list(product(range(p), range(p, vertices)))
    n = vertices + len(edges)
    size = 1 << n
    columns = [0] * n
    for e, (i, j) in enumerate(edges):
        for k in (i, j, vertices + e):
            columns[k] |= 1 << e
    # Compute the binary image of every subset by adding one column at a time.
    syndrome = [0] * size
    for mask in range(1, size):
        bit = mask & -mask
        syndrome[mask] = syndrome[mask ^ bit] ^ columns[bit.bit_length()-1]

    def extended(values):
        return values + tuple(values[i] ^ values[j] for i, j in edges)

    def bits(values, shift):
        return sum(((v >> shift) & 1) << i for i, v in enumerate(values))

    kernel = [bits(extended(v), 0) for v in product((0, 1), repeat=vertices)]
    require(all(syndrome[x] == 0 for x in kernel), "binary kernel")
    successful = []
    for v in product((1, 2, 3), repeat=vertices):
        values = extended(v)
        if 0 not in values:
            successful.append((bits(values, 0), bits(values, 1)))
    require(len(successful) == 6 * (2**p - 1), "full count")

    ranks, entries = [0] * size, [0] * size
    balanced = []
    for side in range(size):
        parts = {syndrome[x & side] for x in kernel}
        rank = len(parts).bit_length() - 1
        require(len(parts) == 1 << rank, "projected image is binary linear")
        ranks[side] = rank
        signatures = {(syndrome[x & side], syndrome[y & side]) for x, y in successful}
        entries[side] = len(signatures)
        k = bin(side & ((1 << vertices) - 1)).count("1")
        if 3*k < 2*p or k > p:
            continue
        balanced.append(side)
        selected = singleton_indices(p, side)
        t = len(selected)
        require(2*t >= k and rank >= k, "crossing matching bound")
        keep = sum(1 << i for i in selected)
        restricted = {(u & keep, v & keep) for u, v in signatures}
        require(len(restricted) == 3 * 2**t - 3, "extendible singleton patterns")

    min_rank = min(ranks[s] for s in balanced)
    min_entries = min(entries[s] for s in balanced)
    best_rank, best_entries = optimum(ranks), optimum(entries)
    lower = 3 * 2**((p + 2)//3) - 3
    require(best_rank >= min_rank >= (2*p+2)//3, "rank bound")
    require(best_entries >= min_entries >= lower, "entry bound")
    print(f"p={p}  labels={n}  assignments={len(successful)}"
          f"  oriented cuts including empty sides={size}  balanced={len(balanced)}")
    print(f"  Rank          lower bound {(2*p+2)//3}   balanced minimum {min_rank}"
          f"   optimal fold maximum {best_rank}")
    print(f"  Extendible    lower bound {lower}   balanced minimum {min_entries}"
          f"   optimal fold maximum {best_entries}")


if __name__ == "__main__":
    for p in (1, 2, 3):
        check(p)
    print("All exact checks passed.")
