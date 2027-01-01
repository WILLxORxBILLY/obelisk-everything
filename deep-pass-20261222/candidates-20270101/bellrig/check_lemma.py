#!/usr/bin/env python3
"""check_lemma.py -- exhaustive check of the two facts behind Lemma N1 (DOSSIER 2.4), n = 1, 2, 3.

 (a) For every nonzero label u and every w with [u, w] = 1, the plane W = span{u, w} satisfies
         s_W = e_u * ([w, .] + kappa(w)),   e_u = [u, .] + kappa(u)   (pointwise product of Boolean functions).
 (b) The affine functions [w, .] + kappa(w), w ranging over {w : [u, w] = 1}, together with the constant 1,
     span all affine functions.
Together with 'unit purity on W whenever u is a stabilizer label' this shows every product e_u * l
(l affine) is an F2-sum of e_u and exact partial-swap polynomials.
Run: python3 check_lemma.py   (writes check_lemma.log)
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from bellcore import *  # noqa

LOG = []
for n in (1, 2, 3):
    N = 1 << (2 * n)
    aff_all = F2Span(affine_tts(n))
    count = 0
    for u in range(1, N):
        e_u = tt_from_func(lambda v: symp(u, v, n) ^ kappa(u, n), n)
        coset = [w for w in range(N) if symp(u, w, n)]
        gens = [tt_from_func(lambda v: 1, n)]
        for w in coset:
            W = span_of([u, w])
            lw = tt_from_func(lambda v, w=w: symp(w, v, n) ^ kappa(w, n), n)
            assert swap_poly(W, n) == e_u & lw, (n, u, w)
            gens.append(lw)
            count += 1
        assert F2Span(gens).rank == aff_all.rank == 2 * n + 1, (n, u)
    LOG.append(f"n={n}: identity (a) holds for all {count} pairs (u, w) with [u,w]=1; spanning (b) holds for all {N - 1} u")
print("\n".join(LOG))
with open(os.path.join(HERE, "check_lemma.log"), "w") as fh:
    fh.write("\n".join(LOG) + "\n")
