"""tracker #223, after review-223: apply edits_r2.FILES; each old text must occur exactly once in its file."""
import runpy
import sys

files = runpy.run_path(sys.argv[1])["FILES"]
for path, edits in files.items():
    text = open(path, encoding="utf-8").read()
    for i, (old, new) in enumerate(edits, 1):
        n = text.count(old)
        if n != 1:
            sys.exit(f"{path} edit {i}: old text occurs {n} times: {old[:90]!r}")
        text = text.replace(old, new)
    open(path, "w", encoding="utf-8").write(text)
    print(f"{path}: {len(edits)} edits")
