"""Replay projected addresses, all shifts of length-N blocks and exact distances."""
from collections import Counter
from fractions import Fraction
import sys

if not __debug__:
    raise RuntimeError("Run with assertions enabled.")

F, C, R = 286, 8, 512
N = (F + C) * R
YES = 8*R - 1


def template(layers, transfer, miss):
    """Return (name, reference rank) at each projected tick."""
    blocks = [0, 1] + [2 + (j-2) % (F-2) for j in range(2, C*layers)]
    quota = [layers + transfer, layers - transfer] + [layers]*(F-2)
    left = Counter(blocks)
    assert set(left) == set(range(F))
    out = []
    for j, f in enumerate(blocks):
        r, v = divmod(j, C)
        if miss and (r, v) == (4, 0):
            r = 2
        out.append((F+v, r))
        length = quota[f] - (left[f]-1)
        assert length >= 1
        out.extend([(f, r)]*length)
        quota[f] -= length
        left[f] -= 1
    assert set(quota) == {0} and len(out) == (F+C)*layers
    return out


def crossing(necklace):
    count = Counter(i for i, _ in necklace)
    signed = Counter((i, u) for i, u in necklace if i >= F)
    Y = Counter()
    for i, u in necklace:
        # Flats 0 and 1 belong to the 269 aligned copies.
        y = int(i >= 269) if i < F else ((i-F).bit_count()+(u >> 6).bit_count()) % 2
        Y[i] += 1-2*y
    assert len(signed) == C*R and set(Y[F+v] for v in range(C)) == {0}
    d = abs(Fraction(sum(Y.values()), len(necklace)))
    U = Fraction(sum(count[i] for i in range(F, F+C)), len(necklace))
    assert (d, U, d*d+U) == (Fraction(6,7), Fraction(4,147), Fraction(16,21))
    return sorted(Counter(signed.values()).items())


def analyze(label, K, cycles):
    # Each projected slot gives one legal actor, next memory and no rank test.
    table = {}
    counts = Counter()
    starts = []
    for layers, transfer, miss, delta in cycles:
        a = template(layers, transfer, miss)
        keys = []
        for i, u in a:
            keys.append((i, counts[i]))
            counts[i] += 1
        for t, key in enumerate(keys):
            i, u = a[t]
            h = (t+1) % len(keys)
            j, w = a[h]
            w ^= delta if h == 0 else 0
            if i == j:
                assert i < F and u == w
                actor = ((i+1) % F, F, 0)
            else:
                actor = (min(i,j), max(i,j), u ^ w)
            assert key not in table
            table[key] = (actor, keys[h][1])
        starts.append((keys[0], a, delta))
    assert len(table) == K*(F+C) and set(counts.values()) == {K}
    for start, a, delta in starts:
        key, u = start, 0
        marks = []
        for t in range(2*len(a)):
            i, _ = key
            assert a[t % len(a)] == (i, u ^ (delta if t >= len(a) else 0))
            marks.append((i, u))
            (f, v, k), l = table[key]
            assert 0 <= f < F <= v < F+C and 0 <= k < R
            j = v if i == f else (f if i == v else i)
            if i != j:
                u ^= k
            key = j, l
        assert (key, u) == (start, 0)
        assert len(marks) in (N, 2*N)
        hist = crossing(marks)
        # Each curve is periodic in the projected name list at lag N.
        # With fixed counts by name, X=number of yes ticks takes extrema
        # by fixing the punctured curve and varying the seven other names.
        vis = Counter(i for i, _ in marks[:N])
        flat = sorted(vis[f] for f in range(F))
        assert all(vis[i] == R for i in range(F,F+C))
        assert all(marks[t][0] == marks[(t+N) % len(marks)][0] for t in range(len(marks)))
        lower = sorted(vis.values())[:7]
        upper = sorted(vis.values())[-7:]
        assert sum(lower) == sum(flat[:7]) and sum(upper) == sum(flat[-7:])
        slots = Counter(m for m in marks[:N] if m[0] >= F)
        density = Counter(slots[F+v, u] for v in range(C) for u in range(R))
        start_density = density.copy()
        max_removed, min_removed = 0, R
        for t, old in enumerate(marks):
            support = [k for k, n in density.items() if n]
            max_removed = max(max_removed, max(support))
            min_removed = min(min_removed, min(support))
            new = marks[(t+N) % len(marks)]
            if old[0] >= F:
                for m, change in ((old, -1), (new, 1)):
                    density[slots[m]] -= 1
                    slots[m] += change
                    assert slots[m] >= 0
                    density[slots[m]] += 1
        assert density == start_density
        dist = min(R+sum(lower)-max_removed, N-(R+sum(upper)-min_removed))
        if label == 'optimum':
            assert dist == YES and min_removed == max_removed == 1
        if label == 'one less':
            assert dist == YES-1 and (min_removed,max_removed) == (0,2)
            assert hist == [(1,2),(2,4092),(3,2)]
        if label == 'identification':
            assert dist == YES-510 and min_removed == max_removed == 1
            assert flat[0] == 2 and flat[-1] == 1022 and sum(flat[:2]) >= 2
        print(label, 'K', K, 'windows', len(marks), 'flat extrema', (flat[0], flat[-1]),
              'rank/window extrema', (min_removed, max_removed),
              'distance to constants', dist, 'full-return signed histogram', hist)


print('Python', sys.version.split()[0], 'N', N, 'sharp relative distance', Fraction(YES,N))
analyze('optimum', 256, [(256, 0, False, 256)])
analyze('one less', 512, [(512, 0, True, 1)])
analyze('identification', 512, [(256, 255, False, 256), (256, -255, False, 256)])
print('PASS')
