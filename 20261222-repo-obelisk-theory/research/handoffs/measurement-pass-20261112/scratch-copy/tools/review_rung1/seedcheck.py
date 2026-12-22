import sys, time, json
sys.path.insert(0, '.')
import rung1_final as R
cfg = dict(R.DEFAULT); cfg["nK"] = 2
t = time.time()
res = R.one(("coord_contra", 1, cfg))
ags = res["agents"]
print("X", res["X"], "settle", round(res["settle_share"],3), "Pany mean %.4f" % (sum(a["P_anywhere"] for a in ags)/len(ags)), "time %.1fs" % (time.time()-t))
