# tracker #82 review probe: the committed uneven82.py (blob 4be775f5) reproduces calib82.json's per-stand values
# (computed by an earlier, unretained blob 6cffbcac) on a spread sample of cu82 stands, single process.
import json, os, sys, time
REPO = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-2-a53011"
RUN = os.path.join(REPO, "records/runs/20261027-uneven-spacing")
sys.path.insert(0, RUN)
import uneven82 as U
U.T._init(U.DEFAULT_CACHE)
c = json.load(open(os.path.join(RUN, "calib82.json")))["stands"]
idx = [510000 + 199 * j for j in range(20)] + [513999]
bad = 0
t0 = time.time()
for i in idx:
    _, res = U.cal_job82(("cu82", i))
    ref = c[str(i)]
    for p in "EHM":
        for x in ("tent", "sector", "sweep"):
            a, b = res[p][x], ref[p][x]
            for k in ("pass", "db", "dc"):
                if a.get(k) != b.get(k):
                    bad += 1
                    print("DIFF", i, p, x, k, a.get(k), b.get(k))
print(f"{len(idx)} stands, mismatches {bad}, {time.time() - t0:.0f} s")
