# tracker #104 (W-070 scope): read-only probe. For every live register row whose source is a carrier
# (CURRENT-POSITION, RULES, THEORY), is its statement found word for word in the current carriers?
# Usage: python3 -B anchor_probe.py <root>   (writes nothing)
import json, re, sys
from pathlib import Path
root = Path(sys.argv[1])
sys.path.insert(0, str(root / ".github/scripts"))
import claims_register as cr
rows = cr.load_register(root)
carriers = {p: cr.collapse(cr.strip_markup(re.sub(r"(?m)^> ?", "", (root / p).read_text(encoding="utf-8"))))
            for p in (cr.CP_PATH, cr.RULES_PATH, cr.THEORY_PATH)}
def flat(t): return cr.collapse(cr.strip_markup(t or ""))
out = {"found": [], "found_elsewhere": [], "missing_noted": [], "missing_unnoted": []}
for r in rows:
    if r.get("status") not in cr.LIVE or r["kind"] not in ("carrier", "editorial"):
        continue
    s = flat(r["statement"])
    paths = [c["path"] for c in r.get("carriers", []) if c.get("path") in carriers] or [(r.get("source") or {}).get("path")]
    own = any(p in carriers and s in carriers[p] for p in paths)
    other = any(s in t for t in carriers.values())
    noted = any(k in r for k in ("tc_applied", "tc_note", "revised_from"))
    key = "found" if own else "found_elsewhere" if other else "missing_noted" if noted else "missing_unnoted"
    out[key].append(r["id"])
for k, v in out.items():
    print(f"{k}: {len(v)}" + (f": {', '.join(v)}" if k != "found" else ""))
