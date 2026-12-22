import sys; sys.path.insert(0,'.')
import rung1_final as R, probe
cfg = dict(R.DEFAULT)
for name in ("all_coord_turb", "plan_all_coord_turb"):
    o = probe.settle(name, 1, cfg, logmaj=True)
    m = o["maj"]
    flips = sum(1 for i in range(1, len(m)) if m[i][1] != m[i-1][1])
    print(name, "majority name per 500 steps (phase 1):", "".join(str(x[1]) for x in m))
    print("   share of majority:", [x[2] for x in m][::3])
    print("   flips", flips, " P_anywhere end phase1 %.4f end phase2 %.4f" % (o["P_end1"], o["P_end2"]), " final X", o["X"], "share", round(o["share"],3))
    print("   P(partner X | #X in memory), phase 2:", o["pX_given_mem"])
