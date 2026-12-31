"""Emit instructions only. Rust independently evaluates the real turn words."""
import csv
import hashlib
import os
import sys

import machine as m


def emit():
    with (m.DATA / "words.csv").open() as f:
        rows = {r["module"]: r for r in csv.DictReader(f)}
    compact=os.getenv("CONTACT_COMPACT")=="1"
    if compact:
        from compact import arm
        with (m.DATA/"compact.csv").open() as f:
            rows.update((r["operation"],r) for r in csv.DictReader(f))
    for op in ("Pack", "Expand", "Load", "Join", "Split", "Open", "Zip", "Unzip"):
        end, words = arm(op) if compact and op in ("Join","Split") else m.program(op)
        raw = m.pack(words)
        assert len(words) == int(rows[op]["blocks"])
        assert hashlib.sha256(raw).hexdigest() == rows[op]["sha256"]
        sys.stdout.buffer.write(f"{op} {end} {len(words)}\n".encode())
        sys.stdout.buffer.write(raw)


if __name__ == "__main__":
    if not __debug__:
        sys.exit("Assertions required")
    emit()
