# SPDX-License-Identifier: MIT
"""Planted failures for the roots check, run in the real working tree and reverted (tracker #222).

Agent-written 2026-11-14 (alpha-trion). For each plant: keep the file's bytes, make the change, run
`python3 .github/scripts/check_proofs.py`, record its exit code and error lines, put the bytes back and confirm
the sha256 is the same as before. Finally the check is run once more on the restored tree. Writes ../planted.txt.
The unit tests in .github/scripts/test_check_proofs.py (class RootsTests) make the same plants in temporary copies.
"""

from __future__ import annotations

import hashlib
import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[4]
LEAN = ROOT / "theory" / "proofs" / "lean"
OUT = Path(__file__).resolve().parent.parent / "planted.txt"


def run_check() -> tuple[int, list[str]]:
    r = subprocess.run([sys.executable, str(ROOT / ".github" / "scripts" / "check_proofs.py")], capture_output=True, text=True)
    return r.returncode, [l for l in (r.stdout + r.stderr).splitlines() if l.strip()]


def roots_edit(change):
    def apply(text: str) -> str:
        data = json.loads(text)
        change(data)
        return json.dumps(data, indent=1, ensure_ascii=False) + "\n"
    return apply


PLANTS = [
    ("a module in two groups (SlideLaw also listed as a candidate in ROOTS.json)", LEAN / "ROOTS.json",
     roots_edit(lambda d: d["modules"]["candidate"].update({"SlideLaw": "planted"}))),
    ("a module in no group (SlideLaw removed from ROOTS.json)", LEAN / "ROOTS.json",
     roots_edit(lambda d: d["modules"]["history"].pop("SlideLaw"))),
    ("a history module listed in the default root (import Obelisk.Interior added to Obelisk.lean)", LEAN / "Obelisk.lean",
     lambda t: t + "import Obelisk.Interior\n"),
    ("a root check dropped from reproduce.sh (lake env lean ObeliskHistory.lean)", ROOT / "theory" / "proofs" / "reproduce.sh",
     lambda t: t.replace("\nlake env lean ObeliskHistory.lean\n", "\n")),
]


def main() -> int:
    lines = ["# Planted failures of the roots check, in the working tree, each reverted (tracker #222)", ""]
    status = 0
    code, out = run_check()
    lines.append(f"before: exit {code}; {out[-1] if out else ''}")
    for label, path, change in PLANTS:
        before = path.read_bytes()
        digest = hashlib.sha256(before).hexdigest()
        try:
            path.write_text(change(before.decode("utf-8")), encoding="utf-8")
            code, out = run_check()
        finally:
            path.write_bytes(before)
        restored = hashlib.sha256(path.read_bytes()).hexdigest() == digest
        lines += ["", f"## {label}", f"file: {path.relative_to(ROOT)}; check exit {code}; reverted, sha256 unchanged: {restored}"]
        lines += [f"    {l}" for l in out]
        if code == 0 or not restored:
            status = 1
    code, out = run_check()
    lines += ["", f"after all reverts: exit {code}; {out[-1] if out else ''}"]
    if code != 0:
        status = 1
    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("\n".join(lines))
    return status


if __name__ == "__main__":
    raise SystemExit(main())
