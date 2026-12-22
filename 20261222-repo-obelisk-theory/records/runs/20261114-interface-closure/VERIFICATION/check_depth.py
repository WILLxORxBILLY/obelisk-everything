"""Statements I3 and I8: the depth observation, a state with exchange that is not zero.  tracker #226.

Agent-written 2026-11-14.  Candidate mathematics about the records' encoding; adopts nothing.

The depth observation keeps one number for each depth m = i - j: how much sits on the cells whose two indices
differ by m (2n - 1 numbers out of n^2).  I3: it is closed for a law exactly when, for every depth m and every
change of depth, the total rate at which a cell of depth m moves to that other depth is the same for all cells
of depth m ("the law is the same all along the surface in how it changes depth").  The depth masses then follow
a chain on the depths.  I8: for such a law of links that is irreducible, the depth observation is spanned by the
surface mass and the first n - 1 time-derivatives of the outside mass and of the inside mass.

What is checked, exactly (fractions):
  - the solution space of "the depth observation is closed" equals the family, for links (n = 2..6), for links
    with the direct exchange across the surface row (n = 2..5) and for links with all paired moves (n = 2..5);
  - the law of the depth masses, entry by entry;
  - the explicit example on three bands (links only, every rate positive, the two sides different);
  - I8 for n = 3..6;
  - three planted errors.

Run:  python -B check_depth.py [nmax]      (default 6)
"""
import random
import sys
from fractions import Fraction as F

from board import (Tally, cells, depth, variables, generator, closing, is_closed, irreducible, depth_rows, sector_rows,
                   smallest_closed, rows_times, rank, nullspace, same_span)
from laws import depth_uniform_law, rnd

NMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 6


def uniform_family(n, paired=False, swaps_only=False, error=None):
    """The laws in which, for every depth m and every change of depth dm, the total rate from a cell of depth m to
    depth m + dm is the same for all cells of depth m.  Computed from that definition (a null space), not from the
    solver."""
    V = variables(n, paired, swaps_only)
    C = cells(n)
    rows = []
    for m in range(-(n - 1), n):
        layer = [x for x in C if depth(x) == m]
        for dm in (-2, -1, 1, 2):
            for x in layer[1:]:
                row = [F(0)] * len(V)
                for t, (a, lab, y) in enumerate(V):
                    if depth(y) - m == dm:
                        if a == layer[0]:
                            row[t] += 1
                        if a == x:
                            row[t] -= 1
                rows.append(row)
    if error == 'move_by_move':                      # too small: every single move's rate the same along the layer
        rows = []
        for m in range(-(n - 1), n):
            layer = [x for x in C if depth(x) == m]
            for lab in ('i+', 'i-', 'j+', 'j-'):
                ts = [t for t, (a, l, y) in enumerate(V) if depth(a) == m and l == lab]
                if len(ts) != len(layer):
                    for t in ts:
                        r = [F(0)] * len(V)
                        r[t] = F(1)
                        rows.append(r)
                    continue
                for t in ts[1:]:
                    r = [F(0)] * len(V)
                    r[ts[0]] = F(1)
                    r[t] = F(-1)
                    rows.append(r)
    return V, nullspace(rows, len(V))


def chain_matrix(n, w):
    """The law of the depth masses: M[m'][m] = w(m -> m'), diagonal minus the total out."""
    ds = list(range(-(n - 1), n))
    M = [[F(0)] * len(ds) for _ in ds]
    for a, m in enumerate(ds):
        for dm in (-2, -1, 1, 2):
            if (m, dm) in w and w[(m, dm)] and -(n - 1) <= m + dm <= n - 1:
                M[ds.index(m + dm)][a] += w[(m, dm)]
                M[a][a] -= w[(m, dm)]
    return M


def law_of(Lam, Q):
    """M with Lam Q = M Lam for the depth rows (they have disjoint supports, so M is read off cell by cell)."""
    LQ = rows_times(Lam, Q)
    M = [[F(0)] * len(Lam) for _ in Lam]
    for a in range(len(Lam)):
        for b in range(len(Lam)):
            t = next(t for t, v in enumerate(Lam[b]) if v != 0)
            M[a][b] = LQ[a][t]
    return M


def example(n=3):
    """Three bands, links only, every rate positive, the two sides different, rates not the same along a layer."""
    w = {(2, -1): F(3), (1, 1): F(1), (1, -1): F(2), (0, 1): F(1, 2), (0, -1): F(3, 2), (-1, 1): F(1), (-1, -1): F(2),
         (-2, 1): F(1, 3)}
    split = {((1, 0), 1): {'i+': F(1)},                       # (1,0) -> (2,0)
             ((2, 1), 1): {'j-': F(1)},                       # (2,1) -> (2,0)
             ((1, 0), -1): {'i-': F(1, 2), 'j+': F(3, 2)},
             ((2, 1), -1): {'i-': F(5, 4), 'j+': F(3, 4)},
             ((2, 0), -1): {'i-': F(1), 'j+': F(2)},
             ((0, 0), 1): {'i+': F(1, 2)}, ((0, 0), -1): {'j+': F(3, 2)},
             ((1, 1), 1): {'i+': F(1, 8), 'j-': F(3, 8)}, ((1, 1), -1): {'i-': F(1), 'j+': F(1, 2)},
             ((2, 2), 1): {'j-': F(1, 2)}, ((2, 2), -1): {'i-': F(3, 2)},
             ((0, 1), 1): {'i+': F(1, 4), 'j-': F(3, 4)}, ((0, 1), -1): {'j+': F(2)},
             ((1, 2), 1): {'i+': F(2, 3), 'j-': F(1, 3)}, ((1, 2), -1): {'i-': F(2)},
             ((0, 2), 1): {'i+': F(1, 6), 'j-': F(1, 6)}}
    V = variables(n)
    vals = []
    for (x, lab, y) in V:
        dm = depth(y) - depth(x)
        vals.append(split[(x, dm)][lab])
    return generator(n, V, vals), w, V, vals


def main():
    T = Tally("check_depth")
    rng = random.Random(20261114)
    print("I3  the depth observation is closed exactly for laws that are the same all along the surface in how they change depth")
    for label, kw, top in (("links", {}, NMAX), ("links and the direct exchange across the surface row", {'swaps_only': True}, min(NMAX, 5)),
                           ("links and all paired moves", {'paired': True}, min(NMAX, 5))):
        for n in range(2, top + 1):
            V, basis = closing(n, depth_rows(n), **kw)
            V2, fam = uniform_family(n, **kw)
            extra = f"; dimension 2n^2-2 = {2 * n * n - 2}" if not kw else ""
            T.check(f"n={n}, {label}: the solution space equals the family ({len(basis)} free numbers{extra})",
                    same_span(basis, fam, len(V)) and (bool(kw) or len(basis) == 2 * n * n - 2))
    for n in range(2, NMAX + 1):
        for label, kw in (("links", {}), ("links and all paired moves", {'paired': True})):
            Q, w, V, vals = depth_uniform_law(n, rng, **kw)
            T.check(f"n={n}, {label}: a random such law is closed, and the depth masses follow the chain with the layer totals as rates",
                    is_closed(depth_rows(n), Q) and law_of(depth_rows(n), Q) == chain_matrix(n, w))
    print("    the example on three bands")
    Q, w, V, vals = example()
    ok_pos = all(v > 0 for v in vals)
    T.check("example: links only, every one of the 24 rates positive, and the law is irreducible", ok_pos and len(vals) == 24 and irreducible(Q))
    T.check("example: the depth observation (5 numbers of 9) is closed, with the stated law", is_closed(depth_rows(3), Q)
            and law_of(depth_rows(3), Q) == chain_matrix(3, w))
    T.check("example: amount passes both ways through the surface row (all four rates between depths 1, 0, -1 positive)",
            all(w[k] > 0 for k in ((1, -1), (0, -1), (-1, 1), (0, 1))))
    T.check("example: the two sides are different (the rates of depth m and of depth -m differ)",
            w[(1, -1)] != w[(-1, 1)] and w[(2, -1)] != w[(-2, 1)] and w[(1, 1)] != w[(-1, -1)])
    r10 = {lab: v for (x, lab, y), v in zip(V, vals) if x == (1, 0)}
    r21 = {lab: v for (x, lab, y), v in zip(V, vals) if x == (2, 1)}
    T.check("example: single rates are not the same along a layer (only their totals by change of depth are)",
            r10['i-'] != r21['i-'] and r10['i-'] + r10['j+'] == r21['i-'] + r21['j+'])
    from board import surface_rows, tally_rows
    C3 = cells(3)
    mirrored = [[Q[C3.index((y[1], y[0]))][C3.index((x[1], x[0]))] for x in C3] for y in C3]
    T.check("example: the law is not unchanged by exchanging the two indices, and the row sums are not closed for it",
            mirrored != Q and not is_closed([[F(1) if x[0] == k else F(0) for x in C3] for k in range(3)], Q))
    T.check("example: the smallest closed observation containing the three sector masses is the depth observation itself (5 numbers)",
            same_span(smallest_closed(sector_rows(3), Q), depth_rows(3), 9))
    print("I8  the depth observation = the surface mass and the first n-1 time-derivatives of the two sector masses")
    for n in range(3, NMAX + 1):
        Q, w, V, vals = depth_uniform_law(n, rng)
        sec = sector_rows(n)
        fields = [sec[1]]
        f, g = [sec[0]], [sec[2]]
        for k in range(n - 1):
            f = rows_times(f, Q)
            g = rows_times(g, Q)
            fields += [f[0], g[0]]
        T.check(f"n={n}: those 2n-1 fields are independent and span the depth observation",
                irreducible(Q) and rank(fields, n * n) == 2 * n - 1 and same_span(fields, depth_rows(n), n * n))
    print("    planted errors")
    n = 4
    Q, w, V, vals = depth_uniform_law(n, rng)
    t = next(t for t, (x, lab, y) in enumerate(V) if x == (2, 1) and lab == 'i-')
    bad = list(vals)
    bad[t] += F(1, 7)
    T.planted("a law in which one cell of depth 1 moves toward the surface faster than its layer", is_closed(depth_rows(n), generator(n, V, bad)))
    V0, basis = closing(n, depth_rows(n))
    T.planted("the family 'every single move has the same rate all along the layer'", same_span(basis, uniform_family(n, error='move_by_move')[1], len(V0)))
    wrong = dict(w)
    wrong[(1, -1)] += F(1, 3)
    T.planted("the chain of depth masses with one rate changed", law_of(depth_rows(n), Q) == chain_matrix(n, wrong))
    return 0 if T.summary() else 1


if __name__ == '__main__':
    sys.exit(main())
