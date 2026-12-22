# tracker #86 review probe (starscream): reviewer's own adversarial calendars through rule86.py's own wordings.
import sys, io, contextlib, importlib.util
from datetime import date, timedelta
spec = importlib.util.spec_from_file_location('rule86', sys.argv[1]); m = importlib.util.module_from_spec(spec)
with contextlib.redirect_stdout(io.StringIO()): spec.loader.exec_module(m)
W = dict(m.WORDINGS)
pick = ['I    every date a look (#81)', 'a    lead >= 5 x median later', 'a    lead >= 10 x median later', 'e    lead >= 3 x longest later',
        'f    split at >= 5 x median gap, longest part', 'g    no window > 75% of span', 'b    lead >= 28 days']
extra = {'a6': m.lead_median(6), 'a14': m.lead_median(14)}
ADV = [('X1 Madison + one essay 4 weeks later', [82, 1, 3, 3, 1, 28]),
       ('X2 Madison + one essay 2 weeks later', [82, 1, 3, 3, 1, 14]),
       ('X3 a week, then every 2 days', [7, 2, 2, 2, 2]),
       ('X4 9 days, then dense (II.1-like)', [9, 1, 3, 1, 2]),
       ('X5 Hamilton taxing, F12 one day later', [14, 16, 4, 1, 3, 3]),
       ('X6 Hamilton taxing, F12 one day earlier', [16, 16, 4, 1, 3, 3]),
       ('X7 Hamilton taxing real (7 dates)', [15, 16, 4, 1, 3, 3]),
       ('X8 lone, silence, burst, mid-silence, burst', [60, 1, 2, 25, 1, 2]),
       ('X9 lone 30, then 10:1:1 (E leaves .83)', [30, 10, 1, 1])]
print(f'{"calendar":46s} ' + ' | '.join(n.split()[0] + n.split()[3] if n[0] in 'ae' else n[:3] for n in pick) + ' | a6 | a14')
for nm, g in ADV:
    ds = [date(1787, 1, 1)]
    for x in g: ds.append(ds[-1] + timedelta(days=x))
    cells = []
    for r in [W[p] for p in pick] + list(extra.values()):
        L = r(ds); mid = [sum(d.toordinal() for d in c) / len(c) for c in L]; gg = [b - a for a, b in zip(mid, mid[1:])]
        cells.append(f'{len(L)}/{max(gg)/sum(gg):.2f}' if gg else f'{len(L)}/-')
    print(f'{nm:46s} ' + ' | '.join(cells))
