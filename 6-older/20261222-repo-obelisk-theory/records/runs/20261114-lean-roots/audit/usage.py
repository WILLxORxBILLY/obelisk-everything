# SPDX-License-Identifier: MIT
"""Declaration-level usage scan of the Lean modules (tracker #222). Agent-written 2026-11-14 (alpha-trion).

Step 1 (`python3 usage.py write`): writes Usage.lean (usage_header.lean, one `import Obelisk.<M>` per module,
usage_body.lean) next to itself. Step 2: from theory/proofs/lean run
`lake env lean <run folder>/audit/Usage.lean > <run folder>/audit/usage.txt` (every module must be built).
Step 3 (`python3 usage.py report`): reads usage.txt, audit.json and ROOTS.json and writes ../usage.md: for each
module the Obelisk modules its declarations actually use, against the modules it imports; and every use of a
history-group module by a module of another group (the mathematics reused, by declaration).
"""

from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent


def write() -> None:
    audit = json.loads((HERE / "audit.json").read_text(encoding="utf-8"))
    imports = "".join(f"import Obelisk.{m}\n" for m in sorted(audit["report"]))
    text = (HERE / "usage_header.lean").read_text(encoding="utf-8") + imports + (HERE / "usage_body.lean").read_text(encoding="utf-8")
    (HERE / "Usage.lean").write_text(text, encoding="utf-8")


def report() -> None:
    audit = json.loads((HERE / "audit.json").read_text(encoding="utf-8"))["report"]
    roots = json.loads((HERE / "ROOTS.json").read_text(encoding="utf-8"))
    group = {m: g for g, ms in roots["modules"].items() for m in ms}
    uses: dict[str, list[str]] = {}
    for line in (HERE / "usage.txt").read_text(encoding="utf-8").splitlines():
        if not line.startswith("USES "):
            continue
        head, _, rest = line[len("USES "):].partition(" : ")
        m = head[len("Obelisk."):]
        uses[m] = sorted(x[len("Obelisk."):] for x in rest.split())
    missing = sorted(set(audit) - set(uses))
    lines = ["# Which modules each module actually uses (tracker #222)", "",
             "Agent-written 2026-11-14 (alpha-trion). From `audit/usage.txt`, the output of `audit/Usage.lean` (a read-only "
             "scan of the compiled environment: every Obelisk declaration a module's declarations depend on, through types "
             "and proof terms; shared auxiliary proofs not attributed by name). 'Imported, not used' are modules in the "
             "import closure whose declarations the module never uses. Limits (review-222 note 11): the scan sees term-level use "
             "only, the types and values of definitions, theorems and opaques; notation, macros, tactics and attributes declared "
             "in another module are not seen. 'Uses no declaration' means term-level use.", ""]
    if missing:
        lines += [f"Modules absent from the scan: {', '.join(missing)}", ""]
    lines += ["## Uses of history-group modules by modules of other groups", "",
              "| module (group) | history modules whose declarations it uses |", "|---|---|"]
    hist_rows = 0
    for m in sorted(uses):
        h = [u for u in uses[m] if group.get(u) == "history"]
        if group.get(m) != "history" and h:
            lines.append(f"| {m} ({group.get(m)}) | {', '.join(h)} |")
            hist_rows += 1
    if not hist_rows:
        lines.append("| (none) | |")
    lines += ["", "## Every module", "", "| module | group | uses | imported, not used (count) |", "|---|---|---|---|"]
    for m in sorted(uses):
        unused = sorted(set(audit[m]["closure"]) - set(uses[m]))
        lines.append(f"| {m} | {group.get(m)} | {', '.join(uses[m]) or '-'} | {len(unused)} |")
    (HERE.parent / "usage.md").write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"{len(uses)} modules scanned; {hist_rows} non-history modules use a history module")


if __name__ == "__main__":
    {"write": write, "report": report}[sys.argv[1]]()
