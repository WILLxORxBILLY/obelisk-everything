"""tracker #223: apply exact replacements to one carrier. Each old text must occur exactly once.

Usage: python3 apply.py <file> <edits.py>; edits.py defines EDITS = [(old, new), ...].
"""
import runpy
import sys

path, edits_path = sys.argv[1], sys.argv[2]
edits = runpy.run_path(edits_path)["EDITS"]
text = open(path, encoding="utf-8").read()
for i, (old, new) in enumerate(edits, 1):
    n = text.count(old)
    if n != 1:
        sys.exit(f"edit {i}: old text occurs {n} times: {old[:90]!r}")
    text = text.replace(old, new)
open(path, "w", encoding="utf-8").write(text)
print(f"{path}: {len(edits)} edits applied")
