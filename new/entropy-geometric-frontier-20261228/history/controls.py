"""Independent finite controls for the written derivations. No third-party packages."""
from collections import Counter
from fractions import Fraction as Q
from itertools import permutations, product
from math import log2

if not __debug__:
    raise SystemExit('Run without -O')


def dot(a, b):
    return (a & b).bit_count() % 2


def actors(m):
    q = 1 << m
    space = tuple(product(range(q), repeat=2))

    def turn(y, z, a, c):
        if dot(a, z) ^ dot(c, y):
            return y ^ a, z ^ c
        return y, z

    known, hidden = Counter(), Counter()
    for (y, z), (a, c) in product(space, repeat=2):
        o, w = turn(y, z, a, c)
        assert turn(o, w, a, c) == (y, z)
        known[o, a, c, y] += 1
        hidden[o, y] += 1
    for o, y in space:
        assert hidden[o, y] == q*q*(q+1 if o == y else 1)//2
        for a, c in space:
            assert known[o, a, c, y] == q*(int(o == y)+int(o ^ a == y))//2
    # Feedback reads successive original hidden bits and restores the profile.
    for y, z in space:
        o, w, da, dc, learned = y, z, 0, 0, 0
        for i in range(m):
            a = 1 << i
            c = next(c for c in range(q) if dot(da, c) ^ dot(dc, a)) if da else 0
            new_o, w = turn(o, w, a, c)
            changed = int(o != new_o)
            learned |= (changed ^ dot(c, o) ^ dot(a, dc)) << i
            if changed:
                da, dc = da ^ a, dc ^ c
            o = new_o
        assert learned == z and turn(o, w, da, dc) == (y, z)
    # Here the subspace of forced questions has last coordinate zero.
    for y, z in space[1:]:
        assert sum(turn(y, z, a, c)[1] == 0 for a, c in space) == (q if z else q*q)//2
    # Check label-dependent linear supplements by all nonzero differences.
    for k in range(1, m):
        H = 1 << k
        groups = [list(range(1, H))]
        for b in range(H, q, H//2):
            groups.append(list(range(b, b+H//2)))
        assert len(groups) == 2**(m-k+1)-1
        for i, group in enumerate(groups):
            def code(y):
                if i == 0:
                    return y % H
                return y % (H//2) + (H//2)*dot(1 << (group[0].bit_length()-1), y)

            for o in range(q):
                assert len({code(o ^ a) for a in [0] + group}) == 1+len(group)
    print('Actor pairs', m, 'input-actor cases', len(space)**2, 'outside entry', Q(1, 2*q))


def cycles(k):
    n, solutions, reverse = 1 << k, 0, 0
    for h in range(1 << (n//2)):
        x, path = 0, []
        while True:
            path.append(x)
            first, tail = divmod(x, n//2)
            x = 2*tail + (first ^ ((h >> tail) & 1))
            if x == 0:
                break
        if len(path) == n:
            solutions += 1
            reverse += all((path[j] ^ path[j+n//2]) == n-1 for j in range(n//2))
    assert solutions == 2**(n//2-k) and reverse == (k == 2)
    print('Window', k, 'full cycles', solutions, 'with half reversal', reverse)


def persistence():
    count = 0
    for n in range(2, 13):
        for bits in product((0, 1), repeat=n):
            for m in range(1, n//2 + 1):
                if not all((b,)*m in {(bits+bits)[i:i+m] for i in range(n)} for b in (0, 1)):
                    continue
                count += 1
                errors = sum(bits[i] != bits[i-m] for i in range(n))
                assert errors >= 2*m
                if bits == (0,)*m + (1,)*(n-m):
                    assert errors == 2*m
    print('Cyclic word-length/persistence cases through 12 with both runs', count)
    for name, p, q in [('periodic', Q(1), Q(1, 2)), ('geometric', Q(1, 3), Q(1, 4)),
                       ('even', Q(1, 2), Q(1, 2))]:
        # From first state advance. From second flip to opposite first with
        # probability p. Otherwise return to same first (even) or stay.
        pi = [q/2, (1-q)/2]*2
        check = [Q(0)]*4
        for i in (0, 2):
            check[i+1] += pi[i]
            check[2-i] += pi[i+1]*p
            check[i+(name != 'even')] += pi[i+1]*(1-p)
        assert pi == check
        print('Four-state', name, 'change', p*(1-q), 'storage', -sum(x*log2(x) for x in pi))


def selectors():
    def top(labels, r):
        coef = [int(i == r) for i in labels]
        for bit in [1, 2, 4]:
            for i in range(8):
                if i & bit:
                    coef[i] ^= coef[i ^ bit]
        assert not coef[7]
        return tuple(i for i in (3, 5, 6) if coef[i])

    maps = set(permutations((0, 0, 1, 1, 2, 2, 3, 3)))
    single, common = 0, 0
    for labels in maps:
        t = [top(labels, r) for r in range(4)]
        if all(len(x) == 1 for x in t):
            single += 1
            if len(set(t)) == 1:
                common += 1
                mask, = t[0]
                assert len({(i & mask, r) for i, r in enumerate(labels)}) == 4
    assert (len(maps), single, common) == (2520, 216, 72)
    print('Balanced panels', len(maps), 'single top monomials', single, 'also common', common)


if __name__ == '__main__':
    for m in (1, 2, 3):
        actors(m)
    for k in range(2, 6):
        cycles(k)
    persistence()
    selectors()
    print('PASS')
