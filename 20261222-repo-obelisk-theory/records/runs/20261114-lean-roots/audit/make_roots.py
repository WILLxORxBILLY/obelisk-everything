# SPDX-License-Identifier: MIT
"""Write theory/proofs/lean/ROOTS.json, the four Lean roots and reproduce.sh from audit/ROOTS.json (tracker #222).

Agent-written 2026-11-14 (alpha-trion for the head session b7231f99). It copies audit/ROOTS.json (written by
classify.py) to theory/proofs/lean/ROOTS.json and runs `.github/scripts/lean_roots.py --write`, which generates the
roots and reproduce.sh from it (since review-222 finding 4 the generator lives there, so that check_proofs.py can
compare byte for byte). On its first run it moved the dated notes that stood at the top of Obelisk.lean at main
5b0c7141 to theory/proofs/lean/history/ROOT-NOTES.md, word for word. It touches no module under Obelisk/ and no
check/ file. Run from the repository root:  python3 records/runs/20261114-lean-roots/audit/make_roots.py
"""

from __future__ import annotations

import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[4]
HERE = Path(__file__).resolve().parent
LEAN = ROOT / "theory" / "proofs" / "lean"
BASE = "5b0c7141"


def main() -> None:
    notes_target = LEAN / "history" / "ROOT-NOTES.md"
    if not notes_target.exists():
        old = subprocess.run(["git", "-C", str(ROOT), "show", f"{BASE}:theory/proofs/lean/Obelisk.lean"],
                             capture_output=True, text=True, check=True).stdout.splitlines()
        first_import = next(i for i, line in enumerate(old) if line.startswith("import "))
        notes = old[:first_import]
        assert all(line.startswith("--") for line in notes), "unexpected non-comment line in the old notes"
        body = ["# Notes formerly at the top of Obelisk.lean (history)", "",
                "tracker #222. Moved here word for word on 2026-11-14 (agent-written; alpha-trion for the head session",
                "`b7231f99`). They are lines 1 to " + str(first_import) + f" of `Obelisk.lean` at `main` `{BASE}`.",
                "", "```text", *notes, "```", ""]
        notes_target.write_text("\n".join(body), encoding="utf-8")
    shutil.copyfile(HERE / "ROOTS.json", LEAN / "ROOTS.json")
    subprocess.run([sys.executable, str(ROOT / ".github" / "scripts" / "lean_roots.py"), "--write"], check=True)


if __name__ == "__main__":
    main()
