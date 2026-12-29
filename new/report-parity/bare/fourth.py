"""Two bits per meaning. Exhaustive checks of the example in FOURTH.md."""
from collections import Counter
from itertools import permutations, product

M = range(3)
S = tuple(product(M, range(2), range(2)))
P = tuple((x, y) for x in S for y in S if x[0] != y[0])


def mul(x, y):
    i, u, a = x
    j, v, b = y
    assert i != j
    e = int(j != (i + 1) % 3)
    return (3 - i - j, u ^ v ^ e, a ^ b ^ u ^ e)


def closure(x, y):
    old, new = set(), {x, y}
    while old != new:
        old = new
        new = old | {mul(s, t) for s, t in P if s in old and t in old}
    return new


def maker_checks():
    for x, y in P:
        i, u, a = x
        j, v, b = y
        k, r, d = mul(x, y)
        e = int(j != (i + 1) % 3)
        first = r ^ v ^ e
        assert (3 - k - j, first, d ^ b ^ first ^ e) == x
        assert (3 - k - i, r ^ u ^ e, d ^ a ^ u ^ e) == y
        assert mul(y, x) == (k, r ^ 1, d ^ u ^ v ^ 1)
        assert mul(y, mul(x, y)) == (i, u, a ^ u ^ v)
        assert closure(x, y) == set(S)
    print("recoveries on both sides, opposite orders distinct and all states generated",
          len(P), "active pairs")
    print("cyclic return failures", sum(mul(y, mul(x, y)) != x for x, y in P))


def automorphisms():
    # A lift is determined by the images of just the two generators.
    x, y = (0, 0, 0), (1, 0, 0)
    group = set()
    for p, q in P:
        f = {x: p, y: q}
        while len(f) < len(S):
            previous = len(f)
            for a, b in P:
                if a in f and b in f and mul(a, b) not in f:
                    f[mul(a, b)] = mul(f[a], f[b])
            assert previous < len(f)
        if len(set(f.values())) == len(S) and all(
                f[mul(a, b)] == mul(f[a], f[b]) for a, b in P):
            group.add(tuple(f[a] for a in S))

    explicit = set()
    for sigma in permutations(M):
        odd = int(sigma[1] != (sigma[0] + 1) % 3)
        for s, t in product(range(2), repeat=2):
            shifts = (s, t, s ^ t)
            explicit.add(tuple((sigma[i], u ^ odd, a ^ shifts[i]) for i, u, a in S))
    assert group == explicit and {g[0] for g in group} == set(S)
    print("automorphisms", len(group), "all six meaning permutations lift, state transitive")


def turns(left):
    failures = Counter()
    for c in S:
        j, v, b = c
        f = {x: x if x[0] == j else mul(c, x) if left else mul(x, c) for x in S}
        assert set(f.values()) == set(S)
        for x in S:
            i, u, a = x
            if i == j:
                assert f[x] == x
            else:
                e = int(j != (i + 1) % 3)
                assert f[f[x]] == (i, u ^ 1, a ^ (1 if left else v ^ e ^ 1))
                assert f[f[f[f[x]]]] == x
        for x, y in P:
            i, p, _ = x
            k, q, _ = y
            e = int(k != (i + 1) % 3)
            before = f[mul(x, y)]
            after = mul(f[x], f[y])
            part = 0 if j == i else 1 if j == k else 2
            errors = ((0, v ^ 1 ^ e, v ^ e) if left else
                      (p ^ e, q ^ v, p ^ q ^ v ^ 1 ^ e))
            assert before[:2] == after[:2] and before[2] ^ after[2] == errors[part]
            failures[c] += before != after
    assert set(failures.values()) == {32 if left else 48}
    print("L" if left else "R", "all 96 active inputs have exact period four,",
          sum(failures.values()), "of", len(P) * len(S),
          "carry failures,", failures[S[0]], "per actor")


if __name__ == "__main__":
    maker_checks()
    automorphisms()
    turns(False)
    turns(True)
