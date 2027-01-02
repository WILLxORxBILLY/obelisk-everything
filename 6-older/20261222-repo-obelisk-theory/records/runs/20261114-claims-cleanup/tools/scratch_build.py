"""Scratch test for tracker #224 part B: copy the tree, run today's builder, then a builder patched only to skip a
missing section E, and report. Nothing here is committed."""
import shutil, subprocess, sys
from pathlib import Path
T = Path("/Users/will/Developer/obelisk/.claude/worktrees/agent-a3fb0c1f3c28aa460")
S = Path("/private/tmp/claude-501/-Users-will-Developer-obelisk/b7231f99-3b1b-42bc-9c17-de59801065a9/scratchpad/224b")
tree = S / "tree"
if tree.exists():
    shutil.rmtree(tree)
subprocess.run(["cp", "-cR", str(T), str(tree)], check=True)
cmd = sys.argv[1:] or ["build"]
r = subprocess.run([sys.executable, ".github/scripts/claims_register.py", *cmd], cwd=tree, capture_output=True, text=True)
(S / "build-unpatched.txt").write_text(r.stdout + r.stderr)
print("UNPATCHED exit", r.returncode); print((r.stdout + r.stderr)[-600:])
p = tree / ".github/scripts/claims_register.py"
s = p.read_text()
old = '    s, e = span("E. The interior")\n'
assert s.count(old) == 1
s = s.replace(old, '    if not any(l.lstrip("#").strip().startswith("E. The interior") for _, l in heads):\n'
                   '        return claims  # SCRATCH PATCH (tracker #224 part B test only)\n' + old)
old2 = '        if row is None or row.get("status") == "retired":\n            errors.append(f"{APPROVALS_PATH}: {key} rules on unknown'
assert s.count(old2) == 1
s = s.replace(old2, '        if row is not None and row.get("status") == "retired" and row["id"] in {d["id"] for d in json.loads(read(BINDINGS_PATH)).get("retirements", [])}:\n            continue  # SCRATCH PATCH 2\n' + old2)
p.write_text(s)
r = subprocess.run([sys.executable, ".github/scripts/claims_register.py", *cmd], cwd=tree, capture_output=True, text=True)
(S / "build-patched.txt").write_text(r.stdout + r.stderr)
print("PATCHED exit", r.returncode)
print("\n".join(l[:400] for l in (r.stdout + r.stderr).splitlines() if not l.startswith("    "))[:8000])
for extra in (["check"], ["check", "--statements"], ["check", "--citations"]):
    r = subprocess.run([sys.executable, ".github/scripts/claims_register.py", *extra], cwd=tree, capture_output=True, text=True)
    (S / f"patched-{'-'.join(extra)}.txt").write_text(r.stdout + r.stderr)
    tail = (r.stdout + r.stderr).strip().splitlines()
    print("PATCHED", " ".join(extra), "exit", r.returncode, "|", tail[-1][:300] if tail else "")
