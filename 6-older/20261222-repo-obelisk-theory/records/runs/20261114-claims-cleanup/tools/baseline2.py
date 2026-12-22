"""Run tracker #229's updated drift check on a tree (scratch helper). usage: baseline2.py <root> <outfile>"""
import subprocess, sys
W = "/Users/will/Developer/obelisk/.claude/worktrees/agent-a006b7874ff3c620c"
root, out = sys.argv[1], sys.argv[2]
r = subprocess.run([sys.executable, f"{W}/.github/scripts/check_baseline.py", "--root", root, "--config",
                    f"{W}/.github/scripts/baseline_zones.json", "--pictures", f"{W}/theory/superseded-pictures.json",
                    "--only", "theory/formalization/RULES.md", "theory/THEORY.md"], cwd=root, capture_output=True, text=True)
open(out, "w").write(r.stdout + r.stderr)
print("exit", r.returncode)
for f in ("theory/formalization/RULES.md", "theory/THEORY.md"):
    hits = [l for l in (r.stdout + r.stderr).splitlines() if f + ":" in l]
    print(f, len(hits))
    for h in hits:
        print("  ", h[:300])
print((r.stdout + r.stderr).strip().splitlines()[-1][:300] if (r.stdout + r.stderr).strip() else "")
