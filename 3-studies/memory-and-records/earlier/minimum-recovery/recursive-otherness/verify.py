"""Finite checks for comparison profiles and their induced pairing. Python 3.9+."""
from collections import Counter
from itertools import combinations

if not __debug__:
    raise RuntimeError("Run python3 -B verify.py without -O")

par = [bin(i).count("1") & 1 for i in range(1 << 16)]


def sums(rows):
    """Entry m is the XOR of the rows selected by the set bits of m."""
    out = [0]
    for a in rows:
        out += [a ^ b for b in out]
    return out


def multiply(x, y, q):
    modulus = {2: 3, 4: 7, 8: 11}[q]  # z+1, z^2+z+1, z^3+z+1
    ans = 0
    while y:
        if y & 1:
            ans ^= x
        x <<= 1
        if x & q:
            x ^= modulus
        y >>= 1
    return ans


def standard(r):
    """Direct certificate for the standard symplectic graph, including isolated 0."""
    q = 1 << r
    size = q*q
    adj = [[par[((a >> r) & b) ^ ((b >> r) & a)] for b in range(size)]
           for a in range(size)]
    for a in range(size):
        assert not adj[a][a] and bool(any(adj[a])) == bool(a)
        for b in range(size):
            assert adj[a][b] == adj[b][a]
            if adj[a][b]:
                assert adj[a][a ^ b] and adj[b][a ^ b]
    # One color per slope. Map y to the functional x -> constant term of xy.
    dual = [sum((multiply(1 << i, y, q) & 1) << i for i in range(r)) for y in range(q)]
    groups = [[x | (dual[multiply(m, x, q)] << r) for x in range(1, q)] for m in range(q)]
    groups.append([y << r for y in range(1, q)])
    assert sorted(v for group in groups for v in group) == list(range(1, size))
    assert all(not adj[a][b] for group in groups for a, b in combinations(group, 2))

    # Exhaust independent sets away from zero. Zero may join any class.
    def largest(pool):
        best = 0
        while pool:
            a = pool.pop()
            best = max(best, 1 + largest([b for b in pool if not adj[a][b]]))
        return best

    alpha = largest(list(range(1, size)))
    assert alpha == q-1 and (size-1) == alpha * len(groups)
    print(f"rank {2*r}: profiles={size}, alpha(nonzero)={alpha}, chi={q+1}, "
          f"difference bits={r+1}")
    return adj


def audit(rows, standards):
    """Verify the entire quotient by transporting it to a checked standard graph."""
    profile = sums(rows)
    rep = {p: x for x, p in enumerate(profile)}
    size = len(rep)
    assert size in standards
    # Every alternate representative differs by a vector orthogonal to
    # each generating row, hence to the whole profile space.
    for x, p in enumerate(profile):
        diff = x ^ rep[p]
        assert all(not par[diff & v] for v in rows)
    # Symplectic basis in profile space. B(p,q) = rep[p] dot q.
    first, second = [], []
    pool = list(rows)
    while any(pool):
        a = next(v for v in pool if v)
        b = next(v for v in pool if par[rep[a] & v])
        first.append(a)
        second.append(b)
        pool = [v ^ (a if par[rep[b] & v] else 0) ^ (b if par[rep[a] & v] else 0)
                for v in pool]
    order = sums(first + second)
    assert len(order) == size and set(order) == set(rep)
    ref = standards[size]
    for i, p in enumerate(order):
        x = rep[p]
        assert [par[x & v] for v in order] == ref[i]
    # The XOR-linear bijection transports triangles, coloring, and the exact lower bound.
    return 2*len(first)


def exhaustive():
    standards = {1 << (2*r): standard(r) for r in range(1, 4)}
    total = 0
    for n in range(2, 7):
        edges = list(combinations(range(n), 2))
        counts = Counter()
        for m in range(1, 1 << len(edges)):
            rows = [0]*n
            for bit, (i, j) in enumerate(edges):
                if m & (1 << bit):
                    rows[i] |= 1 << j
                    rows[j] |= 1 << i
            counts[audit(rows, standards)] += 1
        assert sum(counts.values()) == (1 << len(edges))-1
        print(f"n={n}: {sum(counts.values())} graphs, rank counts {dict(sorted(counts.items()))}")
        total += sum(counts.values())
    print(f"{total} nonempty labeled simple graphs verified")


def compare():
    # At size 16 avoid materializing a 65536-by-65536 adjacency matrix.
    print("Start with inequality on n labels. Compare second closure sizes.")
    for n in (2, 4, 16):
        size = 1 << n
        rows = [(size-1) ^ (1 << i) for i in range(n)]
        p = sums(rows)
        assert all(p[p[x]] == x for x in range(size))  # A^2 = I
        # All induced rows are distinct linear forms; their restrictions to
        # unit probes already distinguish them. XOR sums remain in that family.
        restricted = {sum(par[x & (1 << i)] << i for i in range(n)) for x in p}
        assert len(restricted) == size
        # Resetting to inequality on an even number m of profiles gives
        # I+J with square I over F2. Check directly when m is small.
        if size <= 16:
            reset = sums([(1 << size)-1 ^ (1 << i) for i in range(size)])
            assert len(set(reset)) == 1 << size
        reset_size = str(1 << size) if size <= 16 else f"2^{size} (by I+J identity)"
        print(f"n={n}: first={size}, induced={size}, reset={reset_size}")


if __name__ == "__main__":
    exhaustive()
    compare()
