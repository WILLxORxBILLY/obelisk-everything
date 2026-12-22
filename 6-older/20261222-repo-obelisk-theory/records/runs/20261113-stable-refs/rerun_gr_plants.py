"""tracker #219 after review-219-GR3, and #224: rerun the reviewers' plant scripts UNCHANGED against a commit of this branch.

GR3's scripts (evidence/gr3-plants/tools/h.py and p2.py to p9.py) work on a fixed scratch repository, R in h.py, whose
branch `gr3` they reset to before each plant, with `main` as the base. This script points that repository's `gr3` at
the commit given (fetched from this worktree) and its `main` at this worktree's `main`, then runs each GR3 plant from a
copy of the tools folder (the scripts are not edited; the copy only keeps the run folder's evidence untouched), and runs
GR2's plants2.py (evidence/gr2-plants) against a clone of the same commit. The logs go to OUT_DIR.

  python3 records/runs/20261113-stable-refs/rerun_gr_plants.py COMMIT OUT_DIR

GR3's repository is the reviewer's scratch clone; this moves its two branch refs (their old values are printed first).
"""
import shutil
import subprocess
import sys
from pathlib import Path

HERE = Path.cwd()
COMMIT, OUT = sys.argv[1], Path(sys.argv[2])
COMMIT = subprocess.run(["git", "rev-parse", "--verify", f"{COMMIT}^{{commit}}"], capture_output=True, text=True,
                        check=True).stdout.strip()  # a fetch needs the full name
OUT.mkdir(parents=True, exist_ok=True)
TOOLS = HERE / "records/runs/20261113-stable-refs/evidence/gr3-plants/tools"
R = Path(next(line.split('"')[1] for line in (TOOLS / "h.py").read_text().splitlines() if line.startswith("R = ")))


def git(root, *args):
    return subprocess.run(["git", "-C", str(root), *args], capture_output=True, text=True)


log = []
if not (R / ".git").exists():
    subprocess.run(["git", "clone", "-q", str(HERE), str(R)], check=True)
log.append(f"GR3 repository {R}: gr3 was {git(R, 'rev-parse', 'gr3').stdout.strip() or '(none)'}, "
           f"main was {git(R, 'rev-parse', 'main').stdout.strip() or '(none)'}")
git(R, "merge", "--abort")
git(R, "reset", "-q", "--hard")
fetched = git(R, "fetch", "-q", str(HERE), f"+{COMMIT}:refs/heads/r224-tip", "+main:refs/heads/r224-main")
if fetched.returncode:
    raise SystemExit(f"fetch failed: {fetched.stderr}")
git(R, "checkout", "-q", "--detach", "r224-tip")
git(R, "branch", "-f", "gr3", "r224-tip")
git(R, "branch", "-f", "main", "r224-main")
git(R, "checkout", "-q", "gr3")
log.append(f"now gr3 = {git(R, 'rev-parse', 'gr3').stdout.strip()}, main = {git(R, 'rev-parse', 'main').stdout.strip()}")
if git(R, "rev-parse", "gr3").stdout.strip() != COMMIT:
    raise SystemExit("gr3 was not moved to the commit; nothing run\n" + "\n".join(log))
tools = OUT / "gr3-tools-copy"
shutil.rmtree(tools, ignore_errors=True)
shutil.copytree(TOOLS, tools)
for plant, args in (("p2", []), ("p3", []), ("p4", []), ("p5", ["forged"]), ("p5", ["tc044"]), ("p5", ["plain"]), ("p6", ["windows"]), ("p6", ["statement"]), ("p7", ["statement"]),
                    ("p7", ["nothing"]), ("p8", ["succession"]), ("p8", ["plain"]), ("p9", ["unstaged"]),
                    ("p9", ["staged"])):
    run = subprocess.run([sys.executable, f"{plant}.py", *args], cwd=tools, capture_output=True, text=True)
    name = "-".join([plant, *args])
    (OUT / f"gr3-{name}.log").write_text(run.stdout + run.stderr, encoding="utf-8")
    log.append(f"gr3 {name}: exit {run.returncode}; " + " | ".join(
        l.strip()[:160] for l in run.stdout.splitlines() if l.startswith("== ")))
git(R, "reset", "-q", "--hard", "gr3")
gr2 = HERE / "records/runs/20261113-stable-refs/evidence/gr2-plants/plants2.py"
work = OUT / "gr2-work"
shutil.rmtree(work, ignore_errors=True)
source = OUT / "gr2-source"
shutil.rmtree(source, ignore_errors=True)
subprocess.run(["git", "clone", "-q", str(HERE), str(source)], check=True)
git(source, "checkout", "-q", "-B", "tip", COMMIT)
git(source, "branch", "-f", "main", "origin/main")
run = subprocess.run([sys.executable, str(gr2), str(source), str(work)], capture_output=True, text=True)
(OUT / "gr2-plants2.log").write_text(run.stdout + run.stderr, encoding="utf-8")
log.append(f"gr2 plants2.py: exit {run.returncode}")
(OUT / "SUMMARY.txt").write_text("\n".join(log) + "\n", encoding="utf-8")
print("\n".join(log))
