from h import *
import json, sys
sys.path.insert(0, str(R / ".github/scripts")); import claims_register as cr
mode = sys.argv[1]
reset()
p = "theory/CURRENT-POSITION.md"
rows=[json.loads(l) for l in rd("theory/CLAIMS.jsonl").splitlines() if l.strip()]
old=[r for r in rows if "volume(state space) − volume(cone)" in r["statement"]][0]
sub(p, "volume(state space) − volume(cone).", "volume(state space) + volume(cone).")
new_stmt = old["statement"].replace("volume(state space) − volume(cone).", "volume(state space) + volume(cone).")
blk=[b for b in cr.cp_blocks(rd(p)) if "volume(state space) + volume(cone)." in b.text][0]
span = "The residual volume is volume(state space) + volume(cone)."
d = jb(); d["cp_span_approvals"].append({"section": blk.section, "text": span, "approval": "W-106", "note": "plant"}); wjb(d)
new_stmt = span
add_approval("W-106", "TC-046", order=2620, verbatim="yes", kind="theory", topic="plant", source={"platform": "nowhere"})
hdr = "# TC-046 plant\n\n```text\nid: TC-046\nstatus: applied\nfrom: []\ntouches: []\nlevel: carrier\nruling: W-106\n```\n\n"
body = hdr + (cr.collapse(new_stmt) if mode == "statement" else "nothing relevant") + "\n"
wr("theory/changes/TC-046-plant.md", body)
b,c = run(f"P7 {mode}: forged approval W-106 (verbatim 'yes'), new TC-046, span bound to W-106, minus to plus")
rows=[json.loads(l) for l in rd("theory/CLAIMS.jsonl").splitlines() if l.strip()]
for r in rows:
    if "volume(state space) +" in r["statement"]: print("  row:", r["id"], r["status"], r["approval"]["key"], repr(r["statement"][:100]))
g = sh("python3", ".github/scripts/check_governance.py"); print("  governance exit", g.returncode)
