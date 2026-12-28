from collections import defaultdict
from itertools import combinations

def dot(a, b):
    return (a & b).bit_count() % 2

def binary_rank(rows):
    pivots = {}
    for row in rows:
        while row:
            pivot = row.bit_length()
            if pivot not in pivots:
                pivots[pivot] = row
                break
            row ^= pivots[pivot]
    return len(pivots)

def subspace_over(space, dimension):
    result = set()
    for vector in range(1, dimension):
        if vector not in space:
            result.add(space | frozenset(x ^ vector for x in space))
    return result

def flag_code(k):
    kspaces = 1 << k
    partial = [()]
    for _ in range(k - 1):
        partial = [flag + (subspace,) for flag in partial
                   for subspace in subspace_over(flag[-1] if flag else frozenset({0}), kspaces)]
    flags = partial
    panels = defaultdict(list)
    slots = {(flag, level): j * (k - 1) + level
             for j, flag in enumerate(flags) for level in range(k - 1)}
    first_lines = {}
    rows = []
    for flag in flags:
        for level in range(k - 1):
            slot = slots[(flag, level)]
            first_lines[slot] = next(x for x in flag[0] if x)
            panels[(level, flag[:level] + flag[level+1:])].append(flag)
            if level:
                rows.append((1 << slot) | (1 << slots[(flag, level-1)]))
    Q = len(slots)
    for (level, _), adjacent_flags in panels.items():
        assert len(adjacent_flags) == 3
        if level == 0:
            rows.append(sum(1 << slots[(flag, level)] for flag in adjacent_flags))
        else:
            for flag in adjacent_flags:
                rows.append((1 << Q) | (1 << slots[(flag, level)]))
            first_lines[Q] = next(x for x in adjacent_flags[0][0] if x)
            Q += 1
    degree = [sum((row>>i)&1 for row in rows) for i in range(Q)]
    assert max(degree) == max(row.bit_count() for row in rows) == 3
    evals=[sum(dot(first_lines[i],a)<<i for i in range(Q)) for a in range(1, kspaces)]
    assert all(not dot(x,row) for x in evals for row in rows)
    assert Q - binary_rank(rows) == k
    assert len(set(evals)) == kspaces - 1 and all(x for x in evals)
    assert len({x.bit_count() for x in evals}) == 1
    return Q, rows, evals

def repetition_product(Q, rows, levels):
    # A has independent columns e_i+e_(i+1), E is empty.
    M = len(rows)
    r = levels - 1
    nx = Q * levels
    bits = [[i for i in range(Q) if (row >> i)&1] for row in rows]
    checks_x, checks_z = [], []
    for i in range(Q):
        incidents = [j for j, support in enumerate(bits) if i in support]
        for t in range(r):
            checks_x.append((3 << (i*levels+t)) + sum(1 << (nx+j*r+t) for j in incidents))
    for j, support in enumerate(bits):
        for t in range(levels):
            k0 = nx + j*r
            y = ((1 << (k0+t-1)) if t else 0) | ((1 << (k0+t)) if t < r else 0)
            checks_z.append(sum(1 << (i*levels+t) for i in support) | y)
    return nx + M*r, checks_x, checks_z

for k in (3,4):
    Q, rows, evals = flag_code(k)
    D = min(x.bit_count() for x in evals)
    print(f"k={k}, columns={Q}, rows={len(rows)}, kernel distance={D}")
    for levels in ((6,28) if k==3 else (6,16)):
        n, x, z = repetition_product(Q, rows, levels)
        assert n - binary_rank(x) - binary_rank(z) == k
        assert max(row.bit_count() for row in x+z) == 5
        if n <= 600:
            assert all(not dot(a,b) for a in x for b in z)
            assert max(sum((row >> i)&1 for row in x+z) for i in range(n)) == 5
        print(f"n={n}, k={k}, model-derived exact sector distances=({D},{levels})")
