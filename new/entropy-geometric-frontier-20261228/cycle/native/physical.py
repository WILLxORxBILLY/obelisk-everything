"""Compile a fair nine-bit cycle to fixed F18 words. Standard-library replay."""
from pathlib import Path
from hashlib import sha256
import csv
import json
import sys

if not __debug__:
    raise RuntimeError('This proof needs assertions')
root = Path(__file__).resolve().parent
study = root.parent.parent
K = 9
N = 1 << K
ALL = (1 << N) - 1
PUBLIC = (1 << 12) - 1
samples = ('Boost', 'Tail')


def tables(native=None):
    # Independent local reconstruction. Indices are in source case order.
    rows = {n: {} for n in samples}
    for i in range(16):
        r, l, x, y = [i >> j & 1 for j in range(4)]
        d = dict(x=x, y=y, xp=x, yp=y, r=r, l=l, rp=r ^ x ^ y,
                 lp=l ^ x, dr=x ^ y, dl=x, zero=0)
        for key, val in d.items():
            rows['Boost'].setdefault(key, []).append(val)
    for i in range(8):
        n, g, z = [i >> j & 1 for j in range(3)]
        d = dict(n=n, g=g, saved=z, top=n ^ g, np=n, gp=1 ^ g,
                 savedp=z ^ n ^ g, topp=n ^ g ^ 1, public=1,
                 privateBit=1, clean=0, zero=0)
        for key, val in d.items():
            rows['Tail'].setdefault(key, []).append(val)
    if native is None:
        return rows
    for name, cols in rows.items():
        for c, v in cols.items():
            assert native[name][c] == v
    return native


def rank(vectors):
    pivots = {}
    for u in vectors:
        while u:
            i = u.bit_length()
            if i not in pivots:
                pivots[i] = u
                break
            u ^= pivots[i]
    return len(pivots)


def bit(x):
    return x.bit_count() & 1


def shift(word, j):
    return (((word << N) | word) >> j) & ALL


def chain(text):
    assert len(text) == N and set(text) == set('01')
    word = int(text[::-1], 2)
    shifts = [shift(word, t) for t in range(N)]
    windows = [v & (N - 1) for v in shifts]
    assert sorted(windows) == list(range(N))
    r = rank(shifts)
    col = word
    J = []
    while col:
        J.append(col)
        col ^= shift(col, 1)
    assert len(J) == rank(J) == r and J[-1] == ALL
    assert J[-2] ^ shift(J[-2], 1) == ALL and r >= K + 3
    return r, J, windows


def public(q, address):
    # q in chronological order, first sign is its low bit.
    x = (q >> 1 & 63) | ((q >> 7) << 10)
    x |= ((address ^ x ^ (x >> 3)) & 7) << 6
    x |= ((q & 1) ^ bit(x)) << 9
    assert ((x ^ (x >> 3) ^ (x >> 6)) & 7) == address and bit(x) == q & 1
    return x


def check_packet(windows):
    src = study / 'signed' / 'atlas' / 'partition1.csv'
    assert sha256(src.read_bytes()).hexdigest() == 'b69e3d999544d48bc18b202231842afa1ebbffd2150b0ee0c89b5ee078fea5bb'
    with src.open() as f:
        rows = [tuple(map(int, row[:4])) for row in list(csv.reader(f))[1:]]
    assert len(rows) == 4382 and sum(c for i, j, s, c in rows) == 150528
    assert rows[:286] == [(j, 0, 1 if j < 269 else -1, 512) for j in range(286)]
    ids = set()
    for a in range(8):
        for q in windows:
            x = public(q, a)
            ids.add(x)
            assert rows[286 + a * N + q] == (286 + a, q, (-1)**bit(x), 1)
    assert ids == set(range(4096))


def compile_trace(text, alternating, local):
    r, J, windows = chain(text)
    check_packet(windows)
    # Physical positions [0,d) leaves, [d,2d) listeners, then s,h,t.
    f = r - K - 1 - int(alternating)
    d = 12 + f
    mask = (1 << d) - 1
    s, h, t = (1 << (2*d+j) for j in range(3))

    def row(x):
        y = ((x & mask) << d) ^ (x >> d & mask)
        if x & s:
            y ^= PUBLIC
        if bit(x & PUBLIC):
            y ^= s
        if x & h:
            y ^= t
        if x & t:
            y ^= h
        return y

    def probe(j):
        if j < K:
            raw = [PUBLIC] + [1 << i for i in (0, 1, 2, 3, 4, 5, 10, 11)]
            out = 0
            for i, v in enumerate(raw):
                if i & j == i:
                    out ^= v
            return out << d
        if j < K + f:
            return 1 << (d + 12 + j - K)
        return s ^ t if alternating else h

    def target(i):
        if i >= K:
            return 1 << (12 + i - K)
        q = sum(1 << j for j in range(K) if i & j == i)
        return public(q, 0) ^ (h if i == 0 else 0)

    pairs = [(target(i), probe(i + 1)) for i in range(K + f)]
    actors = [a for u, v in pairs for a in (v, u ^ v)] + ([h] if alternating else [])
    assert len(actors) == 2*r - 2 - int(alternating)
    assert rank(map(row, actors)) == len(actors)
    for a, b in pairs:
        assert not bit(row(a) & b)
    ops = [(a, row(a)) for a in actors]
    assert all(not bit(a & z) for a, z in ops)
    # Inert flats project to zero on this complete active summand.
    assert all(not bit(0 & z) for _, z in ops)

    def turn(x, op):
        a, m = op
        return x ^ a if bit(x & m) else x

    def point(a, j):
        q = windows[j]
        extra = sum(((J[K+i] >> j) & 1) << (12 + i) for i in range(f))
        g = (q & 1) ^ ((J[-2] >> j) & 1 if alternating else 0)
        return s ^ t ^ public(q, a) ^ extra ^ (g*h)

    L, T = (local[name] for name in samples)
    for a in range(8):
        orbit = [point(a, j) for j in range(N)]
        profiles = list(map(row, orbit))
        assert rank(profiles) == rank(orbit) == r
        pub = PUBLIC | (PUBLIC << d) | s
        assert rank(x & pub for x in profiles) == K + 1
        assert rank(x & ~pub for x in profiles) == f + 2
        assert rank(row(x ^ y) for x, y in zip(orbit, orbit[1:] + orbit[:1])) == r - 1
        fired = [False] * len(ops)
        for j, (x, z) in enumerate(zip(orbit, profiles)):
            assert (1 if z & s else 0) == int(text[j])
            assert all(bit(z & y) == (int(alternating) & (j ^ k)) for k, y in enumerate(orbit))
            y = x
            for i, (u, v) in enumerate(pairs):
                # Direct transvection product vs native local addition.
                # The two increments in Boost ignore the spectator coordinates.
                m1, m2 = ops[2*i], ops[2*i+1]
                by = bit(m1[1] & y)
                ax = bit((m1[1] ^ m2[1]) & y)
                assert ax == 0 and by == (J[i+1] >> j) & 1
                code = 4*ax + 8*by
                pred = y ^ (u * L['dr'][code]) ^ (v * L['dl'][code])
                mid = turn(y, m1)
                fired[2*i] |= mid != y
                y = turn(mid, m2)
                fired[2*i+1] |= mid != y
                assert y == pred
            if alternating:
                n = bit(y & PUBLIC)
                g = int(bool(y & h))
                before = (J[-3] >> j) & 1
                code = n + 2*g + 4*before
                y = turn(y, ops[-1])
                fired[-1] |= int(bool(y & h)) != g
                assert (bit(y & PUBLIC), int(bool(y & h)), int(bool(y & (1 << (d-1))))) == (
                    T['np'][code], T['gp'][code], T['savedp'][code])
            assert y == orbit[(j+1) % N]
            for op in reversed(ops):
                y = turn(y, op)
            assert x == y
        # Each single deletion fails on some phase. The remaining suffix
        # consists of reversible turns so a mismatch survives that suffix.
        assert all(fired)
        assert len({x & ~pub for x in orbit}) > 1
    # Delete just the final actor on a single call. The public bits agree
    # for one boundary. The first disagreement of the sign comes much later.
    error = turn(orbit[0], ops[-1]) ^ orbit[0]
    assert error and error & pub == 0
    for delay in range(r-1):
        assert bit(error & PUBLIC) == (delay == r-2)
        for op in ops:
            error = turn(error, op)
    print('Alternating' if alternating else 'Isotropic', 'r', r, 'private span', f+2,
          'storage', f, 'actors', len(actors), 'profile rank', rank(map(row, actors)),
          'cyclic shifts and undos', 4096, 'inert', 286)
    print('Single omissions detected', len(ops), 'first sign discrepancy for final omission after', r-2, 'further calls')
    return dict(mode='alternating' if alternating else 'isotropic', r=r, d=d,
                silent=f, privateSpan=f+2, initial=[hex(point(i, 0)) for i in range(8)],
                actors=[hex(x) for x in actors])


def replay(native=None):
    local = tables(native)
    prior = '--prior' in sys.argv
    if prior:
        text = ''.join(map(str, json.loads((study / 'gluing/trajectory.json').read_text())['trace']))
    else:
        text = (root.parent / 'winner.txt').read_text().strip()
    data = dict(trace=text, words=[compile_trace(text, alt, local) for alt in (True, False)])
    raw = json.dumps(data, indent=2) + '\n'
    print('Certificate SHA256', sha256(raw.encode()).hexdigest())
    if not prior:
        dst = root / 'words.json'
        if '--build' in sys.argv:
            dst.write_text(raw)
        assert dst.read_text() == raw
    print('PASS')


if __name__ == '__main__':
    replay()
