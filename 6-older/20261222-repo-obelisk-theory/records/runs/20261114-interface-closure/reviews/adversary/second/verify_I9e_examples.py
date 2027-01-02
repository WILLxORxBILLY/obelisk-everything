"""Second look, tracker #226: verify the I9 (e) examples (VERIFICATION/paired_depth_examples.py, rates read
as data only) with the reviewer's own board code.  Exact rationals."""
import sys, os, ast
from fractions import Fraction as F
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..'))
from la import *
from board_mine import *
src = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..', 'VERIFICATION', 'paired_depth_examples.py')).read()
EX = ast.literal_eval(src.split('EXAMPLES = ', 1)[1].split('\n}\n', 1)[0] + '\n}')   # data only, no code run
for n in sorted(EX):
    ex = EX[n]; D = (n - 2) // 2
    tot = {}
    for side, sg in (('O', 1), ('I', -1)):
        for key, val in ex[side].items():
            kind, m = key[0], int(key[1:])
            tot[(sg * m, sg * (m + {'u': 1, 'd': -1, 'c': -2}[kind]))] = F(val)
    tot[(0, 1)], tot[(0, -1)] = F(ex['S'][0]), F(ex['S'][1])
    assert all(v > 0 for v in tot.values())
    rates = depth_uniform_from_totals(n, tot, True)
    N = n * n; C = cells(n); Q = generator(N, rates)
    links_pos = all(rates.get((idx(n, c), idx(n, e)), 0) > 0 for c in C for e in neighbours(n, c, False))
    st = any(r > 0 and straight(C[x], C[y]) for (x, y), r in rates.items())
    chiO = indicator(n, lambda c: sector(c) == 'O'); chiI = indicator(n, lambda c: sector(c) == 'I')
    d = len(krylov([chiO, chiI], Q)[0])
    O = [idx(n, c) for c in C if sector(c) == 'O']; I = [idx(n, c) for c in C if sector(c) == 'I']
    differ = ex['O'] != ex['I']
    print(f'n={n}: depth numbers closed {is_closed(depth_rows(n), Q)}; irreducible {irreducible(N, rates)}; every link positive '
          f'{links_pos}; straight across {st}; halves differ {differ}; D_O={exit_radius(N, rates, O)[0]}, D_I={exit_radius(N, rates, I)[0]}; '
          f'least for both masses {d}; 2D+3 = {2*D+3}')
