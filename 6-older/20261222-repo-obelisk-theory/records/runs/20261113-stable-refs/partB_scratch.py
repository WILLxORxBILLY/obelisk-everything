"""tracker #224 part A: run the register on part B's tree with ONE binding changed, in a scratch clone, never here.

Part B (branch worktree-agent-a3fb0c1f3c28aa460, merged into this branch) declares the claim-map row interior-core
retired but leaves its binding {"bound_to": [], "status": "unapproved"}, so the rebuild still holds it as an unapproved
row and its declaration fails condition (g). The register's precedent for a proof row whose carrier rows were archived
is exterior-links: its binding is {"reason": ...}, no row is minted for it, and the register holds it retired. This
script clones the given commit, gives interior-core a reason-only binding (the change part B's owner is asked to make),
and runs `make pins` twice and the register's checks, printing each exit code and the counts. The clone is under WORK.

  python3 records/runs/20261113-stable-refs/partB_scratch.py COMMIT WORK
"""
import json
import shutil
import subprocess
import sys
from pathlib import Path

COMMIT, WORK = sys.argv[1], Path(sys.argv[2])
shutil.rmtree(WORK, ignore_errors=True)
subprocess.run(["git", "clone", "-q", str(Path.cwd()), str(WORK)], check=True)
subprocess.run(["git", "-C", str(WORK), "checkout", "-q", "-B", "partB-scratch", COMMIT], check=True)
subprocess.run(["git", "-C", str(WORK), "branch", "-f", "main", "origin/main"], check=True)
path = WORK / "theory/claims-bindings.json"
bindings = json.loads(path.read_text(encoding="utf-8"))
note = bindings["claim_map"]["interior-core"].get("note", "")
bindings["claim_map"]["interior-core"] = {"reason": note + " No row is minted for it; the register holds it retired, as "
                                                         "exterior-links."}
path.write_text(json.dumps(bindings, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
print("interior-core binding now:", json.dumps(bindings["claim_map"]["interior-core"], ensure_ascii=False)[:300])


def run(*argv):
    result = subprocess.run([sys.executable, ".github/scripts/claims_register.py", *argv], cwd=WORK,
                            capture_output=True, text=True)
    print(f"$ claims_register.py {' '.join(argv)} -> exit {result.returncode}")
    for line in (result.stdout + result.stderr).splitlines():
        if line.startswith(("wrote", "PASS", "FAIL", "BUILD", "RETIREMENT", "APPROVED", "approved claims", "refused",
                            "RULE", "INCOMPLETE", "STOPPED", "history rules", "REGISTER HISTORY")):
            print("  " + line[:400])
    return result.returncode


before = [json.loads(l) for l in (WORK / "theory/CLAIMS.jsonl").read_text().splitlines() if l.strip()]
run("build")
first = (WORK / "theory/CLAIMS.jsonl").read_bytes()
run("build")
print("second make pins changes nothing:", (WORK / "theory/CLAIMS.jsonl").read_bytes() == first)
for argv in (["check"], ["check", "--citations"], ["check", "--statements"]):
    run(*argv)
after = [json.loads(l) for l in (WORK / "theory/CLAIMS.jsonl").read_text().splitlines() if l.strip()]


def counts(rows):
    out = {}
    for row in rows:
        out[row["status"]] = out.get(row["status"], 0) + 1
    return dict(sorted(out.items()))


print("counts before:", len(before), counts(before))
print("counts after: ", len(after), counts(after))
old = {r["id"]: r for r in before}
declared = {d["id"] for d in bindings["retirements"]}
changed = [r["id"] for r in after if r["id"] not in declared and r != old.get(r["id"])]
print("rows other than the declared ones that changed:", changed)
for row in after:
    if row["id"] in declared:
        print("  ", row["id"], row["status"], row.get("retirement_ruling"), row.get("retirement_moved_to"))
example = next(r for r in after if r["id"] in declared and r["id"].startswith("CL-"))
print("one in full:", json.dumps(example, ensure_ascii=False, sort_keys=True))
