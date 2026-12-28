"""Compare obl_native.py with the obelisk-lang engine's JSON output on every native .obl
program in the collection that has one (outside the graph-form banks)."""
import json, sys, os, glob
here = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, here); import obl_native as O
root = os.path.join(here, "..", "..", "20261222-repo-obelisk-obl-foundations")
pairs = sorted(p for p in glob.glob(os.path.join(root, "**", "*.obl"), recursive=True)
               if os.path.exists(p[:-4] + ".json") and "/banks/" not in p)
agree = total = skipped = 0; bad = []
for p in pairs:
    eng = json.load(open(p[:-4] + ".json"))["payload"]["result"]["judgments"]
    mine = O.run(p)
    for (h, mo, ok), j in zip(mine, eng):
        if ok is None: skipped += 1; continue
        total += 1; good = ok == j["satisfied"] and h == j["head"] and mo == j["mode"]; agree += good
        if not good: bad.append((os.path.relpath(p, root), h, mo))
    if len(mine) != len(eng): bad.append((os.path.relpath(p, root), "count", len(mine), len(eng)))
print(f"{len(pairs)} native programs with engine output; force/covers judgments: {agree}/{total} agree with the engine; "
      f"{skipped} build/derive/compose judgments not read here; problems: {bad}")
