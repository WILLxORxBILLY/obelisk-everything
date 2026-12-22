# probes on pass3_local's LocalCone (independent checker, tracker #196)
import sys, importlib.util
import numpy as np
s = importlib.util.spec_from_file_location('p3', sys.argv[1]); p3 = importlib.util.module_from_spec(s); s.loader.exec_module(p3)
LC, fmt = p3.LocalCone, p3.fmt
n = 24
print('D1. q 0.2, gains below 8: is there a lit state?')
for g in (7.0, 7.5, 7.75, 7.9):
    c = LC(n, 0.2, g); y0 = c.lit(); r0 = c.shares(y0)
    msg = 'no lit state' if r0.max() < 1e-3 else 'lit ' + fmt(r0)
    if r0.max() >= 1e-3:
        att = np.zeros(n); att[:8] = 1e4
        yf = c.go(c.go(y0, att, 600.0), np.zeros(n), 3000.0); rf = c.shares(yf)
        msg += '  | 8 end cells wiped: ' + fmt(rf)
    print(f'   gain {g}: {msg}')
c = LC(n, 0.2, 8.0); y0 = c.lit()
att = np.zeros(n); att[:8] = 1e4
yf = c.go(c.go(y0, att, 600.0), np.zeros(n), 3000.0); rf = c.shares(yf)
print('D2. q 0.2 gain 8: do the front, the 2-cell hole and the end-cell loss persist over a much longer release?')
yl = c.go(yf, np.zeros(n), 30000.0); print(f'   front: extra 30000 -> max share change {np.abs(c.shares(yl)-rf).max():.2e}')
for name, cells in (('2-cell hole', [10, 11]), ('end cell 0', [0]), ('interior cell 12', [12])):
    a = np.zeros(n); a[cells] = 1e4
    y1 = c.go(c.go(y0, a, 600.0), np.zeros(n), 3000.0); y2 = c.go(y1, np.zeros(n), 30000.0)
    print(f'   {name}: after 3000 {fmt(c.shares(y1))}; change over further 30000 {np.abs(c.shares(y2)-c.shares(y1)).max():.2e}; distance from lit {np.abs(y2-y0).max():.2e}')
print('D3. part c thresholds with longer hold / release, and tighter tolerance')
def lasting(k, a, hold, rel, tol):
    att = np.zeros(n); att[k] = a
    y = c.go(c.go(yf, att, hold), np.zeros(n), rel)
    d = np.abs(c.shares(y) - rf).max(); return d > tol, d
for k in (8, 23):
    for hold, rel in ((400., 2000.), (2000., 2000.), (400., 8000.)):
        lo, hi = 0.0, 2.0
        for _ in range(22):
            mid = (lo + hi) / 2
            if lasting(k, mid, hold, rel, 1e-2)[0]: hi = mid
            else: lo = mid
        print(f'   cell {k} hold {hold:g} release {rel:g}: least lasting intensity {hi:.4f}')
for k in (10, 14):
    for hold, rel in ((400., 2000.), (2000., 8000.)):
        ok, d = lasting(k, 400.0, hold, rel, 1e-2)
        print(f'   cell {k} at 400 hold {hold:g} release {rel:g}: largest lasting share change {d:.2e} ({"lasting at 1e-2" if ok else "undone at 1e-2"}; {"lasting" if d > 1e-4 else "undone"} at 1e-4)')
