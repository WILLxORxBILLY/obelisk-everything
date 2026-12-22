# does the front-holding band survive other q, a finer lattice, and an uneven split? (independent checker, tracker #196)
import sys, importlib.util
import numpy as np
s = importlib.util.spec_from_file_location('p3', sys.argv[1]); p3 = importlib.util.module_from_spec(s); s.loader.exec_module(p3)
LC, fmt = p3.LocalCone, p3.fmt
def classify(n, q, g, p=0.5, frac=1/3):
    c = LC(n, q, g, p=p); y0 = c.lit(); r0 = c.shares(y0)
    if r0.max() < 1e-3: return 'no lit state', None
    w = int(round(frac * n)); att = np.zeros(n); att[:w] = 1e4
    yf = c.go(c.go(y0, att, 600.0), np.zeros(n), 3000.0); rf = c.shares(yf); dark = int((rf < 1e-3).sum())
    if np.abs(yf - y0).max() < 1e-3: return 'heals', fmt(rf)
    return ('spreads: all dark' if dark == n else f'FRONT STAYS ({dark} dark)'), fmt(rf)
jobs = []
for g in (9.25, 9.3, 9.35, 9.4, 9.45): jobs.append((24, 0.5, g, 0.5))
for g in (6.5, 7.0, 7.5, 8.0, 8.5, 9.0): jobs.append((24, 0.1, g, 0.5))
for g in (7.0, 7.25, 7.5, 7.75, 8.0, 8.25, 8.5, 8.75, 9.0): jobs.append((24, 0.2, g, 0.5))
q36 = 0.2 ** (24 / 36)
for g in (7.0, 7.5, 8.0, 8.25, 8.5, 8.75, 9.0, 9.5): jobs.append((36, q36, g, 0.5))
for p in (0.6, 0.7): jobs.append((24, 0.2, 8.0, p))
for n, q, g, p in jobs:
    what, pic = classify(n, q, g, p)
    print(f'n {n} q {q:.3f} gain {g:5.2f} p {p}: {what}   {pic or ""}', flush=True)
