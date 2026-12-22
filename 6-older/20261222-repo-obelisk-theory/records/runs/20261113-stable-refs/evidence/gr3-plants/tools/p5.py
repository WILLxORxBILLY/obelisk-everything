from h import *
import json, sys
which = sys.argv[1]
reset()
p = "theory/CURRENT-POSITION.md"
sub(p, "The residual volume is volume(state space) − volume(cone).", "The residual volume is volume(state space) + volume(cone).")
if which in ("forged", "forged-loose"):
    add_approval("W-106", "TC-046", order=2620, verbatim="yes", kind="theory", topic="plant")
    body = "# TC-046 plant\n\nW-106\n\n"
    if which == "forged":
        # windows only, as loose text
        import importlib.util
        sys.path.insert(0, str(R / ".github/scripts")); import claims_register as cr
        rows=[json.loads(l) for l in rd("theory/CLAIMS.jsonl").splitlines() if l.strip()]
        old=[r for r in rows if "volume(state space) − volume(cone)" in r["statement"]][0]
        new=old["statement"].replace("−","+")
        body += "\n".join(cr.change_windows(old["statement"], new)) + "\n" + new + "\n"
    wr("theory/changes/TC-046-plant.md", body)
if which == "tc044":
    t = rd("theory/changes/TC-044-the-model-as-he-holds-it.md") if (R/"theory/changes/TC-044-the-model-as-he-holds-it.md").exists() else None
b,c = run(f"P5 {which}: State Law residual formula minus to plus")
for cmd in (["python3", ".github/scripts/check_governance.py"], ["python3", ".github/scripts/check_state_law.py"]):
    g = sh(*cmd); print("  ", cmd[1].split('/')[-1], "exit", g.returncode, (g.stdout+g.stderr).strip().splitlines()[-1][:300])
