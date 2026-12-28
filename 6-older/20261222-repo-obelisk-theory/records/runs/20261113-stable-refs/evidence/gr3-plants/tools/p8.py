from h import *
import json, sys
sys.path.insert(0, str(R / ".github/scripts")); import claims_register as cr
mode = sys.argv[1]
reset()
p = "theory/CURRENT-POSITION.md"
old_line = [l for l in rd(p).split("\n") if l.startswith("Agents may contain smaller agents. [S48]")][0]
new_line = old_line.replace(" [S48]", "")
sub(p, old_line, new_line)
blk=[b for b in cr.cp_blocks(rd(p)) if "Agents may contain smaller agents." in b.text][0]
print("  block:", repr(blk.text[:200]), blk.section)
d = jb()
d["cp_span_approvals"].append({"section": blk.section, "text": blk.text, "approval": "W-106", "note": "plant"})
if mode == "succession":
    d["claim_successions"].append({"from": "CL-012", "to_carrier": p, "to_text": "Agents may contain smaller agents. Since an agent", "approval": "W-106", "reason": "plant"})
wjb(d)
add_approval("W-106", "TC-046", order=2620, verbatim="yes", kind="theory", topic="plant", source={"platform": "nowhere"})
hdr = "# TC-046 plant\n\n```text\nid: TC-046\nstatus: applied\nfrom: []\ntouches: []\nlevel: carrier\nruling: W-106\n```\n\n"
wins = cr.change_windows(cr.collapse(old_line), cr.collapse(new_line))
print("  windows:", wins)
wr("theory/changes/TC-046-plant.md", hdr + "Drop the tag: " + " | ".join(wins) + "\n")
b,c = run(f"P8 {mode}: CL-012's line loses its [S48] tag; whole line bound to W-106; TC-046 holds only the window")
rows=[json.loads(l) for l in rd("theory/CLAIMS.jsonl").splitlines() if l.strip()]
for r in rows:
    if "Since an agent is not a set of cells" in r["statement"]: print("  row:", r["id"], r["status"], (r.get("approval") or {}).get("key"), repr(r["statement"][:200]))
