"""tracker #219, #224: rerun review-219-GR4's plant scripts UNCHANGED against a commit of this branch.

GR4's scripts (evidence/gr4-plants/tools4/, a copy of the reviewer's) work on a fixed scratch repository, R in g.py,
whose branch `gr3` they reset to before each plant, with `main` 6cc2c06c as the base. This points that repository's
`gr3` at COMMIT (fetched from this worktree; `main` is left at what the review used), runs every plant from a copy of
the tools folder, and writes one log per script to OUT_DIR. GR4's repository is the reviewer's scratch clone; this
moves its `gr3` ref only (its old value is printed first).

  python3 records/runs/20261113-stable-refs/rerun_gr4_plants.py COMMIT OUT_DIR
"""
import shutil
import subprocess
import sys
from pathlib import Path

HERE = Path.cwd()
COMMIT = subprocess.run(["git", "rev-parse", "--verify", f"{sys.argv[1]}^{{commit}}"], capture_output=True, text=True,
                        check=True).stdout.strip()
OUT = Path(sys.argv[2])
OUT.mkdir(parents=True, exist_ok=True)
TOOLS = HERE / "records/runs/20261113-stable-refs/evidence/gr4-plants/tools4"
R = Path(next(l.split('"')[1] for l in (TOOLS / "g.py").read_text().splitlines() if l.startswith("R = ")))


def git(*args):
    return subprocess.run(["git", "-C", str(R), *args], capture_output=True, text=True)


log = [f"GR4 repository {R}: gr3 was {git('rev-parse', 'gr3').stdout.strip()}, main {git('rev-parse', 'main').stdout.strip()}"]
git("merge", "--abort")
git("reset", "-q", "--hard")
fetched = git("fetch", "-q", str(HERE), f"+{COMMIT}:refs/heads/r224-gr4-tip")
if fetched.returncode:
    raise SystemExit(f"fetch failed: {fetched.stderr}")
git("checkout", "-q", "--detach", "r224-gr4-tip")
git("branch", "-f", "gr3", "r224-gr4-tip")
git("checkout", "-q", "-f", "gr3")
if git("rev-parse", "gr3").stdout.strip() != COMMIT:
    raise SystemExit("gr3 was not moved; nothing run")
log.append(f"now gr3 = {COMMIT}, main = {git('rev-parse', 'main').stdout.strip()}")
tools = OUT / "tools4-copy"
shutil.rmtree(tools, ignore_errors=True)
shutil.copytree(TOOLS, tools)
for script, plants in (("b.py", ["b1", "b2", "b3", "b3b", "b3c", "b4", "b4b", "b5", "b5c", "b6", "b7"]),
                       ("c.py", ["e1", "e1n", "c1", "c2", "c3", "c4"]),
                       ("d.py", ["d1", "d1b", "d3", "d3b", "d4", "d5"]),
                       ("e.py", ["e3", "e4", "e6"]), ("e6d.py", [])):
    for plant in plants or [None]:
        argv = [sys.executable, script] + ([plant] if plant else [])
        run = subprocess.run(argv, cwd=tools, capture_output=True, text=True)
        name = script[:-3] + (f"-{plant}" if plant else "")
        (OUT / f"{name}.log").write_text(run.stdout + run.stderr, encoding="utf-8")
        log.append(f"{name}: script exit {run.returncode}")
git("reset", "-q", "--hard", "gr3")
(OUT / "SUMMARY.txt").write_text("\n".join(log) + "\n", encoding="utf-8")
print("\n".join(log))
