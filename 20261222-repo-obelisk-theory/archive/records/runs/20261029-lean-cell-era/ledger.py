# tracker #107 (TC-030): compare every declaration of the seven original modules with the updated
# files. For each declaration: its signature text (from the keyword to the first top-level ':='
# or 'where', comments stripped, whitespace collapsed) and its body text. Prints a TSV.
# Usage: python3 ledger.py <repo root>
import re, sys
from pathlib import Path
sys.path.insert(0, str(Path(sys.argv[1]) / ".github/scripts"))
from check_proofs import strip_lean_comments, qualified_declarations, DECL_RE

root = Path(sys.argv[1]) / "theory/proofs/lean"
MODS = ["Core", "StateLaw", "Geometry", "Residual", "Model", "Coverage", "Interior"]

def decls(text):
    t = strip_lean_comments(text)
    q = qualified_declarations(text)
    starts = [(m.start(), m.group(2)) for m in DECL_RE.finditer(t)]
    # map written name -> list of qualified names in order (qualified_declarations preserves order)
    order = list(q.items())
    out = {}
    for idx, (pos, name) in enumerate(starts):
        end = starts[idx + 1][0] if idx + 1 < len(starts) else len(t)
        chunk = t[pos:end]
        chunk = re.split(r"^(?:namespace|end|section|noncomputable section|open|variable)\b", chunk, flags=re.M)[0]
        m = re.search(r":=|\bwhere\b", chunk)
        sig = " ".join(chunk[: m.start()].split()) if m else " ".join(chunk.split())
        body = " ".join(chunk[m.start():].split()) if m else ""
        full, (w, k) = order[idx]
        assert w == name
        out[full] = (k, sig, body)
    return out

print("module\tdeclaration\tkind\tsignature\tbody")
for m in MODS:
    old = decls((root / "history/2026-10-29-canonicle-originals/Obelisk" / f"{m}.lean").read_text(encoding="utf-8"))
    new = decls((root / "Obelisk" / f"{m}.lean").read_text(encoding="utf-8"))
    for name in list(old) + [n for n in new if n not in old]:
        if name not in new:
            print(f"{m}\t{name}\t{old[name][0]}\tREMOVED\t"); continue
        if name not in old:
            print(f"{m}\t{name}\t{new[name][0]}\tNEW\t"); continue
        sig = "same" if old[name][1] == new[name][1] else "CHANGED"
        body = "same" if old[name][2] == new[name][2] else "CHANGED"
        print(f"{m}\t{name}\t{new[name][0]}\t{sig}\t{body}")
