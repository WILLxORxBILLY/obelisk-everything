"""Hostile consistency test for the planar branch (not needed by the proof).

For every planar class g and EVERY set Q of triangles of g (83,746 pairs) take
the system on the 7 vertices whose columns are the edges of g and the
weight-four columns complementary to the triangles of Q.  Its exact least Pauli
dimension is computed by exhausting all admissible exchange forms:
    P(g,Q) = min 2^{rank K / 2} over forms K vanishing on pairs sharing an
             equation, with every equation indicator in the radical, and with
             odd sorting parity  (infinite if no such form exists).
The proof predicts
    pred(g,Q) = min over nonempty s subset of Q not excluded (status not E/F in
                cases7.json) of L(g,s)          (infinite if there is none),
because every unitary solution has dimension >= pred and Pauli certificates
reach pred.  A value P < pred would refute the lower-bound argument (a Pauli
solution IS a unitary solution); P > pred would refute a certificate.
Ranks are computed on a complement of the row space (the row space lies in
the radical of every admissible form).
Run:  python3 -B m7_exact.py > m7_exact.out   (after m7_cases.py; ~1-2 hours)
"""
import json
import sys
from collections import Counter
from m7lib import (VERTS, edges_of, popcount, rank, form_space, form_rows)

INF = float("inf")
table = json.load(open("cases7.json"))


def restricted(rows, J):
    out = []
    for i in J:
        r = rows[i]
        x = 0
        for k, j in enumerate(J):
            if r >> j & 1:
                x |= 1 << k
        out.append(x)
    return out


def exact(sup, need_below):
    """least rank of an odd admissible form; stops early (returning that rank)
    as soon as a form of rank < need_below is found."""
    pairs, basis, parity = form_space(sup)
    n = len(sup)
    odd = [b for b in basis if popcount(b & parity) & 1]
    if not odd:
        return None, len(basis)
    # complement J of the row space
    piv = {}
    for v in VERTS:
        x = sum(1 << j for j in range(n) if v in sup[j])
        while x:
            h = x.bit_length() - 1
            if h in piv:
                x ^= piv[h]
            else:
                piv[h] = x
                break
    J = [j for j in range(n) if j not in piv]
    b0 = odd[0]
    even = [(b ^ b0 if popcount(b & parity) & 1 else b) for b in basis if b != b0]
    d = len(even)
    sets = [restricted(form_rows(pairs, b, n), J) for b in even]
    cur = restricted(form_rows(pairs, b0, n), J)
    best = rank(cur)
    if best < need_below:
        return best, d
    for step in range(1, 1 << d):
        k = (step & -step).bit_length() - 1
        cur = [a ^ b for a, b in zip(cur, sets[k])]
        r = rank(cur)
        if r < best:
            best = r
            if best < need_below:
                break
    return best, d


cmp = Counter()
bad = []
done = 0
for rec in table:
    g = rec["g"]
    tris = [tuple(t) for t in rec["tris"]]
    n = len(tris)
    st = {int(k): v for k, v in rec["status"].items()}
    for Q in range(1 << n):
        pred = INF
        # all subsets s of Q
        s = Q
        while True:
            if s and st[s][0] not in ("E", "F"):
                pred = min(pred, st[s][1])
            if s == 0:
                break
            s = (s - 1) & Q
        sel = [tris[i] for i in range(n) if Q >> i & 1]
        sup = ([frozenset(e) for e in edges_of(g)] +
               [frozenset(set(VERTS) - set(t)) for t in sel])
        need = INF if pred == INF else 2 * (int(pred).bit_length() - 1)
        r, d = exact(sup, need)
        P = INF if r is None else 2 ** (r // 2)
        cmp[(pred, P)] += 1
        if P != pred:
            bad.append((g, Q, pred, P))
        done += 1
    print("class", g, "pairs so far", done, dict(cmp), flush=True)

print("pairs:", done)
print("(predicted, exact Pauli) counts:", sorted(cmp.items(), key=str))
print("mismatches:", len(bad), bad[:20])
assert not bad
print("PASS m7_exact")
