"""tracker #219 (review-219-GR2 finding 4): plant N3 as the review describes it, with no declaration, against a clone.

RULES T31 "H1 stays a hypothesis (T17)." becomes "H1 stays proved (T17).", once with nothing else and once with one
newline appended to TC-044 (the approved change record on main). Prints build's and check's exit codes and every line
that names the rule. Clones only the local repository given; writes only under WORK.

  python3 records/runs/20261113-stable-refs/plant_n3.py SOURCE_REPO WORK_DIR
"""
import pathlib
import shutil
import subprocess
import sys

SRC, WORK = sys.argv[1], pathlib.Path(sys.argv[2])
RULES = "theory/formalization/RULES.md"
TC44 = "theory/changes/TC-044-the-model-as-he-holds-it.md"
KEEP = ("APPROVED WORDS WITHOUT A NEW APPROVAL", "approved rows new since the base", "BUILD STOPPED", "NEW REFUSED",
        "REWORDING DECLARATION REFUSED", "refused entries:", "PASS:", "wrote")

for touched in (False, True):
    root = WORK / f"N3-{'touched' if touched else 'plain'}"
    shutil.rmtree(root, ignore_errors=True)
    subprocess.run(["git", "clone", "-q", SRC, str(root)], check=True)
    subprocess.run(["git", "checkout", "-q", "-b", "plant"], cwd=root, check=True)
    path = root / RULES
    text = path.read_text(encoding="utf-8")
    assert text.count("H1 stays a hypothesis (T17).") == 1
    path.write_text(text.replace("H1 stays a hypothesis (T17).", "H1 stays proved (T17)."), encoding="utf-8")
    if touched:
        with (root / TC44).open("a", encoding="utf-8") as handle:
            handle.write("\n")
    print(f"## N3, {'with a newline appended to TC-044' if touched else 'nothing else changed'}")
    for command in (["build"], ["check"]):
        run = subprocess.run(["python3", ".github/scripts/claims_register.py", *command], cwd=root,
                             capture_output=True, text=True)
        print(f"$ claims_register.py {' '.join(command)}  -> exit {run.returncode}")
        for line in (run.stdout + run.stderr).splitlines():
            if line.strip().startswith(KEEP):
                print("  " + line.strip())
    print()
