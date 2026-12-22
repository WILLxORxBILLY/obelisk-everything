from h import *
import json
reset()
p = "theory/conjectures/C-002-agent-s-reference-may-be-repeating.md"
sub(p, "status: open\n", "status: open\napproval: W-001\n")
sub(p, "Extension E1. See the source. Waits on Q1 (TC-001).", "Every agent's reference is a repeating cycle, and the cone has no apex.")
run("P3 record C-002: old approval W-001 added to its header, statement rewritten")
rows=[json.loads(l) for l in rd("theory/CLAIMS.jsonl").splitlines() if l.strip()]
r=[r for r in rows if r["id"]=="C-002"][0]; print("  row:", r["id"], r["status"], (r.get("approval") or {}).get("key"), repr(r["statement"]))
g = sh("python3", ".github/scripts/check_governance.py"); print("  governance exit", g.returncode, g.stdout.strip().splitlines()[-1])
