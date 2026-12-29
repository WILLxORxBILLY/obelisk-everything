"""Compile blind selector tables from prescribed visits and replay all their ticks."""
from array import array
from collections import Counter
import sys

if not __debug__:
    raise RuntimeError("Enable assertions")

F, C, L = 286, 8, 256
N = F + C

def ceiling(a, b):
    return (a + b - 1) // b

def capacity(d):
    h = 1 << max(0, d - 1)
    k = max(L, ceiling(F*h, C))
    exact = L * ceiling(k, L)
    return h, k, exact

def blocks(d, k, mode):
    """Each yield is (name, reference rank, length)."""
    h, minimum, _ = capacity(d)
    assert k >= minimum
    for t in range(C*k):
        v = F + t % C
        j = t // C
        u = j % L
        if mode == "extreme":
            u = j if j < L else L * (((j % L) >> 6).bit_count() % 2)
        if mode == "edit" and v == F and j == 1:
            u = 0
        yield v, u, 1
        f = t % F
        b = t // F
        q = ceiling(C*k - f, F)
        assert h <= q <= k
        # Split each projected flat-rank quota among repeated visits.
        rank = b % h
        nr = ceiling(q - rank, h)
        quota = ceiling(k - rank, h)
        length = ceiling(quota - (b // h), nr)
        assert length > 0
        yield f, rank, length

def check_blocks(d, k):
    h, _, _ = capacity(d)
    count = [Counter() for _ in range(N)]
    for i, u, n in blocks(d, k, "even"):
        count[i][u] += n
    for i, row in enumerate(count):
        assert sum(row.values()) == k
        assert set(row) == set(range(h if i < F else L))
        if k % L == 0:
            assert len(set(row.values())) == 1

def compile_table(d, k, mode):
    # Address = name*k + slot number. Pack each output into four integers.
    rows = [array('H', [65535]) * (N*k) for _ in range(4)]
    seen = [0] * N
    visits = iter(blocks(d, k, mode))
    i, u, length = next(visits)
    assert (i, u, length) == (F, 0, 1)
    # Exit the last flat to the initial address with a high-bit flip.
    for j, r, n in visits:
        install(rows, k, seen, i, u, length, j, r)
        i, u, length = j, r, n
    install(rows, k, seen, i, u, length, F, L)
    assert set(seen) == {k}
    return rows

def install(rows, k, seen, i, u, n, j, r):
    assert i != j and min(i,j) < F <= max(i,j)
    for a in range(n):
        key = i*k + seen[i]
        assert seen[i] < k and rows[0][key] == 65535
        seen[i] += 1
        if a+1 == n:
            f, v, shift, dest = min(i,j), max(i,j), u ^ r, seen[j] % k
        else:
            assert i < F
            f, v, shift, dest = (i+1) % F, F, 0, seen[i]
        assert dest < k
        rows[0][key] = f
        rows[1][key] = v
        rows[2][key] = shift
        rows[3][key] = dest

def replay(k, mode, rows):
    # Only the four output columns of the blind program are used here.
    fs, vs, shifts, slots = rows
    counts = [[0] * (2*L) for _ in range(N)]
    visited = bytearray(N*k)
    i, u, s = F, 0, 0
    moves = 0
    for lap in range(2):
        for _ in range(N*k):
            key = i*k + s
            assert visited[key] == lap
            visited[key] += 1
            counts[i][u] += 1
            f, v, a, s = fs[key], vs[key], shifts[key], slots[key]
            assert f < F <= v < N and a < 2*L and s < k
            if i == f:
                i, u = v, u ^ a
                moves += 1
            elif i == v:
                i, u = f, u ^ a
                moves += 1
            else:
                assert i < F
        assert (i, u, s) == (F, L if lap == 0 else 0, 0)
    assert set(visited) == {2} and moves == 4*C*k
    assert all(sum(row) == 2*k and min(row) >= 1 and row[:L] == row[L:] for row in counts)
    assert all(sum(c for u, c in enumerate(row) if (u>>6).bit_count()%2) == k
               for row in counts[F:])
    signature = Counter(c for row in counts[F:] for c in row)
    if mode == 'even':
        q, r = divmod(k, L)
        assert signature == Counter({q: 2*C*(L-r), q+1: 2*C*r})
    elif mode == 'extreme':
        assert signature == Counter({1: 510*C, k-255: 2*C})
    elif mode == 'edit':
        assert signature == Counter({35: 2, 36: 4092, 37: 2})
    if k == 9216:
        assert all(set(row) == {36} for row in counts[:F])
    print('K', k, mode, 'ticks', 2*N*k, 'moves', moves,
          'signed histogram', sorted(signature.items()))

def compare(x, y):
    # Check all actions have identical visible and high-parity effects.
    assert x[0] == y[0] and x[1] == y[1] and x[3] == y[3]
    assert all(((a ^ b) >> 6).bit_count() % 2 == 0 for a,b in zip(x[2],y[2]))
    return sum(a != b for a,b in zip(x[2],y[2]))

print('Python', sys.version.split()[0])
print('tested bits, projected blocks per flat required, minimum K, minimum K with ratio')
for d in range(10):
    h, k, exact = capacity(d)
    assert k == L or C*k == F*h
    assert (k % L == 0) == (d <= 3)
    print(d, h, k, exact)
    check_blocks(d, k)
    check_blocks(d, exact)
for k, alternate in [(9152, 'extreme'), (9216, 'edit')]:
    first = compile_table(9, k, 'even')
    replay(k, 'even', first)
    second = compile_table(9, k, alternate)
    replay(k, alternate, second)
    changes = compare(first, second)
    if alternate == 'edit':
        assert changes == 2
    print('changed actor choices preserving comparison', changes)
    del first, second
print('PASS')
