import sys, json; sys.path.insert(0,'.')
from rung1_analyze import auc, get, truth
d = json.load(open(sys.argv[1])); A=[a for r in d["runs"] for a in r["agents"]]
for fam in ("habit","plan"):
    F=[a for a in A if a["family"]==fam]
    pos=[a for a in F if truth(a) is True]; neg=[a for a in F if truth(a) is False]
    from collections import Counter
    print(fam, "does-not composition:", Counter(a["window"].replace("plan_","")+":"+a["kind"] for a in neg).most_common())
    for h in ("P_anywhere","K_value_act","P+Kact"):
        R5=lambda v: round(v/0.005)*0.005
        def A_(p,n): return auc([R5(get(a,h)) for a in p], [R5(get(a,h)) for a in n])
        neg2=[a for a in neg if a["kind"]!="indiff"]
        print("  %-11s ALL %.2f | figures vs non-indifferent 'does not' only %.2f | settled-group figures only vs all 'does not' %.2f | unsettled-group figures (coord_contra,thin,graded) vs all %.2f" % (h, A_(pos,neg), A_(pos,neg2),
              A_([a for a in pos if a["window"].replace("plan_","") in ("all_coord","all_coord_turb","private_mix","takeover4","takeover8","takeover12","enf_coord","enf_mixed")],neg),
              A_([a for a in pos if a["window"].replace("plan_","") in ("coord_contra","thin","graded")],neg)))
