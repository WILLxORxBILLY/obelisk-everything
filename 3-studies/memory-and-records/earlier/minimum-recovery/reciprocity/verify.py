"""Independent exhaustive deletion audit. Run with unoptimized Python 3."""
from collections import Counter
from functools import lru_cache
from itertools import combinations, permutations

if not __debug__:
    raise RuntimeError("Run without -O to enable the checks")


def closure(items):
    values = {0}
    for item in items:
        values |= {v ^ item for v in values}
    return values


def check_graph(name, labels, edges, expected_size, essential):
    """Compute actual profile words on this graph, without any ambient basis."""
    n = len(labels)
    rows = [0] * n
    for i, j in edges:
        assert i != j
        rows[i] |= 1 << j
        rows[j] |= 1 << i
    full = closure(rows)
    assert len(full) == expected_size
    assert len(set(rows)) == n and 0 not in rows
    trace = []
    for i, removed in enumerate(labels):
        survivors = rows[:i] + rows[i + 1:]
        old = closure(survivors)
        mask = ((1 << n) - 1) ^ (1 << i)
        internal = closure(r & mask for r in survivors)
        assert internal == {r & mask for r in old}
        hidden = {r for r in old if r and not r & mask}
        lost = rows[i] not in old
        assert lost == (removed in essential)
        assert hidden == ({1 << i} if lost else set())
        scale = 2 if lost else 1
        assert len(full) == scale * len(old) == scale ** 2 * len(internal)
        if name.startswith("K"):
            assert all((survivors[a] & mask) != (survivors[b] & mask)
                       for a, b in combinations(range(n - 1), 2))
            if lost:
                # In an even clique, only the sum of ALL survivors isolates i.
                witnesses = [subset for size in range(len(survivors)+1)
                             for subset in combinations(survivors, size)
                             if xor_sum(subset) == 1 << i]
                assert witnesses == [tuple(survivors)]
        trace.append(f"{removed}={len(old)}/{len(internal)}")
    print(name, "full", len(full), "removed:reachable/internal", *trace)


def xor_sum(values):
    result = 0
    for v in values:
        result ^= v
    return result


def examples():
    path = [(0, 1), (1, 2), (2, 3)]
    check_graph("0011", "ABCDE", path + [(2, 4), (3, 4)], 16, "B")
    check_graph("1001", "ABCDE", path + [(0, 4), (3, 4)], 16, "")
    check_graph("C6", "ABCDFG", path + [(3, 4), (4, 5), (5, 0)], 16, "")
    for n, cardinality in ((2, 4), (3, 4), (4, 16)):
        clique = set(combinations(range(n), 2))
        labels = "ABCD"[:n]
        check_graph(f"K{n}", labels, clique, cardinality, labels if n % 2 == 0 else "")
        assert all({tuple(sorted((p[i], p[j]))) for i, j in clique} == clique
                   for p in permutations(range(n)))


# As in origin/verify.py, 1,2,4,8 are coefficient masks, not response words.
W = frozenset(range(16))
A, B, C, D = (1, 2, 4, 8)
PATH = ((A, B), (B, C), (C, D))


def comparison(x, y):
    return sum(bool(x & a) and bool(y & b)
               for edge in PATH for a, b in (edge, edge[::-1])) % 2


# Each coordinate j of ROW[x] records the comparison with the actual point j.
ROW = tuple(sum(comparison(x, j) << j for j in W) for x in range(16))


def code(x):
    return ''.join(str((ROW[x] >> i) & 1) for i in (A, B, C, D))


@lru_cache(maxsize=None)
def span(mask):
    """The generators are the indices of the set bits of mask."""
    if not mask:
        return frozenset({0})
    bit = mask & -mask
    x = bit.bit_length() - 1
    previous = span(mask ^ bit)
    return previous.union(y ^ x for y in previous)


@lru_cache(maxsize=None)
def retained(mask):
    reachable = span(mask)
    silent = {v for v in W if ROW[v] & mask == 0}
    hidden = (silent & reachable) - {0}
    internal = Counter(ROW[v] & mask for v in reachable)
    assert internal.keys() == closure(ROW[v] & mask for v in W if mask >> v & 1)
    return silent, hidden, internal


def census():
    assert len(set(ROW)) == len(W)
    assert all(ROW[x ^ y] == ROW[x] ^ ROW[y] for x in W for y in W)
    assert [code(x) for x in (A, B, C, D)] == ["0100", "1010", "0101", "0010"]
    assert code(A ^ C ^ D) == "0011" and code(A ^ B ^ C ^ D) == "1001"
    assert code(A ^ C) == "0001" and code(B ^ D) == "1000"
    totals, sizes, types = Counter(), Counter(), Counter()
    spanning = with_loss = 0
    for mask in range(0, 1 << 16, 2):  # bit 0 omitted, all 2^15 choices
        if span(mask) != W:
            continue
        spanning += 1
        generators = [j for j in range(1, 16) if mask >> j & 1]
        any_loss = False
        for x in generators:
            keep = mask ^ (1 << x)
            reachable = span(keep)
            silent, hidden, internal = retained(keep)
            essential = x not in reachable
            key = (len(reachable), len(internal))
            totals[key] += 1
            sizes[len(generators), essential] += 1
            witnesses = {u for u in silent if ROW[u] >> x & 1}
            assert essential == bool(hidden) == bool(witnesses)
            if not essential:
                assert key == (16, 16) and silent == {0}
                assert set(internal.values()) == {1}
                continue
            any_loss = True
            assert key == (8, 4) and len(hidden) == 1
            assert len(generators) <= 8
            assert witnesses == hidden == silent - {0}
            u, = hidden
            assert ROW[u] & mask == 1 << x
            assert reachable == {v for v in W if not (ROW[v] >> u & 1)}
            assert set(internal.values()) == {2}
            assert all(v ^ u in reachable and ROW[v] & keep == ROW[v ^ u] & keep
                       for v in reachable)
            rest = [j for j in generators if j != x]
            words = [ROW[j] & keep for j in rest]
            if u in rest:
                assert 0 in words
                types["silent original"] += 1
            elif any(a ^ b == u for a, b in combinations(rest, 2)):
                assert 0 not in words and len(set(words)) < len(words)
                types["twins without a silent original"] += 1
            else:
                assert len(set(words)) == len(words) == 3 and 0 not in words
                assert xor_sum(rest) == u
                assert all(ROW[a] >> b & 1 for a, b in combinations(rest, 2))
                types["composite only"] += 1
            if x == B and set(generators) == {A, B, C, D, A ^ C ^ D}:
                assert u == A
        with_loss += any_loss
    assert (spanning, with_loss) == (31232, 6840)
    assert totals == {(8, 4): 11040, (16, 16): 228720}
    assert sizes[8, True] == 15 * 8
    assert types == {"silent original": 6480,
                     "twins without a silent original": 4080,
                     "composite only": 480}
    assert sum(types.values()) == 15 * 8 * (128 - 1 - 7 - 7 * 4)
    print("Zero-free spanning sets", spanning, "with at least one indispensable", with_loss)
    print("Marked deletions", sum(totals.values()))
    print("Indispensable 16/8/4", totals[8, 4], "dispensable 16/16/16", totals[16, 16])
    for k, count in sorted(types.items()):
        print("Hidden witness type", k, count)
    print("Set size | indispensable deletions | dispensable deletions")
    for n in range(4, 16):
        print(n, sizes[n, True], sizes[n, False], sep=" | ")


if __name__ == "__main__":
    examples()
    census()
