"""Two starting-row return tests on six sites. Run python3 -IB returns.py."""
from collections import Counter
from functools import lru_cache
from itertools import combinations
from math import gcd

ID = tuple(range(6))
SWAPS = {f"{i}{j}": tuple(j if x == i else i if x == j else x for x in ID)
         for i, j in combinations(ID, 2)}
TESTS = ("01", "23", "24", "25", "02 02")


def then(p, q):
    return tuple(q[i] for i in p)


def net(word):
    p = ID
    for edge in word:
        p = then(p, SWAPS[edge])
    return p


def returns(p):
    return set(p[:2]) == {0, 1}


@lru_cache(None)
def generates(p, q):
    assert returns(p) and returns(q)
    seen, todo = {ID}, [ID]
    while todo:
        u = todo.pop()
        for a in (p, q):
            v = then(u, a)
            if v not in seen:
                seen.add(v)
                todo.append(v)
    return len(seen) == 2 * 24


# Every site carries the smallest label in its current component.
def merge(parts, i, j):
    a, b = parts[i], parts[j]
    return tuple(min(a, b) if x in (a, b) else x for x in parts)


def components(word, parts=ID):
    for edge in word:
        parts = merge(parts, *map(int, edge))
    return parts


def connected(left, right):
    for i, j in enumerate(right):
        left = merge(left, i, j)
    return len(set(left)) == 1


def census():
    # The permutation and component partition suffice to extend a prefix.
    layer = Counter({(ID, ID): 1})
    rows = {}
    for n in range(1, 6):
        nxt = Counter()
        for (p, parts), count in layer.items():
            for edge, a in SWAPS.items():
                nxt[then(p, a), merge(parts, *map(int, edge))] += count
        layer = nxt
        assert sum(layer.values()) == 15 ** n
        rows[n] = {k: c for k, c in layer.items() if returns(k[0])}

    print("lengths | return pairs | connected | also generate H | also coprime")
    for m in (1, 2, 3):
        for n in range(m, 7 - m):
            all_pairs = linked = full = 0
            for (p, left), c in rows[m].items():
                for (q, right), d in rows[n].items():
                    all_pairs += c * d
                    if connected(left, right):
                        linked += c * d
                        if generates(p, q):
                            full += c * d
            passing = full if gcd(m, n) == 1 else 0
            print(f"{m} + {n}     | {all_pairs:12} | {linked:9} | {full:15} | {passing:12}")
            assert passing == (36864 if (m, n) == (1, 5) else 0)


def certificates(w, v):
    print(f"\nw = {w}, v = {v}")
    blocks = {"w": w.split(), "v": v.split()}
    a, b = blocks.values()
    assert connected(components(a), components(b)) and generates(net(a), net(b))
    assert gcd(len(a), len(b)) == 1

    def expand(s):
        return [e for key in s for e in blocks[key]]

    # Keep one representative per (expanded length, permutation).
    layers = [{ID: ""}]
    for n in range(1, 22):
        layer = {}
        for key, block in blocks.items():
            if n >= len(block):
                for p, s in layers[n - len(block)].items():
                    layer.setdefault(then(p, net(block)), s + key)
        layers.append(layer)

    print("test ++ A = B in length and net permutation (first common length)")
    for test in TESTS:
        t = test.split()
        n, left, right = next(
            (n, s, layers[n][q])
            for n in range(len(t), len(layers))
            for p, s in layers[n - len(t)].items()
            if (q := then(net(t), p)) in layers[n])
        u, z = t + expand(left), expand(right)
        assert len(u) == len(z) == n and net(u) == net(z)
        print(f"{test:5} ++ {left or '[]':14} = {right:7} ({n})")


if __name__ == "__main__":
    census()
    certificates("02 02 01 23 34", "45")
    certificates("02 02 01 23", "23 34 45")
