# tracker #78 review probe (starscream; NOT pre-committed): compare the reviewer's full rerun of six78.py run mode
# with the committed results78.json, key by key (preamble and wall time excluded), and count population cells.
import json, sys
a = json.load(open(sys.argv[1]))   # committed
b = json.load(open(sys.argv[2]))   # rerun
skip = {"preamble", "wall_s"}
for k in sorted(set(a) | set(b)):
    if k in skip:
        continue
    print(f"{k:12s} identical: {a.get(k) == b.get(k)}")
print("population cells:", len(a["main"]), "identical:", sum(a["main"][k] == b["main"].get(k) for k in a["main"]))
print("stand rows (arm x world):", sum(len(v) for v in a["stand"].values()), "identical:",
      sum(a["stand"][arm][w] == b["stand"][arm][w] for arm in a["stand"] for w in a["stand"][arm]))
