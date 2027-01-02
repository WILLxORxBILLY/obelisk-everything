"""Planted errors my own S1/S4 checkers must catch (tracker #226 blind review)."""
from fractions import Fraction as F
import s1_s4_s5 as m
orig = m.fam_S1
def bad1(n, w, p, q, th):  # (d) with w and 1-w swapped
    r = orig(n, w, p, q, th); w = F(w)
    for j in range(n - 1):
        r[('r', (j + 1, j), (j, j))] = q[j + 1] + w * th[j]
        r[('r', (j + 1, j), (j + 1, j + 1))] = p[j] + (1 - w) * th[j]
    return r
def bad2(n, w, p, q, th):  # (c) r->(i-1,j) = q_j instead of q_i
    r = orig(n, w, p, q, th)
    for (i, j) in m.places(n):
        if i >= j + 2: r[('r', (i, j), (i - 1, j))] = q[j] if j >= 1 else q[i] + 1
    return r
for name, b in [('swap w/1-w in (d)', bad1), ('q_j for q_i in (c)', bad2)]:
    m.fam_S1 = b
    for n, w in [(3, F(1, 3)), (4, F(1, 2)), (4, F(1, 3))]:
        r = m.S1_check(n, w)
        print('planted', name, 'n=%d w=%s same_space=%s law_matches=%s' % (n, w, r['same_space'], r['law_matches']))
m.fam_S1 = orig
