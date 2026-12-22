"""Re-key two register rows so the segmenting builder binds them again (tracker #211, workstream P3).

Agent-written, 2026-11-13, by ratchet for the head session b7231f99. Changes only the `key` field of CL-005 and
CL-012 in theory/CLAIMS.jsonl (or the register under --root); statement, status, approval and every other field
stay as they are. Run it once, before `claims_register.py build`; a second run changes nothing.

- CL-005: its key was set by hand (TC-038) to the hash of the whole of CURRENT-POSITION line 23. The builder now
  registers that line one tagged segment at a time: W-093's words, then W-018's. CL-005 is W-018's row (a session
  revision), so its key becomes the hash of the W-018 segment.
- CL-012: its key is the hash of its two-sentence text before TC-021 deleted the second sentence by hand
  ("The theory names no smallest unit of content", reversed by W-018). Its statement is the first sentence, which
  is the first segment of line 37; the key becomes the hash of its statement.

Usage: python3 records/runs/20261113-register-sync/rekey.py [--root ROOT] [--check]
"""
import argparse
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve()
sys.path.insert(0, str(HERE.parents[3] / ".github/scripts"))
import claims_register as cr  # noqa: E402


def targets(root: Path) -> dict:
    blocks = cr.cp_blocks(cr.read(cr.CP_PATH, root))
    w018 = [b for b in blocks if b.start == 23 and "W-018" in b.keys and b.segments > 1]
    if len(w018) != 1:
        raise SystemExit(f"expected one W-018 segment on {cr.CP_PATH}:23, found {len(w018)}")
    rows = {r["id"]: r for r in cr.load_register(root)}
    return {"CL-005": cr.match_key("carrier", w018[0].text),
            "CL-012": cr.match_key("carrier", rows["CL-012"]["statement"])}


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--root", type=Path, default=cr.OBELISK)
    parser.add_argument("--check", action="store_true", help="print what would change; write nothing")
    args = parser.parse_args()
    path = args.root / cr.REGISTER_PATH
    lines = path.read_text(encoding="utf-8").splitlines()
    keys = targets(args.root)
    out, changed = [], []
    for line in lines:
        row = json.loads(line)
        if row.get("id") in keys and row["key"] != keys[row["id"]]:
            changed.append((row["id"], row["key"], keys[row["id"]]))
            row["key"] = keys[row["id"]]
            line = json.dumps(row, ensure_ascii=False, sort_keys=True)
        out.append(line)
    for rid, before, after in changed:
        print(f"{rid}: key {before} -> {after}")
    if not changed:
        print("nothing to change")
    if changed and not args.check:
        path.write_text("\n".join(out) + "\n", encoding="utf-8")
        print(f"wrote {path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
