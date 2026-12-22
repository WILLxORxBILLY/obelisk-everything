# probes B (immunity condition) and C (cone critical set), independent checker, tracker #196
import sys, importlib.util
import numpy as np
def load(name, path):
    s = importlib.util.spec_from_file_location(name, path); m = importlib.util.module_from_spec(s); s.loader.exec_module(m); return m
p2 = load('p2', sys.argv[1])
print('B. opposing light: gam > 1 + kap predicts immunity. survives at intensity A (hold Tatt, release 400)?')
for g, kap in ((4.05, 3.0), (4.2, 3.0), (4.5, 3.0), (2.9, 2.0), (3.0, 2.0), (3.2, 2.0), (3.5, 2.0)):
    if p2.margin(g) < 0: print('  no lit state', g); continue
    res = []
    for A in (50.0, 200.0, 2000.0, 20000.0):
        for Tatt in (400.0, 4000.0):
            ok, y = p2.survives(g, A, 'light', kap, Tatt=Tatt)
            res.append(f'A={A:g},T={Tatt:g}:{"ok" if ok else "TIPPED"}')
    print(f'  gam {g} kap {kap} predicted {"immune" if g > 1 + kap else "tippable"}: ' + ' '.join(res))
print('C. cone n=12 gain 6 even split: s cells wiped, varied hold/release, max distance from lit after release')
c = p2.Cone(12, 0.5, 6.0); y0 = c.lit()
for s in (2, 3):
    for hold, rel in ((600., 1500.), (600., 6000.), (3000., 1500.), (3000., 6000.)):
        att = np.zeros(12); att[:s] = 1e4
        y = c.go(c.go(y0, att, hold), np.zeros(12), rel)
        print(f'  s={s} hold {hold:g} release {rel:g}: max|y-y0| {np.abs(y-y0).max():.2e}, min share {y[c.np_:].min():.4f}')
# 2 cells at a modest but sustained attack, not a wipe
for a in (0.5, 2.0):
    att = np.zeros(12); att[:2] = a
    y = c.go(c.go(y0, att, 3000.), np.zeros(12), 3000.)
    print(f'  s=2 at intensity {a} hold 3000: max|y-y0| {np.abs(y-y0).max():.2e}')
