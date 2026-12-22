from g import *
import shutil
which = sys.argv[1:]
def want(n): return not which or n in which
W = R.parent
def chk(root, label):
    for c in (("check",), ("check", "--statements")):
        p = sh("python3", ".github/scripts/claims_register.py", *c, cwd=root)
        keep = [l for l in (p.stdout + p.stderr).splitlines() if any(k in l for k in ("history rules:", "STOPPED", "PASS", "APPROVED", "REFUSED", "approved claims", "RULE BROKEN", "INCOMPLETE"))]
        print(f"  [{label}] $ {' '.join(c)} -> exit {p.returncode}"); [print("     ", l[:420]) for l in keep[:6]]
if want("e3"):
    reset(); src = next((R / "research/program/candidates").glob("C-0*.md"), None) if (R / "research/program/candidates").exists() else None
    print("  candidate folder sample:", src)
if want("e4"):
    reset(); sh("git", "branch", "-f", "main", "gr3")  # as if #224 had landed on main
    sh("git", "checkout", "-q", "-B", "old", "6cc2c06c"); wr("records/runs/plant-note.md", "plant\n"); sh("git", "add", "-A"); sh("git", "commit", "-qm", "plant: unrelated")
    m = sh("git", "merge", "--no-ff", "--no-commit", "main"); print("  merge rc", m.returncode, m.stdout[-200:], m.stderr[-200:])
    chk(R, "e4 open merge of main (=#224 tip) into a branch cut at 6cc2c06c")
    sh("git", "commit", "-qm", "merge main"); chk(R, "e4 after the merge commit")
    sh("git", "checkout", "-q", "-f", "main"); chk(R, "e5 on main itself (main = #224 tip, HEAD = main)")
    sh("git", "checkout", "-q", "-f", "gr3"); sh("git", "branch", "-f", "main", "6cc2c06c"); sh("git", "branch", "-D", "old")
if want("e6"):
    C = W / "e6"; shutil.rmtree(C, ignore_errors=True); subprocess.run(["git", "clone", "-q", "-b", "gr3", str(R), str(C)], check=True)
    sh("git", "remote", "rename", "origin", "neworigin", cwd=C); print("  refs:", sh("git", "branch", "-a", cwd=C).stdout.replace("\n", " "))
    chk(C, "e6 fresh clone, only neworigin/main")
    # the fallback base is HEAD^: plant a forged register row one commit back
    rs = [json.loads(l) for l in (C / REG).read_text().splitlines() if l.strip()]
    for r in rs:
        if r["id"] == "CL-043": r["statement"] = r["statement"].replace("0 < L2 ≤ 1.", "0 < L2 < 1.")
    (C / REG).write_text("".join(json.dumps(r, ensure_ascii=False, sort_keys=True) + "\n" for r in rs))
    t = (C / CP).read_text(); (C / CP).write_text(t.replace("0 < L2 ≤ 1. [S44]", "0 < L2 < 1. [S44]"))
    sh("git", "commit", "-qam", "plant: CL-043 reworded, register hand-edited", cwd=C)
    chk(C, "e6b commit 1 (forged), only neworigin/main")
    (C / "records/runs/plant-note.md").write_text("x\n"); sh("git", "add", "-A", cwd=C); sh("git", "commit", "-qm", "plant: trivial", cwd=C)
    chk(C, "e6c commit 2 (trivial) on top, only neworigin/main")
