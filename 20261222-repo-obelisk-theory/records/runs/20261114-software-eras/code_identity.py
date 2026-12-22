#!/usr/bin/env python3
"""Shows that each package/src/obelisk module is AST-identical to HEAD apart from its module docstring, and that the old docstring is kept inside the new one (tracker #231; agent-written 2026-11-14).

Run from the repository root before the commit: python3 records/runs/20261114-software-eras/code_identity.py
"""
import ast
import glob
import subprocess
import sys


def strip(src):
    t = ast.parse(src)
    if t.body and isinstance(t.body[0], ast.Expr) and isinstance(getattr(t.body[0], "value", None), ast.Constant) \
            and isinstance(t.body[0].value.value, str):
        t.body = t.body[1:]
    return ast.dump(t)


BASE = sys.argv[1] if len(sys.argv) > 1 else "5b0c7141"
bad = 0
for f in sorted(glob.glob("package/src/obelisk/**/*.py", recursive=True)):
    old = subprocess.run(["git", "show", BASE + ":" + f], capture_output=True, text=True).stdout
    new = open(f).read()
    same = strip(old) == strip(new)
    kept = (ast.get_docstring(ast.parse(old), clean=False) or "") in (ast.get_docstring(ast.parse(new), clean=False) or "")
    bad += (not same) + (not kept)
    print(f, "code-identical" if same else "CODE DIFFERS", "old-docstring-kept" if kept else "DOC CHANGED")
print("problems:", bad)
sys.exit(1 if bad else 0)
