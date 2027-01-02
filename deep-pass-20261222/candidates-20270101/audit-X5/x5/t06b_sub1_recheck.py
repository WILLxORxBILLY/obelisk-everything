"""Re-run stage A of t06_search.py (same seed 1, same sampler) and record EVERY sample with double ratio < 1:
its target t and its 50-digit ratio with consistent inputs."""
import numpy as np, mpmath as mp, sys
src = open('t06_search.py').read().split('t0 = time.time()')[0]
sys.argv = ['t06_search.py', '1', '400000']
exec(src)
mp.mp.dps = 50
sub = []
for n in (2, 4, 6, 8, 10):
    B = 20000 if n <= 6 else 10000
    for it in range(max(1, NS // B)):
        p = batch_spectra(B, n); Th = batch_theta(B, n)
        g = batch_G(p, Th); t = np.sum(p - p * p, axis=1) / 4
        ok = t > 1e-12
        r = np.where(ok, g / np.where(ok, t, 1), np.inf)
        for b in np.where(r < 1)[0]:
            sub.append((r[b], t[b], n, p[b].copy(), Th[b].copy()))
print(f'{len(sub)} samples with double ratio < 1; their targets t range over [{min(s[1] for s in sub):.1e}, {max(s[1] for s in sub):.1e}]')
worst = mp.inf
for (r, t, n, p, Th) in sub:
    pm = [mp.mpf(float(x)) for x in p]; T = mp_antisym_contraction(Th)
    tm = mptarget_diag(pm)
    if tm > 0: worst = min(worst, mpGdiag(pm, T) / tm)
print(f'all {len(sub)} re-evaluated at 50 digits with consistent inputs: least ratio = {mp.nstr(worst, 15)}')
