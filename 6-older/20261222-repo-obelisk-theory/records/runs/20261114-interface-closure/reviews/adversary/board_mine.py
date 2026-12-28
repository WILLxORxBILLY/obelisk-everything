"""Reviewer's own board helpers (tracker #226 adversary), from STATEMENTS section 0 only."""
from fractions import Fraction as F

def cells(n):
    return [(i, j) for i in range(n) for j in range(n)]

def idx(n, c):
    return c[0] * n + c[1]

def sector(c):
    d = c[0] - c[1]
    return 'O' if d > 0 else ('S' if d == 0 else 'I')

def neighbours(n, c, paired):
    i, j = c
    steps = [(1, 0), (-1, 0), (0, 1), (0, -1)]
    if paired:
        steps += [(1, 1), (-1, -1), (1, -1), (-1, 1)]
    out = []
    for di, dj in steps:
        a, b = i + di, j + dj
        if 0 <= a < n and 0 <= b < n:
            out.append((a, b))
    return out

def straight(c, e):
    return {sector(c), sector(e)} == {'O', 'I'}

def indicator(n, pred):
    return [F(1) if pred(c) else F(0) for c in cells(n)]

def depth_rows(n):
    return [indicator(n, lambda c, m=m: c[0] - c[1] == m) for m in range(-(n - 1), n)]

def depth_uniform_from_totals(n, tot, paired, inner=F(1), splitter=None):
    """tot[(m, m2)] = total rate from each cell of depth m to the cells of depth m2 (m2 != m).
    Each cell splits its total evenly (or by splitter) among its available moves into depth m2.
    Moves within a layer get rate `inner`.  Raises if some cell lacks a move for a positive total."""
    rates = {}
    for c in cells(n):
        m = c[0] - c[1]
        nb = neighbours(n, c, paired)
        for m2 in set(e[0] - e[1] for e in nb) | {m2 for (a, m2) in tot if a == m}:
            t = tot.get((m, m2), F(0)) if m2 != m else inner
            tg = [e for e in nb if e[0] - e[1] == m2]
            if t and not tg:
                raise ValueError(f'cell {c} has no move to depth {m2}')
            for k, e in enumerate(tg):
                share = F(1, len(tg)) if splitter is None else splitter(c, e, k, len(tg))
                if t * share:
                    rates[(idx(n, c), idx(n, e))] = t * share
    return rates

def tally_rows(n, half='O'):
    """The band tally of a half: band k gets half of each cell of that half with i = k plus half with j = k."""
    return [[(F(1, 2) * ((c[0] == k) + (c[1] == k))) if sector(c) == half else F(0) for c in cells(n)] for k in range(n)]
