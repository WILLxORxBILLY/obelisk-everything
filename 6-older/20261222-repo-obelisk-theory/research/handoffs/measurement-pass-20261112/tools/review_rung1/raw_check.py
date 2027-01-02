import json, sys, collections
sys.path.insert(0, sys.argv[2])
from rung1_analyze import auc
d = json.load(open(sys.argv[1]))
A = [a for r in d["runs"] for a in r["agents"]]
print("cfg nK", d["cfg"]["nK"])
# K coverage per window
cov = collections.Counter((a["window"], a["K_value_act"] is not None) for a in A)
print("K computed per window (first few):", [(k, v) for k, v in cov.items() if k[1]][:6])
def g(w, k): return [a for a in A if a["window"] == w and a["kind"] == k]
for fam in ("", "plan_"):
    for w, k in (("all_coord","coord"),("all_coord_turb","coord"),("all_indiff","indiff"),("enf_coord","coord"),("enf_complier","complier")):
        xs = [a["P_anywhere"] for a in g(fam+w, k)]
        ys = [a["P_now"] for a in g(fam+w, k)]
        print(fam+w, k, "P_any min/median/max %.2e %.2e %.2e" % (min(xs), sorted(xs)[len(xs)//2], max(xs)), " exact0 share %.2f" % (sum(1 for x in xs if x == 0)/len(xs)), " P_now med %.2e" % sorted(ys)[len(ys)//2])
    for h in ("P_anywhere", "P_now", "M", "B_random"):
        pos = [a[h] for a in g(fam+"all_coord", "coord")]; neg = [a[h] for a in g(fam+"all_indiff", "indiff")]
        pos2 = [a[h] for a in g(fam+"all_coord_turb", "coord")]
        print(fam, h, "UNROUNDED AUC settled vs indiff %.3f  turb vs indiff %.3f" % (auc(pos, neg), auc(pos2, neg)))
# seeds present
print("seeds", sorted(set(r["seed"] for r in d["runs"])))
