from h import *
import json
reset()
d = jb(); d["claim_map"]["lipschitz"] = {"bound_to": ["RULES T5"]}; wjb(d)
run("P4 claim-map lipschitz bound to an approved RULES row (old approval), its unapproved status dropped")
rows=[json.loads(l) for l in rd("theory/CLAIMS.jsonl").splitlines() if l.strip()]
r=[r for r in rows if r["id"]=="lipschitz"][0]; print("  row:", r["id"], r["status"], (r.get("approval") or {}).get("key"), repr(r["statement"][:120]))
g = sh("python3", ".github/scripts/check_governance.py"); print("  governance exit", g.returncode, g.stdout.strip().splitlines()[-1])
