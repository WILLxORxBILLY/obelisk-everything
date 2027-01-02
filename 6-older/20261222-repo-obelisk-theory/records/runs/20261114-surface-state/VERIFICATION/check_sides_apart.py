"""Statement S15: a count that tells the two sides of the surface apart lets nothing through.  tracker #226.

Agent-written 2026-11-14.  Candidate mathematics about the records' encoding; adopts nothing.  The cells with
i < j are the mirror images of the places (record C-083); the approved text says that mirror "gives the inside
no meaning", and nothing here gives it one.

The whole board of check_whole_board.py (cells (i, j), 0 <= i, j <= n-1; one index moves by one), with six
counts that keep a separate tally for each side of the diagonal:

  A  row sums and column sums of each side; a surface cell counted with the outside
  B  row sums and column sums of each side; each surface cell read by itself
  C  row sums and column sums of each side; a surface cell counted half on each side
  D  the even-split count by two points of each side; a surface cell counted half on each side
  E  the even-split count by two points of each side; each surface cell read by itself
  F  the even-split count by two points of each side; a surface cell counted with the outside

Lemma B (derivation, 5.3).  Take a region of cells.  Call a cell of it deep when every neighbour is in the
region.  If a count is a state, and what a cell x of the region adds to the count is a combination of what the
deep cells add, then what x sends out of the region must add up, in the count, to something the region's own
cells can make.  In particular if the cells x sends to outside the region add to the count independently of
each other and of the region, every one of those rates is zero.

S15 (Theorem 12), n >= 5: in D and E every rate into a surface cell is zero; in F every rate between a surface
cell and an inside cell is zero, both ways.  For A, B, C the same holds away from the corner cells that the
count resolves one by one (computed, n <= 6).

What is checked, exactly:
  - for each count and n = 3..nmax: the rates the lemma forbids, worked out from the count alone, are zero in
    every closing law (the closing space is computed by the solver, independently of the lemma);
  - for n >= 5 the lemma alone forbids every rate named in S15 for D, E, F; and the closing laws agree;
  - the same at n = 4 (computed; outside the theorem), and with removal allowed (n = 5);
  - the fact the general proof uses: the vectors e_i + e_j with |i - j| >= 2 span all of R^n for n >= 5
    (n = 5..9), and do not for n = 4;
  - the corner cells for A, B, C;
  - what the closing laws are for D, E, F (n = 5, 6; computed, a description and not part of S15);
  - two planted errors.

Run:  python -B check_sides_apart.py [nmax]      (default 6)
"""
import sys
from fractions import Fraction as F

from exact import nullspace, matvec, rank, same_span
from lattice import Tally, closing_space, two_points
from probe_two_sides import cells, moves, variables, gen, closing

NMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 6


def side(x):
    return 'S' if x[0] == x[1] else ('O' if x[0] > x[1] else 'I')


def counts(n):
    """name -> (rows of the count, regions); a region is a predicate on cells."""
    C = cells(n)
    one = lambda i, j: F(1)
    half = lambda i, j: F(1, 2) if i == j else F(1)

    def fam(member, weight=one):
        rows = [[weight(i, j) if (member(i, j) and i == k) else F(0) for (i, j) in C] for k in range(n)]
        cols = [[weight(i, j) if (member(i, j) and j == k) else F(0) for (i, j) in C] for k in range(n)]
        return rows, cols

    two = lambda r, c: [[(a + b) / 2 for a, b in zip(r[k], c[k])] for k in range(n)]
    surf = [[F(1) if (i == j == k) else F(0) for (i, j) in C] for k in range(n)]
    strict_out = lambda x: x[0] > x[1]
    closed_out = lambda x: x[0] >= x[1]
    strict_in = lambda x: x[0] < x[1]
    out = {}
    r1, c1 = fam(lambda i, j: i >= j); r2, c2 = fam(lambda i, j: i < j)
    out['A'] = (r1 + c1 + r2 + c2, [closed_out, strict_in])
    out['F'] = (two(r1, c1) + two(r2, c2), [closed_out, strict_in])
    r1, c1 = fam(lambda i, j: i > j); r2, c2 = fam(lambda i, j: i < j)
    out['B'] = (r1 + c1 + r2 + c2 + surf, [strict_out, strict_in])
    out['E'] = (two(r1, c1) + two(r2, c2) + surf, [strict_out, strict_in])
    r1, c1 = fam(lambda i, j: i >= j, half); r2, c2 = fam(lambda i, j: i <= j, half)
    out['C'] = (r1 + c1 + r2 + c2, [strict_out, strict_in])
    out['D'] = (two(r1, c1) + two(r2, c2), [strict_out, strict_in])
    return out


def forbidden_by_lemma(n, Lam, region, without_hypothesis=False):
    """The rates Lemma B forces to zero, from the count alone.  Returns a set of (x, y)."""
    C = cells(n)
    idx = {x: t for t, x in enumerate(C)}
    m = len(Lam)
    lam = {x: [Lam[r][idx[x]] for r in range(m)] for x in C}
    inside = [x for x in C if region(x)]
    deep = [x for x in inside if all(region(y) for _, y in moves(n, x))]
    W = [lam[x] for x in deep]
    Wsig = [lam[x] for x in inside]
    rW, rsig = rank(W, m), rank(Wsig, m)
    out = set()
    for x in inside:
        exits = [y for _, y in moves(n, x) if not region(y)]
        if not exits:
            continue
        if not without_hypothesis and rank(W + [lam[x]], m) != rW:
            continue                      # the count tells this cell from the deep ones: the lemma is silent
        if rank(Wsig + [lam[y] for y in exits], m) == rsig + len(exits):
            out.update((x, y) for y in exits)
    return out


def alive_rates(V, basis):
    return {(x, y) for t, (x, lab, y) in enumerate(V) if any(b[t] != 0 for b in basis)}


def closing_with_removal(n, Lam):
    """As probe_two_sides.closing, with a removal rate at every cell as a further unknown."""
    V = variables(n)
    C = cells(n)
    idx = {x: t for t, x in enumerate(C)}
    ker = nullspace(Lam, n * n)
    cols = []
    for t in range(len(V) + len(C)):
        if t < len(V):
            unit = [F(0)] * len(V)
            unit[t] = F(1)
            Qv = gen(n, V, unit)
        else:
            Qv = [[F(0)] * len(C) for _ in C]
            Qv[t - len(V)][t - len(V)] = F(-1)
        col = []
        for k in ker:
            col.extend(matvec(Lam, matvec(Qv, k)))
        cols.append(col)
    rows = [[cols[c][r] for c in range(len(cols))] for r in range(len(cols[0]))]
    return V, nullspace(rows, len(cols))


def named_in_s15(n, name):
    """The rates S15 says are zero for the counts D, E, F."""
    V = variables(n)
    if name in 'DE':
        return {(x, y) for (x, lab, y) in V if side(y) == 'S'}
    return {(x, y) for (x, lab, y) in V if {side(x), side(y)} == {'S', 'I'}}


def main():
    T = Tally("check_sides_apart")
    print("S15  a count that tells the two sides apart lets nothing through")
    store = {}
    for n in range(3, NMAX + 1):
        for name, (Lam, regions) in sorted(counts(n).items()):
            V, basis = closing(n, Lam)
            alive = alive_rates(V, basis)
            forb = set()
            for region in regions:
                forb |= forbidden_by_lemma(n, Lam, region)
            store[(n, name)] = (V, basis, alive, forb)
            T.check(f"n={n}, count {name}: the {len(forb)} rates Lemma B forbids are zero in every closing law "
                    f"({len(basis)} free numbers)", not (forb & alive))
    for n in range(5, NMAX + 1):
        for name in 'DEF':
            V, basis, alive, forb = store[(n, name)]
            want = named_in_s15(n, name)
            T.check(f"n={n}, count {name}: Lemma B alone forbids every rate named in S15 ({len(want)} rates), and the closing laws agree",
                    want <= forb and not (want & alive))
        for name in 'BC':
            V, basis, alive, forb = store[(n, name)]
            into = {(x, y) for (x, y) in alive if side(y) == 'S'}
            corner = {(1, 0), (n - 1, n - 2), (0, 1), (n - 2, n - 1)}
            T.check(f"n={n}, count {name}: a rate into the surface row can be non-zero only from the four corner cells (all eight can)",
                    {x for (x, y) in into} == corner and len(into) == 8)
        V, basis, alive, forb = store[(n, 'A')]
        to_in = {(x, y) for (x, y) in alive if side(x) == 'S' and side(y) == 'I'}
        from_in = {x for (x, y) in alive if side(x) == 'I' and side(y) == 'S'}
        T.check(f"n={n}, count A: only the two end cells of the surface row can send to the inside, and only the inside's two corner cells "
                "can send to the surface row",
                to_in == {((0, 0), (0, 1)), ((n - 1, n - 1), (n - 2, n - 1))} and from_in == {(0, 1), (n - 2, n - 1)})
    if NMAX >= 4:
        for name in 'DEF':
            V, basis, alive, forb = store[(4, name)]
            T.check(f"n=4 (computed, outside the theorem), count {name}: the rates named in S15 are zero in every closing law",
                    not (named_in_s15(4, name) & alive))
    if NMAX >= 5:
        for name in 'DEF':
            Lam, regions = counts(5)[name]
            V, basis = closing_with_removal(5, Lam)
            alive = alive_rates(V, [b[:len(V)] for b in basis])
            T.check(f"n=5, count {name}, removal allowed: the rates named in S15 are still zero in every closing law",
                    not (named_in_s15(5, name) & alive), f"{len(basis)} free numbers")
    # what the closing laws are, for the three counts by two points (computed; a description, not part of S15)
    for n in range(5, NMAX + 1):
        V = variables(n)

        def bond_law(k, keep):
            # every move in which one index crosses between bands k and k+1, either way, at rate one, except a move
            # that lands on the surface row; 'keep' picks the cells it starts from
            return [F(1) if (keep(x) and side(y) != 'S' and ((lab[0] == 'i' and {x[0], y[0]} == {k, k + 1}) or
                                                              (lab[0] == 'j' and {x[1], y[1]} == {k, k + 1}))) else F(0)
                    for (x, lab, y) in V]
        every = lambda x: True
        inside_only = lambda x: side(x) == 'I'
        outside_only = lambda x: side(x) == 'O'
        _, basis, alive, forb = store[(n, 'D')]
        T.check(f"n={n}, count D: the closing laws are exactly one rate for each pair of neighbouring bands, used by both indices, "
                "both ways and on both sides, with no move onto the surface row",
                same_span(basis, [bond_law(k, every) for k in range(n - 1)], len(V)))
        _, basis, alive, forb = store[(n, 'E')]
        gens = [bond_law(k, outside_only) for k in range(n - 1)] + [bond_law(k, inside_only) for k in range(n - 1)]
        gens += [[F(1) if (x, y) == (a, b) else F(0) for (x, lab, y) in V] for (a, lab2, b) in V if side(a) == 'S']
        T.check(f"n={n}, count E: the closing laws are exactly: each side its own rate for each pair of neighbouring bands (the two "
                "sides may differ), no move onto the surface row, and a surface cell free to send anywhere",
                same_span(basis, gens, len(V)) and len(basis) == 6 * (n - 1))
        _, basis, alive, forb = store[(n, 'F')]
        tri_V, tri_basis = closing_space(n, two_points(n), False)
        pos = {(x, lab): t for t, (x, lab, y) in enumerate(V)}
        lifted = []
        for b in tri_basis:
            v = [F(0)] * len(V)
            for val, var in zip(b, tri_V):
                v[pos[(var[1], var[2])]] = val
            lifted.append(v)
        gens = lifted + [bond_law(k, inside_only) for k in range(n - 1)]
        T.check(f"n={n}, count F: the closing laws are exactly: on the outside with the surface row, any law of S1 at the even split; "
                "on the inside, its own rate for each pair of neighbouring bands with no move onto the surface row; nothing between",
                same_span(basis, gens, len(V)) and len(basis) == 4 * (n - 1))
    # the fact the proof for general n uses
    for n in range(4, 10):
        vecs = [[F(1) if k in (i, j) else F(0) for k in range(n)] for i in range(n) for j in range(i) if i - j >= 2]
        r = rank(vecs, n)
        if n == 4:
            T.check("n=4: the vectors e_i + e_j with |i-j| >= 2 do not span R^4 (rank 3), so the proof needs n >= 5", r == 3)
        else:
            T.check(f"n={n}: the vectors e_i + e_j with |i-j| >= 2 span R^{n}", r == n)
    # the test is not empty
    V, basis, alive, forb = store[(min(NMAX, 5), 'B')]
    n = min(NMAX, 5)
    T.check("in count B every rate out of a surface cell can be non-zero (the surface may send to either side)",
            all(((k, k), y) in alive for k in range(n) for _, y in moves(n, (k, k))))
    # planted errors
    Lam, regions = counts(n)['B']
    wrong = set()
    for region in regions:
        wrong |= forbidden_by_lemma(n, Lam, region, without_hypothesis=True)
    T.planted("Lemma B without its hypothesis (applied to cells the count resolves)", not (wrong & alive))
    V, basis, alive, forb = store[(n, 'F')]
    T.planted("S15 for count F with 'no rate from the outside into the surface row' added",
              not ({(x, y) for (x, lab, y) in V if side(x) == 'O' and side(y) == 'S'} & alive))
    return 0 if T.summary() else 1


if __name__ == '__main__':
    sys.exit(main())
