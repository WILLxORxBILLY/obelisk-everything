"""tracker #235 experiment: rebuild the claims-list rows in a scratch copy (no git) and diff them, field by field,
against the committed theory/CLAIMS.jsonl. Usage: python3 rowdiff.py <copy root> [row key ...]"""
import json, sys, importlib.util
from pathlib import Path
root = Path(sys.argv[1])
spec = importlib.util.spec_from_file_location("cr", root / ".github/scripts/claims_register.py")
cr = importlib.util.module_from_spec(spec); sys.modules["cr"] = cr; spec.loader.exec_module(cr)
prev = [json.loads(l) for l in (root / "theory/CLAIMS.jsonl").read_text().splitlines() if l.strip()]
rows, errors = cr.build(root, previous=prev, committed={r["id"] for r in prev})
by_key = {r["key"]: r for r in prev}
new_key = {r["key"]: r for r in rows}
print("errors:", len(errors)); [print("  ", e[:300]) for e in errors[:10]]
print("rows before/after:", len(prev), len(rows))
changed = 0
for k in sorted(set(by_key) | set(new_key)):
    a, b = by_key.get(k), new_key.get(k)
    if a is None or b is None:
        print("ONLY", "after" if a is None else "before", k); changed += 1; continue
    fields = sorted(f for f in set(a) | set(b) if a.get(f) != b.get(f))
    if fields:
        changed += 1
        print("CHANGED", k, a.get("id"), fields)
        for f in fields:
            print("   ", f, ":", json.dumps(a.get(f))[:300], "->", json.dumps(b.get(f))[:300])
print("rows changed:", changed)
