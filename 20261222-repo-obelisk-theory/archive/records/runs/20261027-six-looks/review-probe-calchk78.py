# tracker #78 review probe (starscream; NOT pre-committed): recompute the four frozen thresholds from calib78.json's
# per-stand values with settler76.quant_threshold, compare with six78.py's frozen constants; rates on cal stands.
import json, os, sys
WT = "/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-2-a53011"
RUN = os.path.join(WT, "records/runs/20261027-six-looks")
sys.path.insert(0, RUN)
import six78
S = six78.S
c = json.load(open(os.path.join(RUN, "calib78.json")))
st = c["stands"]
print("stands", len(st), "keys range", min(map(int, st)), max(map(int, st)))
for n, (tb, tc) in ((3, (six78.TAU4_B, six78.TAU4_C)), (5, (six78.TAU6_B, six78.TAU6_C))):
    taus = {}
    for comp in ("db", "dc"):
        per = {x: S.quant_threshold([st[i][str(n)][x][comp] for i in st if st[i][str(n)][x]["pass"]], S.CAL_SHARE)
               for x in six78.D}
        taus[comp] = max(per.values())
        print(n, comp, {k: round(v, 4) for k, v in per.items()})
    print(f"n{n}: recomputed {taus['db']!r} {taus['dc']!r}; frozen {tb!r} {tc!r}; json {c[f'n{n}|taus']}; equal:",
          taus["db"] == tb and taus["dc"] == tc and c[f"n{n}|taus"]["db"] == tb and c[f"n{n}|taus"]["dc"] == tc)
    for x in six78.D:
        ps = [st[i][str(n)][x] for i in st if st[i][str(n)][x]["pass"]]
        fe = sum(1 for s in ps if s["db"] > tb or s["dc"] > tc)
        print(f"   {x}: pass {len(ps)} either {fe} ({100*fe/len(ps):.2f}%)")
