# tracker #82 review probe: compare the reviewer's full rerun with the committed outputs
import json, sys
R = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-2-a53011/records/runs/20261027-uneven-spacing/"
mine = sys.argv[1]
a = json.load(open(R + "results82.json")); b = json.load(open(mine + "/results82.json"))
skip = {"preamble", "wall_s"}
ka, kb = set(a) - skip, set(b) - skip
print("keys equal:", ka == kb)
for k in sorted(ka & kb):
    print(f"  {k}: {'identical' if a[k] == b[k] else 'DIFFERS'}")
if a.get("gate_c1") != b.get("gate_c1"):
    print(a["gate_c1"]); print(b["gate_c1"])
sa = open(R + "stands82.json").read(); sb = open(mine + "/stands82.json").read()
print("stands82.json byte-identical:", sa == sb, len(sa), len(sb))
