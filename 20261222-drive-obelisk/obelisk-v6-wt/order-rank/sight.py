#!/usr/bin/env python3
"""Exact finite checks for sight.md. Python 3.9+, no dependencies or imported data."""
from collections import Counter
from itertools import product
from math import comb


def bitcount(n):
    return bin(n).count("1")


def parity(n):
    return bitcount(n) % 2


def rank_basis(rows):
    pivots = {}
    for f in rows:
        while f:
            i = f.bit_length() - 1
            if i not in pivots:
                pivots[i] = f
                break
            f ^= pivots[i]
    return tuple(pivots.values())


def subspaces(n):
    seen = set()
    todo = [frozenset([0])]
    while todo:
        U = todo.pop()
        if U in seen or len(U) == n:
            continue
        seen.add(U)
        for x in range(n):
            if x not in U:
                todo.append(U | {x ^ u for u in U})
    return sorted(seen, key=lambda u: (len(u), sorted(u)))


def plus(U, V):
    return frozenset(u ^ v for u in U for v in V)


def differences(f, actions):
    # All fiber-shifts for one stock have disjoint supports across fibers.
    # Their changes on a cut add, so one-fiber actions suffice at each step.
    for swaps in actions:
        delta = 0
        for i, j in swaps:
            if (f >> i ^ f >> j) & 1:
                delta |= (1 << i) | (1 << j)
        yield delta


def grow(basis, actions):
    return rank_basis(list(basis) + [g for f in basis for g in differences(f, actions)])


def all_stocks(d):
    n = 1 << d
    universe = (1 << n) - 1
    k = d // 2
    mask = (1 << k) - 1

    def bit(x, y):
        return parity(((x & mask) & (y >> k)) ^ ((y & mask) & (x >> k)))

    def stock(U):
        A = frozenset(x for x in range(n) if not any(bit(x, u) for u in U))
        R = U & A
        probes = [sum(bit(x, u) << x for x in range(n)) for u in U]
        shifts = []
        for c in range(n):
            fiber = {c ^ a for a in A}
            if min(fiber) == c:
                for r in R - {0}:
                    shifts.append(tuple((x, x ^ r) for x in fiber if x < x ^ r))
        return A, R, probes, shifts

    stocks = [stock(U) for U in subspaces(n)]
    assert len(stocks) == {2: 4, 4: 66}[d]
    counts = Counter()
    full = 0
    for (A, R, p, g), (C, S, q, h) in product(stocks, repeat=2):
        K = A & C
        ell = d - (len(K).bit_length() - 1)
        a, b = (len(L).bit_length() - len(K).bit_length() for L in (A, C))
        r, s = bool(R - K), bool(S - K)
        if r and s:
            final = n // len(K) - n // len(plus(plus(K, R), S))
            first = n // len(A) + n // len(C) - n // len(plus(A, C))
        elif r or s:
            first = final = n // len(A) + a if r else n // len(C) + b
        else:
            first = final = ell + 1
        basis = rank_basis([universe] + p + q)
        ranks = [len(basis)]
        for _ in range(3):
            basis = grow(basis, g + h)
            ranks.append(len(basis))
        assert ranks == [ell + 1, first, final, final], (d, A, C, ranks)
        counts[int(r) + int(s), ranks.index(final)] += 1
        full += int(final == n - 1)
        if d >= 4:
            assert (final == n - 1) == (A == R and C == S and len(K) == 1 and len(A) == len(C) == 1 << k)
    print(f"d={d}  {len(stocks)**2} ordered proper stock pairs  {full} full")
    for (active, depth), count in sorted(counts.items()):
        print(f"  active={active}  first stable depth={depth}  pairs={count}")


class Compiler:
    """An address is a + m*b. U occupies low bits, V high bits."""
    def __init__(self, k):
        self.k = k
        self.m = m = 1 << k
        self.X = tuple(range(m*m))
        self.swap = tuple(((x % m) << k) | (x >> k) for x in self.X)
        self.bits = tuple(parity(x) for x in self.X)

    def B(self, x, y):
        return self.bits[x & self.swap[y]]

    def pulse(self, v, y):
        # J_v(y) = tau_v(y) + y, applied pointwise.
        return tuple(a if self.B(a, b) else 0 for a, b in zip(v, y))

    def fixed(self, u):
        return (u,) * len(self.X)

    def slice_shift(self, high, target, u):
        # Translate a by u on b=target (high=False), or vice versa.
        k = self.k
        assert 0 < target < self.m and 0 < u < self.m and parity(target & u)
        shift = k if high else 0
        pivot = u & -u
        h = self.X
        cost = 0
        for i in range(k):
            t = 1 << i
            if t != pivot:
                assert len(set(h)) > 1
                ph = self.pulse(h, self.fixed(t << shift))
                cost += 1
                h = ph if target & t else tuple(x ^ y for x, y in zip(h, ph))
        offset = self.pulse(self.fixed(u << shift), h)
        gate = tuple(x ^ y for x, y in zip(self.X, offset))
        assert cost == k - 1
        assert all(gate[x] == (x ^ (u << shift) if
                   ((x >> (k - shift)) % self.m) == target else x) for x in self.X)
        assert all(gate[gate[x]] == x for x in self.X)
        return gate, cost

    def free_flip(self, v):
        return tuple(x ^ (v if self.B(x, v) else 0) for x in self.X)

    def cut(self, probe, *gates):
        # Gates listed in evaluation order. All outputs are actual balanced cuts.
        f = tuple(self.B(x, probe) for x in self.X)
        for gate in reversed(gates):
            f = tuple(f[gate[x]] for x in self.X)
        assert sum(f) * 2 == len(self.X)
        return sum(b << i for i, b in enumerate(f))

    def two_layers(self, dual):
        m = self.m
        probe = m if dual else 1
        zero = [(1 << (m*m)) - 1, self.cut(probe)]
        one = zero.copy()
        two = []
        for a in range(1, m):
            v = next(v for v in range(1, m, 2) if parity(a & v))
            g, cost = self.gates[not dual, a, v]
            one.append(self.cut(probe, g))
            for (high, b, u), (h, second) in self.gates.items():
                if high == dual:
                    assert cost + second == 2*self.k - 2
                    two.append(self.cut(probe, h, g))
        return zero, one, one + two

    def verify(self):
        m = self.m
        n = m*m
        self.gates = {(high, b, u): self.slice_shift(high, b, u)
                      for high in (False, True) for b in range(1, m)
                      for u in range(1, m) if parity(b & u)}
        zero, one, two = self.two_layers(False)
        _, dual_one, dual = self.two_layers(True)
        # Pull an independent subset of actual cuts through every free V flip.
        # Pivot reduction here selects original cuts, not synthetic queries.
        pivots, originals = {}, []
        for original in two:
            row = original
            while row:
                i = row.bit_length() - 1
                if i not in pivots:
                    pivots[i] = row
                    originals.append(original)
                    break
                row ^= pivots[i]
        three = two.copy()
        for v in range(1, m):
            gate = self.free_flip(m*v)
            for f in originals:
                if f != zero[0]:
                    g = sum(((f >> gate[x]) & 1) << x for x in self.X)
                    assert bitcount(g) * 2 == n
                    three.append(g)
        ranks = [len(rank_basis(rows)) for rows in (zero, one, two, three)]
        assert ranks == [2, m+1, n-m+1, n-1]
        assert len(rank_basis(two + dual)) == n-1
        print(f"d={2*self.k}  {len(self.gates)} compiled slice shifts  "
              f"variable flips per shift={self.k-1}")
        print(f"  single probe depth 0..3 ranks {ranks}  two probes by depth 2 rank {n-1}")
        print(f"  maximum variable flips per query={2*self.k-2}")
        # Actual basis schedules, using cumulative ranks with the free constant.
        d = 2*self.k
        linear = [zero[0]] + [self.cut(1 << i) for i in range(d)]
        both = [len(rank_basis(rows)) for rows in
                (linear, linear + one + dual_one, linear + two + dual)]
        assert both == [d+1, 2*m-1, n-1]
        for label, steps, target in (("all", both, 2*n-2*m-d-2), ("fixed", ranks, 2*n-7)):
            profile = [r-prev for prev, r in zip([1] + steps, steps)]
            cost = sum(i*c for i, c in enumerate(profile))
            assert sum(profile) == n-2 and cost == target
            print(f"  {label} probes  basis counts by depth {profile}  total layers={cost}")
        # Every L-shaped corner, using direct translations without a cost bound.
        corners = 0
        for x in self.X:
            a, b = x % m, x // m
            for u in range(1, m):
                h = tuple(y ^ u if y // m == b else y for y in self.X)
                for v in range(1, m):
                    g = tuple(y ^ (m*v) if y % m == a else y for y in self.X)
                    comm = tuple(h[g[h[g[y]]]] for y in self.X)
                    supp = {y for y in self.X if comm[y] != y}
                    assert supp == {x, x ^ u, x ^ (m*v)}
                    assert comm[comm[comm[x]]] == x
                    corners += 1
        print(f"  {corners} corner commutators checked, all 3-cycles")
        if m == 4:
            self.small_group()


    def small_group(self):
        m = self.m
        # H1 V H2 is conjugate to V H2 H1, and the reverse case is dual.
        H = [tuple(x ^ mask[x // m] for x in self.X)
             for mask in product(range(m), repeat=m)]
        V = [tuple(self.swap[h[self.swap[x]]] for x in self.X) for h in H]
        supp = Counter(sum(v[h[x]] != x for x in self.X) for h in H for v in V)
        assert supp[0] == 1 and min(set(supp) - {0}) == m
        print(f"  {len(H)*len(V)} layer pairs, least nonzero support through depth 3 is {m}")
        start = self.cut(1)
        seen, todo = {start}, [start]
        # Single-slice generators for each layer.
        generators = [g for g in H + V if sum(x != g[x] for x in self.X) == m]
        while todo:
            f = todo.pop()
            for g in generators:
                y = sum(((f >> g[x]) & 1) << x for x in self.X)
                if y not in seen:
                    seen.add(y)
                    todo.append(y)
        assert len(seen) == comb(m*m, m*m//2)
        print(f"  orbit of one fixed cut contains all {len(seen)} balanced cuts")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    for d in (2, 4):
        all_stocks(d)
    for k in (2, 3, 4):
        Compiler(k).verify()
    print("All finite checks passed.")
