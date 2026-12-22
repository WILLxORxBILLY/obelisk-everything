"""Finite checks of the simultaneous-substitution argument in Menus.md."""
from collections import Counter
from itertools import permutations, product

if not __debug__:
    raise RuntimeError("Please enable assertions.")

# 0,1,2,3 encode 00,01,10,11. On reports they encode 0,X,Z,Y.
A = tuple(range(4))
ID = A
S4 = frozenset(permutations(A))
PAIRS = tuple(product(A, repeat=2))


def compose(g, h):
    return tuple(g[h[i]] for i in A)


def inverse(g):
    return tuple(g.index(i) for i in A)


def conjugate(g, by):
    return compose(compose(by, g), inverse(by))


def sign(g):
    inversions = sum(g[i] > g[j] for i in A for j in A if i < j)
    return (-1) ** inversions


def action(g):
    return tuple(g[0] ^ g[i] for i in A)


def generated(gens):
    seen = {ID}
    pending = [ID]
    while pending:
        g = pending.pop()
        for h in gens:
            new = compose(g, h)
            if new not in seen:
                seen.add(new)
                pending.append(new)
    return frozenset(seen)


def subgroups():
    trivial = frozenset([ID])
    seen = {trivial}
    pending = [trivial]
    while pending:
        group = pending.pop()
        for generator in S4 - group:
            new = generated(group | {generator})
            if new not in seen:
                seen.add(new)
                pending.append(new)
    return seen


def normal(group):
    return all(conjugate(g, h) in group for h in S4 for g in group)


def same_normalized_counts(measure, smaller, larger):
    left = Counter(map(measure, smaller))
    right = Counter(map(measure, larger))
    return all(left[k] * len(larger) == right[k] * len(smaller)
               for k in set(left) | set(right))


def main():
    trivial = frozenset([ID])
    V = frozenset(tuple(a ^ t for a in A) for t in A)
    even = frozenset(g for g in S4 if sign(g) == 1)
    groups = subgroups()
    assert len(groups) == 30
    fixed = sorted((h for h in groups if normal(h)), key=len)
    assert fixed == [trivial, V, even, S4]
    classes = {frozenset(conjugate(g, h) for h in S4) for g in S4}
    assert sorted(map(len, classes)) == [1, 3, 6, 6, 8]
    print("Subgroups of S4:", len(groups))
    print("Conjugacy class sizes:", sorted(map(len, classes)))
    print("Renaming-invariant subgroups, ordered by size:")
    for name, group in zip(("I", "V4", "A4", "S4"), fixed):
        assert ID in group and all(inverse(g) in group for g in group)
        assert all(compose(g, h) in group for g in group for h in group)
        image = {action(g) for g in group}
        fibres = Counter(action(g) for g in group)
        assert all(n == len(V & group) for n in fibres.values())
        print(name, "size", len(group), "report actions", len(image),
              "lifts per action", len(V & group))
    assert {action(g) for g in S4} == {g for g in S4 if g[0] == 0}
    assert {action(g) for g in even} == {g for g in even if g[0] == 0}
    for g in S4:
        L = action(g)
        assert L in S4 and L[0] == 0 and sign(L) == sign(g)
        assert all(L[x ^ y] == g[x] ^ g[y] for x, y in PAIRS)
        assert all(L[x ^ y] == L[x] ^ L[y] for x, y in PAIRS)
        assert all(action(compose(g, h)) == compose(L, action(h)) for h in S4)
        for a, b, c in product(A, repeat=3):
            assert L[a ^ b] ^ L[b ^ c] == L[a ^ c] == g[a] ^ g[c]
    print("All 24 substitutions preserve the join on all 64 triples.")
    for a, b in PAIRS:
        assert same_normalized_counts(lambda g: (g[a], g[b]), even, S4)
        assert same_normalized_counts(lambda g: action(g)[a ^ b], even, S4)
    print("All 16 single endpoint-pair probes give identical supports and normalized counts.")
    distinct = 0
    for p, q in PAIRS:
        out_even = {(action(g)[p], action(g)[q]) for g in even}
        out_full = {(action(g)[p], action(g)[q]) for g in S4}
        split = p != q and 0 not in (p, q)
        assert (out_even != out_full) == split
        if split:
            assert len(out_even) == 3 and len(out_full) == 6
            assert (q, p) in out_full - out_even
            distinct += 1
        else:
            assert same_normalized_counts(lambda g: (action(g)[p], action(g)[q]), even, S4)
        assert same_normalized_counts(lambda g: action(g)[p] ^ action(g)[q], even, S4)
    print("Two reports separate the menus on", distinct,
          "of 16 ordered inputs, precisely the distinct nonzero pairs.")
    print("Retaining only the joined output hides the difference on all 16 inputs.")
    x, z, y = 1, 2, 3
    g = (0, 2, 1, 3)
    assert g in S4 - even
    assert (0 ^ 1, 1 ^ 3, 0 ^ 3) == (x, z, y)
    assert (g[0] ^ g[1], g[1] ^ g[3], g[0] ^ g[3]) == (z, x, y)
    for name, group in (("A4", even), ("S4", S4)):
        n = sum((action(f)[x], action(f)[z]) == (z, x) for f in group)
        assert n == (0 if name == "A4" else 4)
        print(name, "substitutions exchanging X and Z while fixing Y:", n)


if __name__ == "__main__":
    main()
