#!/usr/bin/env python3
"""Run check_baseline on a root; write every finding to OUTFILE and a tab-separated hit list to OUTFILE.tsv; print a
tally (tracker #229, ratchet). Usage: tally.py ROOT OUTFILE [--report]. The configuration and the pictures are
this checkout's, so ROOT may be any tree."""
import collections
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[4] / ".github/scripts"))
import check_baseline as cb  # noqa: E402

root, out = Path(sys.argv[1]), Path(sys.argv[2])
HERE = Path(__file__).resolve().parents[4]
findings, notes, lines = cb.run(root, HERE / cb.DEFAULT_CONFIG, report="--report" in sys.argv,
                                pictures=HERE / "theory/superseded-pictures.json")
out.write_text("\n".join([*("exempt: " + l for l in lines), *notes, *map(str, findings)]) + "\n", encoding="utf-8")
rows = [f"{f.where}\t{f.picture}\t{f.match}\t{f.sentence}" for f in findings if f.kind == "ENDED PICTURE"]
Path(str(out) + ".tsv").write_text("\n".join(rows) + "\n", encoding="utf-8")
by = collections.Counter((f.where.split(":")[0], f.picture) if f.picture else (f.kind, "") for f in findings)
for k, v in sorted(by.items()):
    print(v, *k)
print("total", len(findings), "notes", len(notes))
