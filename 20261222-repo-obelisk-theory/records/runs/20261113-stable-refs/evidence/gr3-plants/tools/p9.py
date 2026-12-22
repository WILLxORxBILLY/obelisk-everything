from h import *
import json, sys
sys.path.insert(0, str(R / ".github/scripts")); import claims_register as cr
stage = sys.argv[1] == "staged"
reset()
p = "theory/CURRENT-POSITION.md"
sub(p, "The model does not select the axiom. [C01–C03]", "The model may select the axiom. [W-106]")
statement = ("Obelisk is a formal geometric representation. It represents a local space defined with respect to "
             "an operative axiom. The axiom is not a parameter that the model adjusts inside an otherwise "
             "unchanged mapping. The model may select the axiom.")
add_approval("W-106", "TC-046", order=2620, verbatim="yes", kind="theory", topic="plant", source={"platform": "nowhere"})
hdr = "# TC-046 plant\n\n```text\nid: TC-046\nstatus: applied\nfrom: []\ntouches: []\nlevel: carrier\nruling: W-106\n```\n\n"
wr("theory/changes/TC-046-plant.md", hdr + statement + "\n")
pass
if stage: sh("git", "add", "-A")
else: sh("git", "add", "-u")
b = sh("python3", ".github/scripts/claims_register.py", "build")
print(f"== P9 legitimate-shaped change, TC-046 {'staged' if stage else 'written but not git-added'}: build exit {b.returncode}")
for l in b.stderr.splitlines()[:3]: print("  build:", l[:420])
if stage:
    run("P9 staged via harness (record_indexes, build, check)")
