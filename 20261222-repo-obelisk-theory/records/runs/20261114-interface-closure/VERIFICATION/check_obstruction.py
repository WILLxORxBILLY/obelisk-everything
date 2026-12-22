"""Statement I2: where the obstruction of the first part comes from, with paired moves admitted.

tracker #226.  Agent-written 2026-11-14.  Candidate mathematics about the records' encoding; adopts nothing.

Lemma B (first part of this tracker item, S15): a count that is closed cannot tell where an amount goes when it
leaves a region, if the cell it leaves from adds to the count only what cells deep in the region add.  Precisely:
sigma a set of cells; a cell of sigma is deep if all its moves stay in sigma; W the span of what deep cells add to
the count, W_sigma the span of what all cells of sigma add; x a cell of sigma that adds a vector in W.  Then
        sum over the moves x -> y that leave sigma of  rate(x -> y) . (what y adds)    lies in W_sigma.

Lemma C (the positive form).  If in addition some linear reading u of the count vanishes on W_sigma and is positive
on what every such y adds, and the rates are not negative, then every rate from x out of sigma is zero.

With links alone the vectors of the exits are independent and Lemma B gives zero rates outright.  With paired
moves a cell next to the surface row has three ways out and their vectors are dependent, so Lemma B leaves a
family of closing laws that cross, all with a negative rate; Lemma C removes them.

The counts are D, E, F of S15 (a tally by two points for each half; the surface cells counted half on each half,
by themselves, or with the outside).  With paired moves a cell is deep in a strict side when its depth is at least
3, and the lemma covers every cell next to the surface once n >= 7.

Run:  python -B check_obstruction.py [nmax]      (default 7; 6 is much faster)
"""
import random
import sys
from fractions import Fraction as F

from board import Tally, cells, depth, sector, moves, variables, generator, closing, is_closed, counts_DEF, irreducible
from exact import rank, nullspace
from laws import rnd

NMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 7


def lemma_data(n, Lam, in_sigma, paired):
    """From the count alone.  Returns a list of (x, exits, relations, positive) for the cells x of sigma that add a
    vector in W and have a move out of sigma: exits = the cells y; relations = the readings u (a basis of those that
    vanish on W_sigma) as lists of (y, u . lambda_y); positive = the same for the reading that adds up the
    coordinates no cell of sigma touches, or None when that reading is not positive on every exit."""
    C = cells(n)
    idx = {x: t for t, x in enumerate(C)}
    r = len(Lam)
    lam = {x: [Lam[k][idx[x]] for k in range(r)] for x in C}
    sig = [x for x in C if in_sigma(x)]
    deep = [x for x in sig if all(in_sigma(y) for lab, y in moves(n, x, paired))]
    Wd = [lam[x] for x in deep]
    Ws = [lam[x] for x in sig]
    rW = rank(Wd, r)
    ann = nullspace(Ws, r)
    untouched = [F(1) if all(lam[x][k] == 0 for x in sig) else F(0) for k in range(r)]
    out = []
    for x in sig:
        ex = [y for lab, y in moves(n, x, paired) if not in_sigma(y)]
        if not ex or rank(Wd + [lam[x]], r) != rW:
            continue
        rel = [[(y, sum(a * b for a, b in zip(u, lam[y]))) for y in ex] for u in ann]
        pos = [(y, sum(a * b for a, b in zip(untouched, lam[y]))) for y in ex]
        out.append((x, ex, rel, pos if all(v > 0 for y, v in pos) else None))
    return out, rW == rank(Ws, r)


def edge_cells(n, in_sigma, paired):
    return [x for x in cells(n) if in_sigma(x) and any(not in_sigma(y) for lab, y in moves(n, x, paired))]


def main():
    T = Tally("check_obstruction")
    rng = random.Random(20261114)
    outside = lambda x: depth(x) > 0
    inside = lambda x: depth(x) < 0
    out_surf = lambda x: depth(x) >= 0
    regions = {'D': [("the outside", outside), ("the inside", inside)],
               'E': [("the outside", outside), ("the inside", inside)],
               'F': [("the outside with the surface row", out_surf), ("the inside", inside)]}
    print("I2  links and paired moves; counts D, E, F")
    for n in range(5, NMAX + 1):
        counts = counts_DEF(n)
        for name in 'DEF':
            Lam = counts[name]
            V, basis = closing(n, Lam, paired=True)
            where = {(x, y): t for t, (x, lab, y) in enumerate(V)}
            okB = okC = True
            covered = total = 0
            all_positive = True
            for label, pred in regions[name]:
                data, full = lemma_data(n, Lam, pred, True)
                total += len(edge_cells(n, pred, True))
                covered += len(data)
                for x, ex, rel, pos in data:
                    for law in basis:
                        for u in rel:
                            if sum(law[where[(x, y)]] * v for y, v in u) != 0:
                                okB = False
                        if pos is not None and sum(law[where[(x, y)]] * v for y, v in pos) != 0:
                            okC = False
                    if pos is None:
                        all_positive = False
            T.check(f"n={n}, count {name}: {len(basis)} independent closing laws; for the {covered} of {total} cells at the edge of a region "
                    f"that the lemma covers, the relation of Lemma B holds in every closing law, and so does the positive relation of Lemma C",
                    okB and okC and all_positive and (covered == total if n >= 7 else True))
            # what the closing laws do with the rates across
            cross = [t for t, (x, lab, y) in enumerate(V) if {sector(x), sector(y)} == {'O', 'I'}]
            onto = [t for t, (x, lab, y) in enumerate(V) if sector(x) != 'S' and sector(y) == 'S']
            off_in = [t for t, (x, lab, y) in enumerate(V) if sector(x) == 'S' and sector(y) == 'I']
            real_cross = any(law[t] != 0 for law in basis for t in cross)
            if name == 'E':
                T.check(f"n={n}, count E: in every closing law, with rates of either sign, every rate straight across and every rate onto "
                        f"the surface row is zero", not real_cross and not any(law[t] != 0 for law in basis for t in onto))
            deep2_onto = [t for t, (x, lab, y) in enumerate(V) if abs(depth(x)) == 2 and sector(y) == 'S']
            if name == 'D':
                rel_ok = True
                for j in range(n - 1):
                    for a, b in (((j + 1, j), (j, j + 1)), ((j, j + 1), (j + 1, j))):
                        s, r1, r2 = where[(a, b)], where[(a, (j, j))], where[(a, (j + 1, j + 1))]
                        rel_ok &= all(law[r1] + law[s] == 0 and law[r2] + law[s] == 0 for law in basis)
                T.check(f"n={n}, count D: there are closing laws with a rate straight across that is not zero; in every closing law "
                        f"(rate straight across) = -(rate onto either neighbouring surface cell), so one of them is negative, and every "
                        f"rate from depth 2 onto the surface row is zero.  So with rates that are not negative nothing leaves a strict side",
                        real_cross and rel_ok and not any(law[t] != 0 for law in basis for t in deep2_onto))
            if name == 'F':
                rel_ok = True
                for j in range(n - 1):
                    a, b = (j, j + 1), (j + 1, j)
                    s, r1, r2 = where[(a, b)], where[(a, (j, j))], where[(a, (j + 1, j + 1))]
                    rel_ok &= all(2 * law[r1] + law[s] == 0 and 2 * law[r2] + law[s] == 0 for law in basis)
                    rel_ok &= all(law[where[(b, a)]] == 0 for law in basis)
                in2_onto = [t for t in deep2_onto if sector(V[t][0]) == 'I']
                T.check(f"n={n}, count F: no rate from the outside or the surface row to the inside, with rates of either sign; from the "
                        f"inside there are closing laws that cross, with (rate straight across) = -2 (rate onto either neighbouring surface "
                        f"cell), and every rate from depth -2 onto the surface row is zero.  So with rates that are not negative nothing "
                        f"passes between the inside and the rest",
                        real_cross and rel_ok and not any(law[t] != 0 for law in basis for t in off_in + in2_onto))
    print("    what each assumption does")
    n = 5
    C = cells(n)
    p = [rnd(rng) for _ in range(n)]
    q = [rnd(rng) for _ in range(n)]
    V = variables(n)
    vals = [{'i+': p[x[0]], 'i-': q[x[0]], 'j+': p[x[1]], 'j-': q[x[1]]}[lab] for (x, lab, y) in V]
    Q = generator(n, V, vals)
    lumped = [[(F(1, 2) * (x[0] == k) + F(1, 2) * (x[1] == k)) for x in C] for k in range(n)]
    T.check("the two halves lumped in one tally by two points (S14): closed for a law with every rate positive, so amounts cross both ways "
            "(the count no longer keeps the halves apart)", is_closed(lumped, Q) and all(v > 0 for v in vals) and irreducible(Q))
    data, full = lemma_data(6, counts_DEF(6)['D'], outside, True)
    covered6 = len(data)
    data7, full7 = lemma_data(7, counts_DEF(7)['D'], outside, True) if NMAX >= 7 else (None, True)
    T.check("with paired moves the deep cells are those of depth 3 or more: what they add spans the whole tally of their half from seven "
            "bands on, not at six (there the lemma covers only some of the cells next to the surface)",
            (not full) and covered6 < len(edge_cells(6, outside, True)) and full7)
    print("    planted errors")
    n = 5
    Lam = counts_DEF(n)['D']
    V, basis = closing(n, Lam, paired=True)
    where = {(x, y): t for t, (x, lab, y) in enumerate(V)}
    T.planted("the claim 'with paired moves and count D every closing law, with rates of either sign, has no rate straight across'",
              not any(law[where[((j + 1, j), (j, j + 1))]] != 0 for law in basis for j in range(n - 1)))
    j = 1
    a, b = (j + 1, j), (j, j + 1)
    T.planted("the relation for count D with the sign reversed: (rate straight across) = +(rate onto a neighbouring surface cell)",
              all(law[where[(a, (j, j))]] - law[where[(a, b)]] == 0 for law in basis))
    forgot, _ = lemma_data(n, Lam, outside, False)          # the lemma worked out as if there were no paired moves
    T.planted("Lemma B with the paired ways out forgotten (it would then forbid every rate onto the surface row)",
              all(sum(law[where[(x, y)]] * v for y, v in u) == 0 for x, ex, rel, pos in forgot for u in rel for law in basis))
    return 0 if T.summary() else 1


if __name__ == '__main__':
    sys.exit(main())
