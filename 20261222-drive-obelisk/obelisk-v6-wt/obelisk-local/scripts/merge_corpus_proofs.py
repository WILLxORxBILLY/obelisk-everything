"""Freeze proof attempts as evidence. Prefer successful replay with the original resolver."""

import gzip
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]


def main():
    base, retry = (
        json.loads((ROOT / ".validation" / name).read_bytes())
        for name in ("lean-corpus.json", "lean-corpus-retry.json")
    )
    if base.keys() != retry.keys() or len(base) != 917:
        raise SystemExit("Expected two attempts for the same 917 original modules")
    result = {}
    for k, original in base.items():
        second = retry[k]
        if second["status"] == "compiled" and original["status"] != "compiled":
            result[k] = {**second, "resolver": "nearest_or_unique", "first_status": original["status"]}
        else:
            result[k] = {**original, "resolver": "original", "retry_status": second["status"]}
    raw = json.dumps(result, ensure_ascii=True, sort_keys=True, separators=(",", ":")).encode()
    (ROOT / "docs/lean-corpus-evidence.json.gz").write_bytes(gzip.compress(raw, compresslevel=9, mtime=0))


if __name__ == "__main__":
    main()
