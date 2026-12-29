"""Minimum extra probes to separate old masks from *all* positive products.
Run python3 -IB separate.py. Bit i denotes starting position i, from zero.
"""
from collections import Counter
from itertools import combinations, permutations


def extend(rows, col):
    """Add one seed with arbitrary incidences, imposing symmetry and zero diagonal."""
    n = len(rows)
    return tuple(row | ((col >> i & 1) << n) for i, row in enumerate(rows)) + (col,)


def closure(rows, crosscheck=False):
    """Include all seeds, including new probes. Traverse only positive turns."""
    n = len(rows)
    answers = [0] * (1 << n)
    for i, row in enumerate(rows):
        bit = 1 << i
        for x in range(bit):
            answers[bit | x] = row ^ answers[x]
    todo = [1 << i for i in range(n)]
    made = set(todo)
    for x in todo:                        # appended masks are visited too
        actors = answers[x]
        while actors:
            bit = actors & -actors
            actors ^= bit
            y = x ^ bit
            if y not in made:
                todo.append(y)
                made.add(y)
    if crosscheck:
        # The traversal only constructs legal sums. Closure certifies equality.
        for x, y in combinations(made, 2):
            if (answers[x] & y).bit_count() & 1:
                assert x ^ y in made
    return made, answers, {answers[x] for x in made}


def present(rows, old, crosscheck=False):
    """Old masks still represented, by any construction, on the enlarged table."""
    _, answers, profiles = closure(rows, crosscheck)
    return {x for x in old if answers[x] in profiles}


def graphs(n):
    """All nonempty simple graphs modulo permutations, with exact orbit sizes."""
    pairs = list(combinations(range(n), 2))
    code = {(i, j): 1 << k for k, (i, j) in enumerate(pairs)}
    code.update({(j, i): b for (i, j), b in code.items()})
    maps = [tuple(code[p[i], p[j]] for i, j in pairs) for p in permutations(range(n))]
    seen = bytearray(1 << len(pairs))
    for g in range(1, len(seen)):
        if seen[g]:
            continue
        edges = [k for k in range(len(pairs)) if g >> k & 1]
        copies = 0
        for rename in maps:
            h = 0
            for k in edges:
                h |= rename[k]
            if not seen[h]:
                seen[h] = 1
                copies += 1
        rows = [0] * n
        for k in edges:
            i, j = pairs[k]
            rows[i] |= 1 << j
            rows[j] |= 1 << i
        yield tuple(rows), copies


def connected(rows):
    reached = 1
    for _ in range(len(rows)):
        for i, row in enumerate(rows):
            if reached >> i & 1:
                reached |= row
    return reached + 1 == 1 << len(rows)


def minima(rows, linked):
    n = len(rows)
    made, answers, profiles = closure(rows, True)
    missing = set(range(1 << n)) - made
    hidden = {x for x in missing if answers[x] in profiles}
    need_two = hidden.copy()
    for col in range(1 << n):
        if not need_two:
            break
        need_two = present(extend(rows, col), need_two)
    # This has used every one-column extension on each surviving mask.
    assert not (linked and need_two), (rows, need_two)
    remaining = need_two.copy()
    if remaining:
        for a in range(1 << n):
            first = extend(rows, a)
            for b in range(1 << (n+1)):   # includes both choices on the new edge
                remaining = present(extend(first, b), remaining)
                if not remaining:
                    break
            if not remaining:
                break
        assert not remaining, (rows, remaining)
    return (len(made), len(missing - hidden), len(hidden - need_two), len(need_two)), need_two


def census():
    print("All graphs with an edge. Counts of masks include zero.")
    print("n connected classes named_graphs attainable min0 min1 min2 graphs_needing_two")
    earliest = None
    for n in range(2, 8):
        by_kind = {False: Counter(), True: Counter()}
        for rows, copies in graphs(n):
            linked = connected(rows)
            counts, two = minima(rows, linked)
            assert sum(counts) == 1 << n
            isolates = sum(1 << i for i, row in enumerate(rows) if not row)
            # Only compare with the proposed characterization *after* the
            # extension search has independently determined all the minima.
            assert two == {x for x in range(1 << n)
                           if not x & ~isolates and x.bit_count() >= 3 and x.bit_count() % 2}
            stats = by_kind[linked]
            stats["classes"] += 1
            stats["graphs"] += copies
            stats["two"] += copies * bool(two)
            for i, count in enumerate(counts):
                stats[i] += copies * count
            if two:
                earliest = earliest or n
                if n == earliest:
                    assert sum(r.bit_count() for r in rows) == 2
                    assert isolates.bit_count() == 3 and two == {isolates}
        assert sum(s["graphs"] for s in by_kind.values()) == (1 << (n*(n-1)//2))-1
        for linked, stats in by_kind.items():
            if stats["graphs"]:
                print(n, linked, stats["classes"], stats["graphs"],
                      *(stats[i] for i in range(4)), stats["two"], flush=True)
    assert earliest == 5
    print("First min2 cases exactly one edge and three isolates, mask of all three isolates.")
    print("Through seven positions min2 iff the mask is an odd subset of at least three isolates.")


def examples():
    rows = (2, 1, 0, 0, 0)
    x = 0b11100
    assert x not in closure(rows, True)[0] and present(rows, {x})
    assert all(present(extend(rows, a), {x}, True) for a in range(32))
    for a in range(32):
        first = extend(rows, a)
        for b in range(64):
            final = extend(first, b)
            if not present(final, {x}, True):
                print(f"Single edge 01. Mask {x:05b} survives all 32 single probes.")
                print(f"Separating successive columns {a:05b} {b:06b}, "
                      f"target profile {closure(final)[1][x]:07b}.")
                break
        else:
            continue
        break
    else:
        raise AssertionError("No separating pair")

    path = tuple(((1 << i) >> 1) | ((2 << i) & 127) for i in range(7))
    made, answers, profiles = closure(path, True)
    hidden = {x for x in range(128) if x not in made and answers[x] in profiles}
    assert len(made) == len(profiles) == len(hidden) == 28
    assert hidden == {x ^ 0b1010101 for x in made}
    col = 0b1000000
    longer = extend(path, col)
    assert present(longer, range(128), True) == made
    x = 1 ^ 0b1010101
    print("Path on seven seeds, pairs on eight sites. 28 attained masks, 28 hidden.")
    print(f"One probe {col:07b} separates all 28 hidden masks simultaneously.")
    print(f"Mask {x:07b} shares old profile {answers[x]:07b} with 0000001. "
          f"New profile {closure(longer)[1][x]:08b} absent.")
    print("PASS")


if __name__ == "__main__":
    census()
    examples()
