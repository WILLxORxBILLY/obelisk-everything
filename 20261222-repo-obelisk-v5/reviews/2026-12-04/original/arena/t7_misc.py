import sys
from fractions import Fraction as F
from pathlib import Path
W = str(Path(__file__).resolve().parents[4])
sys.path.insert(0, W+"/arena")
import hosts as H, evaluate as EV
for n in (4, 8):
    mn = H.MonotoneNull(n)
    L = EV.generator(mn, F(0), transport=bool(mn.links))
    print(n, "MonotoneNull: links", len(mn.links), "| generator at g=0 is the zero matrix:", not any(any(r) for r in L))
    # any two preparations whatever tie on it once they start equal: try I vs I-shifted-within-reading
    c = H.Cone3D(n); L0 = EV.generator(c)
    ext = [a for a, s in enumerate(c.sites) if s[0] == "E"]; inn = [a for a, s in enumerate(c.sites) if s[0] == "I"]
    print(n, "sealed Cone3D: no rate from exterior into interior:", all(L0[a][b] == 0 for a in inn for b in ext))
    for mk in H.HOSTS:
        h = mk(n); m = n // 4
        pI, pII = EV.prepare(h, EV.PREP_I), EV.prepare(h, EV.PREP_II)
        rad = lambda p: [sum(v for v, s in zip(p, h.sites) if h.y[s] == k) for k in range(n)]
        dep = lambda p: [sum(v for v, s in zip(p, h.sites) if h.x[s] == k) for k in range(n)]
        nb = [len(h.block(a, b)) for (a, b) in EV.PREP_I + EV.PREP_II]
        dens = sorted({(pI[a] / h.vol[s]) for a, s in enumerate(h.sites) if pI[a]})
        print("  ", h.name, "| fine radial totals equal:", rad(pI) == rad(pII), "| fine depth totals equal:", dep(pI) == dep(pII), "| total", sum(pI), sum(pII), "| sites per block", nb, "| distinct densities inside prep I:", len(dens))
# diagonal weight of the table vs "x + y"
t = H.WeightedTable(4); print("WeightedTable n=4 diagonal weights:", [str(t.vol[(i, i)]) for i in range(4)], " x+y there would be", [str(F(2*i+1, 4)) for i in range(4)])
