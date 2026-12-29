"""Exact searches for shortest words with a prescribed actor span."""
from collections import Counter, deque
from itertools import product
import sys

if not __debug__:
    raise RuntimeError("Enable assertions.")


def dot(x, y):
    return (x & y).bit_count() & 1


def polar(x, y, rank):
    return dot(((x & 0x5555) << 1) ^ ((x >> 1) & 0x5555), y & ((1 << rank) - 1))


def apply(columns, x):
    out = 0
    for i, col in enumerate(columns):
        if (x >> i) & 1:
            out ^= col
    return out


def span(xs):
    result = {0}
    for x in xs:
        if x not in result:
            result |= {x ^ y for y in result}
    return frozenset(result)


def dim(s):
    assert len(s) and not (len(s) & (len(s) - 1))
    return len(s).bit_length() - 1


def criterion(A, rank, W):
    n = len(A)
    M = span(A)
    assert M <= W
    d = dim(M)
    h = dim(W) - d
    b = lambda x, y: polar(x, y, rank)
    g = lambda x: x ^ apply(A, sum(b(x, 1 << i) << i for i in range(n)))
    values = {}
    for u in range(1 << n):
        x = apply(A, u)
        assert values.setdefault(x, dot(x, u)) == dot(x, u)
    R = {x for x in W if all(not b(x, y) for y in W)}
    r = dim(W) - dim(R)
    # Exhaust all extensions as restrictions of ambient refinements.
    for mask in range(1 << n):
        Q = lambda x: dot(x, mask) ^ dot(x >> 1, x & 0x5555 & ((1 << rank)-1))
        if any(Q(x) != values[x] for x in M):
            continue
        assert all(Q(g(x)) == Q(x) for x in W)
        units = [x for x in W if Q(x)]
        if span(units) != W:
            continue
        if r == 4 and len(units) == 6 * len(R):
            x = units[0]
            # Comparison triangles in the quotient. Equal classes differ by R.
            if not b(x, g(x)) and (x ^ g(x)) not in R:
                continue
        return d + 2*h
    return d + 2*h + 1


def breadth_first(n, rank):
    # W0 has dimension n. An ambient input can restrict to any covector on W0.
    # Each column stores displacement at the corresponding dual basis input.
    zero = (0,)*n
    empty = frozenset([0])
    count = {(zero, empty, 0): 0}
    queue = deque(count)
    choices = range(1, 1 << n)
    added = {}
    while queue:
        A, W, parity = queue.popleft()
        for a in choices:
            if (W, a) not in added:
                added[W, a] = span([*W, a])
            U = tuple(x ^ (a if (((a >> i) & 1) ^ polar(a, x, rank)) else 0)
                      for i, x in enumerate(A))
            state = U, added[W, a], 1-parity
            if state not in count:
                count[state] = count[A, W, parity] + 1
                queue.append(state)
    states = {(A, W) for A, W, parity in count}
    # Independently enumerate *all* symplectic displacement arrays for W0.
    for A in product(range(1 << n), repeat=n):
        symplectic = all(
            ((x >> j) & 1) ^ ((y >> i) & 1) == polar(x, y, rank)
            for i, x in enumerate(A) for j, y in enumerate(A))
        assert ((A, frozenset(range(1 << n))) in states) == symplectic
    full = Counter()
    skips = 0
    for A, W in states:
        cost = criterion(A, rank, W)
        assert count[A, W, cost % 2] == cost
        alt = count.get((A, W, 1-cost % 2))
        R = {x for x in W if all(not polar(x, y, rank) for y in W)}
        if (dim(W) + dim(R)) // 2 < 3:
            assert alt is None
        else:
            exception = False
            if dim(W) == 4 and dim(R) == 2 and span(A) == W:
                inverse = {apply(A, x): x for x in range(1 << n)}
                exception = (all(dot(x, inverse[x]) == (x not in R) for x in W)
                             and all(not dot(x, inverse[y]) for x in R for y in R))
            skips += int(exception)
            assert alt == cost + (3 if exception else 1)
        if dim(W) == n:
            d = dim(span(A))
            full[n-d, cost-(2*n-d)] += 1
    print('ambient actor span', n, 'polar rank', rank, 'all states', len(states),
          'exceptional skips', skips, 'full-span counts (h, excess)', sorted(full.items()))
    return len(states)


print('Python', sys.version.split()[0])
print('States checked', sum(breadth_first(n, r) for n in range(5)
                            for r in range(0, n+1, 2)))
