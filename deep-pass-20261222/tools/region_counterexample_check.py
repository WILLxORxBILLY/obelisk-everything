"""Two counterexamples found by audit J (Dec 26), recomputed in exact rational arithmetic (shares rounded to 12 digits,
then exact). They show the limits of tools/two_step_log_check.py and tools/two_step_region_check.py:
 1. edges on 9 marks, shares with largest/smallest about 44: the two-step sum of log shares FALLS (gap per meaning
    0.800 -> 0.856), so falls are not confined to extremely lopsided shares (the first write-up said ratios of about
    10,000 or more);
 2. edges on 11 marks, shares with gap per meaning 0.600 (geometric mean e^-0.6 times the equal share): two steps take
    the gap per meaning to 0.734, so the region "gap per meaning below 0.6" is left; the safe region shrinks as the
    edges families grow, consistent with their contraction ratio tending to 1.
Shares are the audit's saved points (tools/data/*.npy, found by gradient search). Own code (from audit J), Python 3."""
import itertools, os, numpy as np
from fractions import Fraction as Fr
from decimal import Decimal, getcontext
getcontext().prec = 60
here = os.path.dirname(os.path.abspath(__file__))
def check(d, f):
    F = [sum(1 << x for x in e) for e in itertools.combinations(range(d), 2)]; idx = {x: i for i, x in enumerate(F)}; N = len(F)
    P = [(idx[u], idx[v], idx[u ^ v]) for u in F for v in F if u < v and bin(u & v).count('1') == 1]
    x = np.load(os.path.join(here, 'data', f)); p = np.exp(x - x.max()); p /= p.sum()
    pf = [Fr(int(round(v * 10 ** 12)), 10 ** 12) for v in p]; s = sum(pf); pf = [v / s for v in pf]
    def step(p):
        q = [Fr(0)] * N
        for i, j, w in P: q[w] += p[i] * p[j]
        s = sum(q); return [v / s for v in q]
    q2 = step(step(pf))
    L = lambda ps: sum(Decimal(v.numerator).ln() - Decimal(v.denominator).ln() for v in ps)
    top = -N * Decimal(N).ln()
    return float((top - L(pf)) / N), float((top - L(q2)) / N), float(max(pf) / min(pf))
g0, g1, r = check(9, 'e9_0.8.npy')
print('edges on 9 marks: largest/smallest %.1f; gap per meaning %.4f -> %.4f after two steps (sum of logs %s)' % (r, g0, g1, 'falls' if g1 > g0 else 'rises'))
h0, h1, r2 = check(11, 'edges11_x06.npy')
print('edges on 11 marks: largest/smallest %.1f; gap per meaning %.4f -> %.4f after two steps (region below 0.6 %s)' % (r2, h0, h1, 'left' if h1 > 0.6 >= h0 - 1e-9 else 'kept'))
print(('PASS' if g1 > g0 and r < 100 and h1 > 0.6 and h0 <= 0.6 + 1e-9 else 'FAIL') + ' exact counterexamples: the two-step sum of logs can fall from shares with ratio 44, and the 0.6 region is left on edges with 11 marks')
