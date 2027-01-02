# tracker #82 review probe: recompute the frozen thresholds from calib82.json's per-stand values
import json, math, sys
R = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-2-a53011/records/runs/20261027-uneven-spacing/"
c = json.load(open(R + "calib82.json"))
st = c["stands"]
print("stands", len(st), min(map(int, st)), max(map(int, st)))
sys.path.insert(0, "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-2-a53011/records/runs/20261027-settler-test")
import settler76 as S
for p in "EHM":
    out = {}
    for cc in ("db", "dc"):
        per = {}
        for x in ("tent", "sector", "sweep"):
            v = [st[i][p][x][cc] for i in st if st[i][p][x]["pass"]]
            per[x] = (len(v), S.quant_threshold(v, S.CAL_SHARE))
        out[cc] = per
        print(p, cc, per, "max", max(t for _, t in per.values()))
