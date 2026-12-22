"""Print (and with --write, set) the register pins (tracker #211, workstream P3).

Agent-written, 2026-11-13, by ratchet for the head session b7231f99. Computes, from the checkout this file sits in,
the values the register tests and check_all.py pin: the register file's sha256, the committed and rebuild map
hashes, the difference entries of `claims_register.py check --statements`, its differences count and sha256, and
the amendment entries. With --write it puts them into .github/scripts/test_claims_register.py (KNOWN_REGISTER_SHA256,
KNOWN_COMMITTED_MAP, KNOWN_REBUILD_MAP, KNOWN_ENTRIES, KNOWN_AMENDMENTS) and into check_all.py's REGISTER_SNAPSHOT.
It never writes the register. Re-pinning is the head's step after a reviewed register or carrier change; say why
in the commit.

Usage: python3 records/runs/20261113-register-sync/pins.py [--write]
"""
import argparse
import hashlib
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
SCRIPTS = ROOT / ".github/scripts"
sys.path.insert(0, str(SCRIPTS))
import claims_register as cr  # noqa: E402


def compute() -> dict:
    committed = cr.load_register(ROOT)
    refused, amended = [], []
    rows, errors = cr.build(ROOT, committed, refused=refused, amended=amended)
    if errors:
        raise SystemExit("the rebuild reports errors; fix them before pinning:\n" + "\n".join(errors))
    result = cr.compare_statements(committed, rows, refused)
    entries = cr.difference_entries(result, committed, rows)
    return {
        "register_sha256": hashlib.sha256((ROOT / cr.REGISTER_PATH).read_bytes()).hexdigest(),
        "committed_map_sha256": cr.map_sha(committed),
        "rebuild_map_sha256": cr.map_sha(rows),
        "entries": entries,
        "differences": len(entries),
        "differences_sha256": cr.sha256_text(json.dumps(entries)),
        "amendments": cr.amendment_entries(amended),
    }


def listing(name: str, items: list) -> str:
    body = "".join(f"    {tuple(item)!r},\n" for item in items)
    return f"{name} = [\n{body}]"


def write(pins: dict) -> None:
    path = SCRIPTS / "test_claims_register.py"
    text = path.read_text(encoding="utf-8")
    for name, key in (("KNOWN_REGISTER_SHA256", "register_sha256"), ("KNOWN_COMMITTED_MAP", "committed_map_sha256"),
                      ("KNOWN_REBUILD_MAP", "rebuild_map_sha256")):
        text, n = re.subn(rf'^{name} = "[^"\n]*"$', f'{name} = "{pins[key]}"', text, count=1, flags=re.M)
        assert n == 1, name
    for name, key in (("KNOWN_ENTRIES", "entries"), ("KNOWN_AMENDMENTS", "amendments")):
        pattern = rf"^{name} = (?:@@[A-Z]+@@|\[\n(?:    .*\n)*\]|\[\])$"
        text, n = re.subn(pattern, lambda _m: listing(name, pins[key]), text, count=1, flags=re.M)
        assert n == 1, name
    path.write_text(text, encoding="utf-8")
    path = SCRIPTS / "check_all.py"
    text = path.read_text(encoding="utf-8")
    start = text.index("REGISTER_SNAPSHOT = dict(")
    end = text.index("\n)\n", start)
    block = text[start:end]
    for key in ("register_sha256", "differences_sha256", "committed_map_sha256", "rebuild_map_sha256"):
        block, n = re.subn(rf'^    {key}="[0-9a-f]*",$', f'    {key}="{pins[key]}",', block, count=1, flags=re.M)
        assert n == 1, key
    block, n = re.subn(r"^    differences=\d+,$", f"    differences={pins['differences']},", block, count=1, flags=re.M)
    assert n == 1, "differences"
    path.write_text(text[:start] + block + text[end:], encoding="utf-8")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args()
    pins = compute()
    for key in ("register_sha256", "committed_map_sha256", "rebuild_map_sha256", "differences", "differences_sha256"):
        print(f"{key}: {pins[key]}")
    print(listing("KNOWN_ENTRIES", pins["entries"]))
    print(listing("KNOWN_AMENDMENTS", pins["amendments"]))
    if args.write:
        write(pins)
        print("wrote the pins into test_claims_register.py and check_all.py")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
