"""f3c: tally, from f3_t2_broken.out, how many of the wall squares, deeper squares and diagonal
half-squares carry a nonzero first-order rate in each case (tracker #203). Reads only that file."""
import re
import sys
from collections import Counter
print("tracker #203 falsifier: f3c_parse.py (agent-written 2026-11-13, adopts nothing)")

path = __file__.rsplit('/', 1)[0] + '/f3_t2_broken.out'
law = None
tally = Counter()
for line in open(path):
    m = re.match(r'  (L\d) ', line)
    if m:
        law = m.group(1)
    m = re.search(r'from (folded product|cone product).*?wall squares (\d+)/(\d+), deeper squares (\d+)/(\d+), '
                  r'diagonal half-squares (\d+)/(\d+)', line)
    if m:
        which = 'H_unf' if m.group(1) == 'folded product' else 'D_OB'
        w, W, d, D, h, Hh = map(int, m.groups()[1:])
        key = (law, which,
               'wall: all' if w == W else f'wall: {w} of {W}',
               'deeper: none' if d == 0 else ('deeper: all' if d == D else f'deeper: {d} of {D}'),
               'diag: all' if h == Hh else ('diag: none' if h == 0 else f'diag: {h} of {Hh}'))
        tally[key] += 1
for k in sorted(tally):
    print(f"{tally[k]:3d}  {k[0]} {k[1]:5s} | {k[2]:12s} | {k[3]:14s} | {k[4]}")
