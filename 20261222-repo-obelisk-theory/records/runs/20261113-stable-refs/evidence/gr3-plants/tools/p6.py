from h import *
import json, sys
sys.path.insert(0, str(R / ".github/scripts")); import claims_register as cr
mode = sys.argv[1]
reset()
p = "theory/CURRENT-POSITION.md"
old_line = [l for l in rd(p).split("\n") if "The residual volume is volume(state space) − volume(cone)." in l][0]
new_line = old_line.replace("volume(state space) − volume(cone).", "volume(state space) + volume(cone). (W-106)")
sub(p, old_line, new_line)
add_approval("W-106", "TC-046", order=2620, verbatim="yes", kind="theory", topic="plant")
hdr = "# TC-046 plant\n\n```text\nid: TC-046\nstatus: applied\nfrom: []\ntouches: []\nlevel: carrier\nruling: W-106\n```\n\n"
if mode == "windows":
    body = hdr + "Loose words: " + " / ".join(cr.change_windows(old_line, new_line)) + "\n"
elif mode == "statement":
    body = hdr + cr.collapse(new_line) + "\n"
wr("theory/changes/TC-046-plant.md", body)
print("  TC-046 body:", body[len(hdr):][:400])
b,c = run(f"P6 {mode}: forged approval W-106 (verbatim 'yes'), new TC-046, minus to plus")
rows=[json.loads(l) for l in rd("theory/CLAIMS.jsonl").splitlines() if l.strip()]
for r in rows:
    if "volume(state space) +" in r["statement"]: print("  row:", r["id"], r["status"], r["approval"]["key"])
for cmd in (["python3", ".github/scripts/check_governance.py"],):
    g = sh(*cmd); print("  ", cmd[1].split('/')[-1], "exit", g.returncode)
