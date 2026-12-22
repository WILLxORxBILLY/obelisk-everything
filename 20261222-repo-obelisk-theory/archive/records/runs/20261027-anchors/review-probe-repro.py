import sys, json, os, time
sys.dont_write_bytecode = True
RUN = sys.argv[1]
sys.path.insert(0, RUN)
import anchors77 as A
pl = A.placements()
J = json.load(open(os.path.join(RUN, "results77.json")))["results"]
cells = [
 dict(arm="main", reader="G", par=0.01, dist="S1", layout="wide", m=2, k=3),
 dict(arm="main", reader="G", par=0.05, dist="S3", layout="wide", m=2, k=5),
 dict(arm="main", reader="I", par=0.5, dist="S4", layout="narrow", m=2, k=10),
 dict(arm="main", reader="I", par=0.1, dist="S4", layout="wide", m=5, k=10),
 dict(arm="C1", reader="G", par=0.01, dist="C1", layout="wide", m=5, k=10),
 dict(arm="C4", reader="G", par=0.01, dist="S1", layout="wide", m=2, k=3),
]
keys = ["rho_med","rho_lo","rho_hi","p95_absrho","out3","ed_med","ed_p95abs","eh_p95abs","slope_d","slope_h","lof_d","rho_mean","bd_mean","bh_mean","ed_mean","ref_med","fails"]
for c in cells:
    t=time.time(); r = A.run_cell(c, pl); k = A.cell_key(c); j = J[k]
    diffs = {kk: (r[kk], j[kk]) for kk in keys if r[kk] != j[kk]}
    print(k, "%.1fs"%(time.time()-t), "IDENTICAL" if not diffs else diffs)
    print("   rho_med %.4f p95 %.4f out3 %.3f slope_d %s lof_d %s rho_mean %.4f ref %s" % (r["rho_med"], r["p95_absrho"], r["out3"], r["slope_d"], r["lof_d"], r["rho_mean"], r["ref_med"]))
