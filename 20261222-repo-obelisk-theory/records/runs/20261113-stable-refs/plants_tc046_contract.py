"""tracker #224: the head's plants on the research contract after TC-046, in a scratch clone (never here).

Plant 1: one character changed in the new THEORY.md section 8 ("8. The inside of the cone"), once in its heading and
once in its body. Plant 2: one character changed in a history file that holds moved words: in the W-015 sentence of
theory/history/THEORY-history-notes-20261114.md, and in a sentence of theory/history/THEORY-section-8-archived-20261114.md.
For each, the checks that could catch it are run and their exit codes printed: the research contract
(check_research.mjs), the claims register (`check`), the governance check, and the drift check on the pages when its
tool is given.

  python3 records/runs/20261113-stable-refs/plants_tc046_contract.py COMMIT WORK [BASELINE_WORKTREE]
"""
import shutil
import subprocess
import sys
from pathlib import Path

COMMIT, WORK = sys.argv[1], Path(sys.argv[2])
BASELINE = Path(sys.argv[3]) if len(sys.argv) > 3 else None
HERE = Path.cwd()


def fresh(name):
    root = WORK / name
    shutil.rmtree(root, ignore_errors=True)
    subprocess.run(["git", "clone", "-q", str(HERE), str(root)], check=True)
    subprocess.run(["git", "-C", str(root), "checkout", "-q", "-B", "plant", COMMIT], check=True)
    subprocess.run(["git", "-C", str(root), "branch", "-f", "main", "origin/main"], check=True)
    modules = HERE / ".github/scripts/node_modules"
    if modules.exists():
        subprocess.run(["cp", "-cR", str(modules), str(root / ".github/scripts/node_modules")], check=True)
    return root


def edit(root, path, old, new):
    file = root / path
    text = file.read_text(encoding="utf-8")
    assert text.count(old) >= 1, (path, old)
    file.write_text(text.replace(old, new, 1), encoding="utf-8")


def checks(root, label):
    print(f"## {label}")
    runs = [["node", ".github/scripts/check_research.mjs"],
            [sys.executable, ".github/scripts/claims_register.py", "check"],
            [sys.executable, ".github/scripts/check_governance.py"]]
    if BASELINE:
        runs.append([sys.executable, str(BASELINE / ".github/scripts/check_baseline.py"), "--root", ".", "--config",
                     str(BASELINE / ".github/scripts/baseline_zones.json"), "--pictures",
                     str(BASELINE / "theory/superseded-pictures.json"), "--report"])
    for argv in runs:
        result = subprocess.run(argv, cwd=root, capture_output=True, text=True)
        name = Path(argv[1]).name + (" " + argv[2] if len(argv) > 2 and not argv[2].startswith("-") else "")
        lines = [l.strip() for l in (result.stdout + result.stderr).splitlines()
                 if any(k in l for k in ("missing", "FAIL", "PASS", "failure", "STOP", "differ", "changed", "\"status\""))]
        print(f"$ {name} -> exit {result.returncode}")
        for line in lines[:4]:
            print("  " + line[:300])
    print()


for label, path, old, new in (
        ("plant 1a: one character of section 8's heading", "theory/THEORY.md", "## 8. The inside of the cone",
         "## 8. The inside of the cone!"),
        ("plant 1b: one character of section 8's body", "theory/THEORY.md", "\n## 8. The inside of the cone\n\n",
         None),
        ("plant 2a: one character of the W-015 sentence in the history notes",
         "theory/history/THEORY-history-notes-20261114.md", "Adoption remains separate and unruled (W-015)",
         "Adoption remains separate and unruled (W-016)"),
        ("plant 2b: one character in the archived section 8", "theory/history/THEORY-section-8-archived-20261114.md",
         None, None)):
    root = fresh(label.split(":")[0].replace(" ", "-"))
    text = (root / path).read_text(encoding="utf-8")
    if old is None or new is None:
        # the first letter after the given anchor (or the first body letter of the file) becomes a different letter
        start = text.index(old) + len(old) if old else text.index("\n\n") + 2
        while not text[start].isalpha():
            start += 1
        changed = text[:start] + ("x" if text[start] != "x" else "y") + text[start + 1:]
        (root / path).write_text(changed, encoding="utf-8")
        print(f"(changed {text[start]!r} at character {start} of {path})")
    else:
        edit(root, path, old, new)
    checks(root, label)
