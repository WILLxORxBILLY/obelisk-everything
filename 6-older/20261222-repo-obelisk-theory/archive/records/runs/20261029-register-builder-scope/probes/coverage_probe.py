# tracker #104 (W-070 scope): read-only probe, reverse direction. For each carrier block the builder reads
# and refuses (tracker #68), does any live register row name that line as its carrier, or hold words of it?
# Usage: python3 -B coverage_probe.py <root>   (writes nothing; build() runs in memory only)
import sys
from pathlib import Path
root = Path(sys.argv[1]); sys.path.insert(0, str(root / ".github/scripts"))
import claims_register as cr
committed = cr.load_register(root)
refused = []
rows, errors = cr.build(root, committed, refused=refused)
live = [r for r in committed if r.get("status") in cr.LIVE]
by_line = {}
for r in live:
    for ref in cr.carrier_refs(r):
        by_line.setdefault(ref, []).append(r["id"])
for e in refused:
    if e["kind"] != "carrier": continue
    ref = e["refs"][0]
    text = cr.collapse(e["row"]["statement"])
    holds = [r["id"] for r in live if r["kind"] == "carrier" and len(cr.collapse(r["statement"])) > 30
             and cr.collapse(r["statement"])[:60] in text]
    print(f"{e['label']}: live rows naming this line: {by_line.get(ref, []) or '-'}; live rows whose opening words it holds: {holds or '-'}")
