"""Statement I8: when the least number of I4 (a) is reached, and what the least observation then is.

tracker #226.  Agent-written 2026-11-14.  Candidate mathematics about the records' encoding; adopts nothing.

I8 (a).  Setting of I4 (a).  The least closed observation containing the masses of O and I has exactly
D_O + D_I + 3 numbers if and only if the (D_O+2)-th rate of change of the mass of O and the (D_I+2)-th rate of change
of the mass of I are combinations of the first D_O+1 rates of change of the one and the first D_I+1 of the other
(as readings of the pattern).

I8 (b).  It then has as a basis: the mass of O, and those D_O + D_I + 2 rates of change.

I8 (c).  The least number can be reached by an observation that is not a grouping of cells: five cells (two on one
side, two in the middle, one on the other side), 4 numbers.

Run:  python -B check_equality.py
"""
import random
import sys
from fractions import Fraction as F

from board import Tally, cells, sector, sector_rows, irreducible, radius, smallest_closed, rows_times, rank, is_closed
from exact import nullspace, matvec
from laws import rnd, depth_uniform_law, random_law
from check_lower_bound import layered_chain
from check_minimal_state import level_law, set_partitions


def criterion(Q, chi_o, chi_i, DO, DI):
    """The condition of I8 (a), computed from the law alone."""
    N = len(Q)
    f, g = [chi_o], [chi_i]
    for _ in range(DO + 2):
        f.append(rows_times([f[-1]], Q)[0])
    for _ in range(DI + 2):
        g.append(rows_times([g[-1]], Q)[0])
    base = f[1:DO + 2] + g[1:DI + 2]
    r = rank(base, N)
    return r == DO + DI + 2 and rank(base + [f[DO + 2]], N) == r and rank(base + [g[DI + 2]], N) == r, [chi_o] + base


def levelled_chain(rng, sizes_o, sizes_i, s_size, perturb=False):
    """Two sectors in levels joined through a middle set, with equal totals from each level to each neighbouring level."""
    names = [('S', 0, k) for k in range(s_size)]
    for d, sz in enumerate(sizes_o):
        names += [('O', d, k) for k in range(sz)]
    for d, sz in enumerate(sizes_i):
        names += [('I', d, k) for k in range(sz)]
    N = len(names)
    blk = lambda c: 'S' if c[0] == 'S' else (c[0], c[1])
    joined = lambda a, b: (a == 'S' and b != 'S' and b[1] == 0) or (b == 'S' and a != 'S' and a[1] == 0) or \
        (a != 'S' and b != 'S' and a[0] == b[0] and abs(a[1] - b[1]) == 1)
    Q = [[F(0)] * N for _ in range(N)]
    w = {}
    first = True
    for u, a in enumerate(names):
        groups = {}
        for v, b in enumerate(names):
            if v != u:
                groups.setdefault(blk(b), []).append(v)
        for B, vs in groups.items():
            if B == blk(a):
                rates = [rnd(rng) for _ in vs]
            elif joined(blk(a), B):
                if (blk(a), B) not in w:
                    w[(blk(a), B)] = rnd(rng)
                parts = [rnd(rng) for _ in vs]
                rates = [w[(blk(a), B)] * p / sum(parts) for p in parts]
                if perturb and first:
                    rates[0] += F(1, 7)
                    first = False
            else:
                continue
            for v, r in zip(vs, rates):
                Q[v][u] += r
                Q[u][u] -= r
    return names, Q


def sets_of(names):
    return ([t for t, c in enumerate(names) if c[0] == 'O'], [t for t, c in enumerate(names) if c[0] == 'S'],
            [t for t, c in enumerate(names) if c[0] == 'I'])


def five_cells():
    """Cells o0, o1 (one side; o1 touches only o0), s1, s2 (middle), i0 (other side).  Every rate positive."""
    names = ['o0', 'o1', 's1', 's2', 'i0']
    r = {('o1', 'o0'): 2, ('o0', 'o1'): 3, ('o0', 's1'): 1, ('o0', 's2'): 1, ('s1', 'o0'): 3, ('s2', 'o0'): 1,
         ('s1', 's2'): 1, ('s2', 's1'): 1, ('s1', 'i0'): 1, ('s2', 'i0'): 1, ('i0', 's1'): 1, ('i0', 's2'): 2}
    idx = {c: t for t, c in enumerate(names)}
    Q = [[F(0)] * 5 for _ in range(5)]
    for (x, y), val in r.items():
        Q[idx[y]][idx[x]] += F(val)
        Q[idx[x]][idx[x]] -= F(val)
    return names, Q


def main():
    T = Tally("check_equality")
    rng = random.Random(20261114)
    T.check("the irreducibility test can fail: two cells of which only one can reach the other; and it can pass: two cells that exchange",
            not irreducible([[F(-1), F(0)], [F(1), F(0)]]) and irreducible([[F(-1), F(2)], [F(1), F(-2)]]))
    print("I8 (a), (b)  the criterion and the basis")
    tested = eq = agree = 0
    for trial in range(700):
        names, Q = layered_chain(rng, [rng.randint(1, 2) for _ in range(rng.randint(1, 3))],
                                 [rng.randint(1, 2) for _ in range(rng.randint(1, 3))], rng.randint(1, 2))
        if not irreducible(Q):
            continue
        O, S, I = sets_of(names)
        DO, DI = radius(Q, O, S + I), radius(Q, I, S + O)
        co = [F(1) if t in O else F(0) for t in range(len(names))]
        ci = [F(1) if t in I else F(0) for t in range(len(names))]
        d = len(smallest_closed([co, ci], Q))
        c, _ = criterion(Q, co, ci, DO, DI)
        tested += 1
        eq += d == DO + DI + 3
        agree += (d == DO + DI + 3) == c
    T.check(f"{tested} irreducible random chains (exact): 'the least number is reached' and the criterion agree in every one "
            f"({eq} reach it)", tested >= 50 and agree == tested)
    ok = bad = 0
    for trial in range(40):
        sizes_o = [rng.randint(1, 3) for _ in range(rng.randint(1, 3))]
        sizes_i = [rng.randint(1, 3) for _ in range(rng.randint(1, 3))]
        for perturb in (False, True):
            names, Q = levelled_chain(rng, sizes_o, sizes_i, rng.randint(1, 2), perturb)
            O, S, I = sets_of(names)
            DO, DI = radius(Q, O, S + I), radius(Q, I, S + O)
            co = [F(1) if t in O else F(0) for t in range(len(names))]
            ci = [F(1) if t in I else F(0) for t in range(len(names))]
            K = smallest_closed([co, ci], Q)
            c, basis = criterion(Q, co, ci, DO, DI)
            if not perturb:
                ok += irreducible(Q) and len(K) == DO + DI + 3 and c and rank(K + basis, len(names)) == len(K) == len(basis)
            else:
                bad += (len(K) == DO + DI + 3) == c
    T.check("40 random chains with equal totals level by level: the least number is reached, the criterion holds, and the mass of O "
            "with the D_O+D_I+2 rates of change is a basis of the least observation", ok == 40)
    T.check("the same 40 with one rate changed: the two still agree", bad == 40)
    for n in (3, 4, 5):
        C = cells(n)
        O = [t for t, x in enumerate(C) if sector(x) == 'O']
        S = [t for t, x in enumerate(C) if sector(x) == 'S']
        I = [t for t, x in enumerate(C) if sector(x) == 'I']
        sec = sector_rows(n)
        res = []
        for Q in (depth_uniform_law(n, rng)[0], level_law(n, rng)[0], random_law(n, rng)):
            DO, DI = radius(Q, O, S + I), radius(Q, I, S + O)
            d = len(smallest_closed([sec[0], sec[2]], Q))
            res.append((d == DO + DI + 3, criterion(Q, sec[0], sec[2], DO, DI)[0]))
        T.check(f"n={n} on the board: a law the same all along the surface (links) and a law of I9 (paired moves) reach the least number "
                f"and satisfy the criterion; a law with every link at a random rate does neither",
                res == [(True, True), (True, True), (False, False)])
    print("I8 (c)  the least number reached by an observation that is not a grouping")
    names, Q = five_cells()
    co, ci = [F(1), F(1), F(0), F(0), F(0)], [F(0), F(0), F(0), F(0), F(1)]
    K = smallest_closed([co, ci], Q)
    v = [F(1), F(-1), F(1), F(-1), F(0)]
    is_mode = matvec(Q, v) == [F(-5) * a for a in v]
    missed = nullspace(K, 5)
    groupings = [p for p in set_partitions(list(range(5))) if len(p) == 4]
    closed_groupings = [p for p in groupings
                        if is_closed([[F(1) if t in blk else F(0) for t in range(5)] for blk in p], Q)]
    apart = [p for p in groupings if all(len({'OOSSI'[t] for t in blk}) == 1 for blk in p)]
    T.check("five cells, 12 moves between 6 of the 10 pairs of cells, every one at a positive rate, D_O = 1, D_I = 0: the least "
            "observation has 4 = D_O+D_I+3 numbers; the one pattern it misses is (1, -1, 1, -1, 0), a mode of the law with rate 5; "
            "the two groupings into 4 groups that keep the sectors apart are not closed, nor are the other eight",
            len(apart) == 2 and sum(1 for x in range(5) for y in range(5) if x != y and Q[y][x] > 0) == 12
            and irreducible(Q) and all(Q[y][x] >= 0 for x in range(5) for y in range(5) if x != y) and radius(Q, [0, 1], [2, 3, 4]) == 1
            and radius(Q, [4], [0, 1, 2, 3]) == 0 and len(K) == 4 and is_mode and len(missed) == 1
            and rank(missed + [v], 5) == 1 and len(groupings) == 10 and not closed_groupings and criterion(Q, co, ci, 1, 0)[0])
    print("    planted errors")
    Qb = [row[:] for row in Q]
    Qb[0][2] += F(1)
    Qb[2][2] -= F(1)
    T.planted("the five-cell example with one rate changed (it should need all 5 numbers)", len(smallest_closed([co, ci], Qb)) == 4)
    n = 4
    C = cells(n)
    O = [t for t, x in enumerate(C) if sector(x) == 'O']
    S = [t for t, x in enumerate(C) if sector(x) == 'S']
    I = [t for t, x in enumerate(C) if sector(x) == 'I']
    Qd = depth_uniform_law(n, rng)[0]
    sec = sector_rows(n)
    T.planted("the criterion with one rate of change too few on each side",
              criterion(Qd, sec[0], sec[2], radius(Qd, O, S + I) - 1, radius(Qd, I, S + O) - 1)[0])
    return 0 if T.summary() else 1


if __name__ == '__main__':
    sys.exit(main())
