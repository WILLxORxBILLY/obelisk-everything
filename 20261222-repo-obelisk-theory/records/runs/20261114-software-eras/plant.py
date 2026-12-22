#!/usr/bin/env python3
"""Plants each failure the ERAS test must catch, runs it, and restores the file (tracker #231; agent-written 2026-11-14).

Run from the repository root: python3 records/runs/20261114-software-eras/plant.py > records/runs/20261114-software-eras/plants.txt
"""
import json
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
PKG = ROOT / "package"
ERAS = PKG / "ERAS.json"
PY = str(PKG / ".venv/bin/python3")


def run(title: str) -> None:
    p = subprocess.run([PY, "-m", "unittest", "tests.test_eras"], cwd=PKG, capture_output=True, text=True)
    out = (p.stdout + p.stderr).strip().splitlines()
    fails = [l for l in out if l.startswith(("FAIL:", "ERROR:", "AssertionError"))]
    print(f"== PLANT: {title}\n   exit code {p.returncode}  ({'caught' if p.returncode else 'NOT CAUGHT'})")
    for l in fails[:4]:
        print("   " + l[:300])
    print("   last line: " + out[-1])


def with_eras(mutate, title):
    backup = ERAS.read_text(encoding="utf-8")
    try:
        d = json.loads(backup)
        mutate(d)
        ERAS.write_text(json.dumps(d, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        run(title)
    finally:
        ERAS.write_text(backup, encoding="utf-8")


def find(d, name):
    for g, items in d["groups"].items():
        for e in items:
            if e["path"].endswith(name):
                return g, e
    raise KeyError(name)


def drop_meg(d):
    g, e = find(d, "meg.py")
    d["groups"][g].remove(e)


def twice(d):
    g, e = find(d, "window.py")
    d["groups"]["history"].append(json.loads(json.dumps(e)))


def missing_path(d):
    g, e = find(d, "normalize.py")
    e["path"] = "package/src/obelisk/normalise.py"


def no_ruling(d):
    g, e = find(d, "flow.py")
    e["rulings"] = []


def unknown_ruling(d):
    g, e = find(d, "regions.py")
    e["rulings"] = ["W-9999"]


def wrong_group(d):
    g, e = find(d, "cells.py")
    d["groups"][g].remove(e)
    d["groups"]["current"].append(e)


print("Plants on package/ERAS.json and the sources, each reverted after its run.\n")
with_eras(drop_meg, "meg.py removed from ERAS.json (module missing)")
with_eras(twice, "window.py listed a second time, in history")
with_eras(missing_path, "a listed path that does not exist (normalise.py)")
with_eras(no_ruling, "history entry (flow.py) with no ruling")
with_eras(unknown_ruling, "history entry (regions.py) naming a ruling that is not in APPROVALS (W-9999)")
with_eras(wrong_group, "cells.py moved to current while its docstring says history")

# a docstring that no longer opens with its label
target = PKG / "src/obelisk/window.py"
backup = target.read_text(encoding="utf-8")
try:
    i = backup.index('"""') + 3
    j = backup.index("\n\n", i)
    target.write_text(backup[:i] + backup[j + 2:], encoding="utf-8")
    run("window.py docstring: label paragraph deleted")
finally:
    target.write_text(backup, encoding="utf-8")

# a docstring whose label names the wrong group
backup = target.read_text(encoding="utf-8")
try:
    target.write_text(backup.replace("ERA: current.", "ERA: history.", 1), encoding="utf-8")
    run("window.py docstring opens 'ERA: history.' while ERAS.json says current")
finally:
    target.write_text(backup, encoding="utf-8")

# a new module nobody listed
new = PKG / "src/obelisk/zz_unlisted.py"
try:
    new.write_text('"""A module nobody listed."""\n', encoding="utf-8")
    run("a new module zz_unlisted.py under package/src/obelisk")
finally:
    new.unlink()

# a README that lost its label
readme = PKG / "src/README.md"
backup = readme.read_text(encoding="utf-8")
try:
    readme.write_text(backup.split("\n\n", 1)[1], encoding="utf-8")
    run("package/src/README.md without its label")
finally:
    readme.write_text(backup, encoding="utf-8")

print("\nAfter the plants, the test on the restored tree:")
run("restored tree (expected: not a failure)")
sys.exit(0)
