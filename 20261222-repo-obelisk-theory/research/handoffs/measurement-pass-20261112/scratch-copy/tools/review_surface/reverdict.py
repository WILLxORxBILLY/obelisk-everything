import json, sys
def call(d, sm):
    if not d or d["lo"] is None: return "uninformative"
    if d["lo"] > 1.0 and d["odds_ratio"] >= sm: return "raises"
    if d["hi"] < 1.0 and d["odds_ratio"] <= 1/sm: return "lowers"
    if d["lo"] >= 0.8 and d["hi"] <= 1.25: return "no effect"
    return "uninformative"
from collections import Counter
for f in sys.argv[1:]:
    recs = json.load(open(f))
    for sm in (1.0, 1.10, 1.15, 1.20):
        c = Counter(call(r["share"], sm) for r in recs); a = Counter(call(r["act"], sm) for r in recs)
        print(f"{f} smallest={sm}: share {dict(c)} | activity {dict(a)}")
