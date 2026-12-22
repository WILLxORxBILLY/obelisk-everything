from h import *
reset()
d = jb()
d["cp_span_approvals"].append({"section": "6. Formal claims and their limits", "text": "the framework lacks value.", "approval": "S31", "note": "plant P2"})
wjb(d)
b, c = run("P2 split by cp_span_approvals, fragment under the same key S31")
import json
rows=[json.loads(l) for l in rd("theory/CLAIMS.jsonl").splitlines() if l.strip()]
for r in rows:
    if r["status"]=="approved" and ("lacks value" in r["statement"]): print("  row:", r["id"], r["approval"]["key"], repr(r["statement"]))
print(sh("git","status","--short").stdout)
