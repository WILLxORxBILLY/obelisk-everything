"""Families of laws on the board, in exact rationals.  tracker #226 (interface closure).  Agent-written 2026-11-14."""
import random
from fractions import Fraction as F

from board import cells, depth, variables, generator


def rnd(rng, lo=1, hi=9):
    return F(rng.randint(lo, hi), rng.randint(1, 4))


def random_law(n, rng, paired=False, swaps_only=False):
    """Every allowed move at a random positive rate."""
    V = variables(n, paired, swaps_only)
    return generator(n, V, [rnd(rng) for _ in V])


def layer_totals(n, rng, paired=False, swaps_only=False, mirror=False):
    """w[(m, dm)]: the total rate from any cell of depth m to depth m + dm (zero when some cell of that depth has no
    such move, so that the totals can be the same along the layer)."""
    V = variables(n, paired, swaps_only)
    C = cells(n)
    has = {(a, depth(y) - depth(a)) for (a, lab, y) in V}
    w = {}
    for m in range(-(n - 1), n):
        layer = [x for x in C if depth(x) == m]
        for dm in (-2, -1, 1, 2):
            w[(m, dm)] = rnd(rng) if all((x, dm) in has for x in layer) else F(0)
    if mirror:
        for m in range(1, n):
            for dm in (-2, -1, 1, 2):
                w[(-m, -dm)] = w[(m, dm)]
        for dm in (1, 2):
            w[(0, -dm)] = w[(0, dm)]
    return w


def depth_uniform_law(n, rng, paired=False, swaps_only=False, mirror=False, w=None):
    """A law that is the same all along the surface in how it changes depth: every cell of depth m has total rate
    w[(m, dm)] to depth m + dm; the total is shared at random among the moves that realise it; moves that keep the
    depth get random rates.  Returns (Q, w, V, vals)."""
    V = variables(n, paired, swaps_only)
    if w is None:
        w = layer_totals(n, rng, paired, swaps_only, mirror)
    by = {}
    for t, (a, lab, y) in enumerate(V):
        by.setdefault((a, depth(y) - depth(a)), []).append(t)
    vals = [F(0)] * len(V)
    for (a, dm), ts in by.items():
        if dm == 0:
            for t in ts:
                vals[t] = rnd(rng)
            continue
        parts = [rnd(rng) for _ in ts]
        tot = sum(parts)
        for t, p in zip(ts, parts):
            vals[t] = w[(depth(a), dm)] * p / tot
    return generator(n, V, vals), w, V, vals


def mirror_law(n, rng):
    """A random law of links that is unchanged when the two indices are exchanged."""
    V = variables(n)
    flip = {'i+': 'j+', 'i-': 'j-', 'j+': 'i+', 'j-': 'i-'}
    seen = {}
    vals = []
    for (x, lab, y) in V:
        twin = ((x[1], x[0]), flip[lab])
        if twin in seen:
            vals.append(seen[twin])
        else:
            seen[(x, lab)] = rnd(rng)
            vals.append(seen[(x, lab)])
    return generator(n, V, vals)


def product_law(n, rng):
    """Each index moves by its own one-line rule (the closing laws of S13)."""
    a_up = [rnd(rng) for _ in range(n)]
    a_dn = [rnd(rng) for _ in range(n)]
    b_up = [rnd(rng) for _ in range(n)]
    b_dn = [rnd(rng) for _ in range(n)]
    V = variables(n)
    vals = [{'i+': a_up[x[0]], 'i-': a_dn[x[0]], 'j+': b_up[x[1]], 'j-': b_dn[x[1]]}[lab] for (x, lab, y) in V]
    return generator(n, V, vals)
