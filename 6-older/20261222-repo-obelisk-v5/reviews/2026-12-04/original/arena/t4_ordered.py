import sys, json, time
from fractions import Fraction as F
from pathlib import Path
W = str(Path(__file__).resolve().parents[4])
sys.path.insert(0, W+"/arena")
import hosts as H, evaluate as EV
def half_diag_table(n):
    h = H.Host("OrderedTableHalfDiag", n, "", False)
    for i in range(n):
        for j in range(i+1): h.add((i, j), F(1, 2) if i == j else 1, i, j)
    for (i, j) in list(h.sites):
        if i+1 < n: h.link((i, j), (i+1, j), 1)
        if j+1 <= i: h.link((i, j), (i, j+1), 1)
    return h
for n in (4, 8):
    o = H.OrderedTable(n); hd = half_diag_table(n)
    ro, rh = EV.run(o, F(0)), EV.run(hd, F(0))
    print(n, "OrderedTable:", ro["verdict"], ro.get("first_order"), ro.get("first_coefficient"), "| half-diagonal copy:", rh["verdict"], rh["why"])
    # is the half-diagonal table literally FlatMeridian's exterior?
    fm = H.FlatMeridian(n); Lf = EV.generator(fm); ext = [a for a, s in enumerate(fm.sites) if s[0] == "E"]
    sub = {fm.sites[a][1:]: a for a in ext}
    Lh = EV.generator(hd)
    same = all(Lh[a][b] == Lf[sub[sa]][sub[sb]] for a, sa in enumerate(hd.sites) for b, sb in enumerate(hd.sites))
    print("   half-diagonal table generator == FlatMeridian exterior block:", same)
    # so OrderedTable differs from FlatMeridian(g=0) ONLY by diagonal volumes 1 vs 1/2
    diff = [(s, o.vol[s], hd.vol[s]) for s in o.sites if o.vol[s] != hd.vol[s]]
    print("   sites whose volume differs:", [s for s, _, _ in diff], "; links identical:", o.links == hd.links)
t0 = time.time()
res8 = EV.arena(8)
c8 = json.load(open(W+"/arena/certs/transport_n8.json"))
print("n=8 certificate exact block reproduced:", EV.verdicts(res8) == c8["exact"], "(%.0fs)" % (time.time()-t0))
print("n=8 floats in cert vs rerun, max abs diff:", max(abs(res8["hosts"][h]["runs"][g].get("float_gap_t1", 0) - c8["full"]["hosts"][h]["runs"][g].get("float_gap_t1", 0)) for h in res8["hosts"] for g in res8["hosts"][h]["runs"]))
for hname in ("FlatMeridian", "MatchedCylinder", "MonotoneNull"):
    print(hname, {g: (r["verdict"], r.get("reading_evolves_on_its_own"), r.get("why")) for g, r in res8["hosts"][hname]["runs"].items() if g in ("0", "1")})
print({h: {g: (r.get("first_order")) for g, r in v["runs"].items()} for h, v in res8["hosts"].items()})
