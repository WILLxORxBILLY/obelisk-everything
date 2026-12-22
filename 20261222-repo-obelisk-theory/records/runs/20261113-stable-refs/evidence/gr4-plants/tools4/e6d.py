import json, subprocess, sys, pathlib
C = pathlib.Path("/private/tmp/claude-501/-Users-will-Developer-obelisk/b7231f99-3b1b-42bc-9c17-de59801065a9/scratchpad/gr4/e6")
def sh(*a): return subprocess.run(a, cwd=C, capture_output=True, text=True)
sh("git", "reset", "-q", "--hard", "neworigin/gr3")
sys.path.insert(0, str(C / ".github/scripts")); import claims_register as cr
cp = C / "theory/CURRENT-POSITION.md"; t = cp.read_text(); line = "The input pole does not necessarily lean toward constitutive. [S40]\n\n"
assert t.count(line) == 1; cp.write_text(t.replace(line, ""))
previous = cr.load_register(C); history = cr.register_history(C); refused = []
rows, errors = cr.build(C, previous, refused=refused, amended=[], positions={}, committed=history.committed)
rows, ret = cr.retirement_state(C, history, rows)
_, _, rew, _ = cr.refused_state(C, history, refused)
(C / cr.REGISTER_PATH).write_text(cr.render(rows)); (C / cr.REFUSED_PATH).write_text(cr.render_refused(refused, rew.provenance))
print("bypass build errors:", errors[:3]); print("CL-014 now:", next(r["status"] for r in rows if r["id"] == "CL-014"))
sh("git", "commit", "-qam", "plant: CL-014 deleted, register written by the builder without its rules")
(C / "records/runs/plant-note.md").write_text("y\n"); sh("git", "add", "-A"); sh("git", "commit", "-qm", "plant: trivial")
for c in (["check"], ["check", "--statements"], ["build"]):
    p = sh("python3", ".github/scripts/claims_register.py", *c)
    print(f"$ {' '.join(c)} -> exit {p.returncode}")
    for l in (p.stdout + p.stderr).splitlines():
        if any(k in l for k in ("history rules:", "PASS", "APPROVED", "approved claims", "STOPPED")): print("   ", l[:300])
print("with origin/main restored as a remote name:")
sh("git", "remote", "rename", "neworigin", "origin")
p = sh("python3", ".github/scripts/claims_register.py", "check"); print(f"$ check -> exit {p.returncode}")
for l in (p.stdout + p.stderr).splitlines():
    if any(k in l for k in ("history rules:", "PASS", "APPROVED ROW", "approved claims")): print("   ", l[:300])
sh("git", "remote", "rename", "origin", "neworigin")
