"""Side-by-side diagnostics for Join 1 and the repaired Join 2 from the rest equations. Scratch, candidate only."""
import sys
from rest import Rest, fmt
def one(tag, join, n, gains=(), **kw):
    ghi = kw.pop('ghi', 40.0 if join == 1 else 120.0)
    R = Rest(n, join, **kw); pts = R.branch(ghi); gf, xf = R.fold(pts); mf = R.measures(xf, gf)
    line = f"{tag:34s} join {join} n={n:3d}: least gain {gf:.6f} | fold state U={mf['U']:.5g} Uc={mf['Uc']:.5g} Mc={mf['Mc']:.4f} take/made={mf['take_t']/mf['made_t']:.4f}"
    for g in gains:
        st = R.at_gain(pts, g)
        for name in ('lit', 'mid'):
            if st[name] is None: line += f" | g{g:g} {name}: none"; continue
            m = R.measures(st[name], g)
            line += f" | g{g:g} {name}: U={m['U']:.5g} Uc={m['Uc']:.5g} Mc={m['Mc']:.4f} M={m['M']:.4f} Lam={m['Lam_t']:.5g} T={m['take_t']:.5g}"
    print(line, flush=True)
what = sys.argv[1]
if what == "alpha":
    for a6 in (4.0, 12.0):
        for n in (6, 12, 24, 48): one(f"alpha6={a6:g}", 2, n, (12.0,), alpha6=a6)
elif what == "split":
    for sp in ("down", "across"):
        for j in (1, 2):
            for n in (6, 12, 24): one(f"split={sp}", j, n, (12.0,), split=sp)
elif what == "rmax":
    for j in (1, 2):
        for R in (6.0, 9.0): one(f"Rmax={R:g}", j, 12, (12.0,), Rmax=R)
elif what == "mu":
    for mu in (1.0, 16.0):
        for j in (1, 2):
            for n in (12, 24): one(f"mu_t={mu:g}", j, n, (12.0,), mu_t=mu, ghi=(40.0 if j == 1 else 400.0))
