"""tracker #223, after review-223 finding 6: write theory/history/CARRIERS-superseded-20261114.md, the exact old
passages that TC-045 replaced in the companion documents, taken from the round-1 edit scripts (whose old texts are
the documents at main 5cbe6e17, each found exactly once) and from ONTOLOGY-json-changes.txt (old JSON values)."""
import re
import runpy
from pathlib import Path

TOOLS = Path(__file__).parent
RUN = TOOLS.parent
OUT = Path("theory/history/CARRIERS-superseded-20261114.md")
DOCS = [
    ("theory/THEORY.md", "edits_theory.py"),
    ("theory/formalization/SIGNATURE.md", "edits_signature.py"),
    ("theory/formalization/SYNTAX.md", "edits_syntax.py"),
    ("theory/formalization/RULES.md", "edits_rules.py"),
    ("theory/formalization/ONTOLOGY.md", "edits_ontology_md.py"),
    ("theory/formalization/GAPS.md", "edits_gaps.py"),
    ("theory/formalization/LEAN.md", "edits_lean.py"),
    ("theory/current.md", "edits_current.py"),
    ("theory/decisions.md", "edits_decisions.py"),
]


def fence(text: str) -> str:
    ticks = "````" if "```" in text else "```"
    return f"{ticks}text\n{text}\n{ticks}\n"


parts = [
    "# The companion documents' superseded passages, 2026-11-14 (TC-045)\n\n",
    "Agent-written (alpha-trion, for the head session `b7231f99`; tracker #223, after review-223 finding 6). "
    "This file keeps, word for word, every passage of the companion documents that "
    "[TC-045](../changes/TC-045-carriers-restate-the-approved-text.md) replaced on 2026-11-14, in the manner of "
    "[CURRENT-POSITION-superseded.md](CURRENT-POSITION-superseded.md) (TC-029). It is history, not theory, and it is "
    "not one of the State Law guard's carriers: formulas below are kept as they were written, including ones that "
    "differ from the approved text. Each passage is the text as it stood at `main` `5cbe6e17`; the ruling that "
    "ended or reworded it is named in the per-document table of "
    "`records/runs/20261114-carrier-reconciliation/` under the same number. Some passages are partly kept in place "
    "as well (where an edit only added words after them). Passages are in code blocks, so links in them are not "
    "followed.\n\n",
]
for path, script in DOCS:
    edits = runpy.run_path(str(TOOLS / script))["EDITS"]
    parts.append(f"## {path}\n\n")
    for i, (old, _new) in enumerate(edits, 1):
        parts.append(f"**{Path(script).stem.replace('edits_', '')} {i}.** Ended or reworded 2026-11-14 by TC-045.\n\n")
        parts.append(fence(old.rstrip("\n")) + "\n")

parts.append("## theory/formalization/ONTOLOGY.json\n\nThe old value of each field TC-045 changed, from "
             "`records/runs/20261114-carrier-reconciliation/ONTOLOGY-json-changes.txt` (the first pass; the second "
             "pass, after review, changed fields the first had already rewritten, and their old values are in "
             "`ONTOLOGY-json-changes-r2.txt`).\n\n")
log = (RUN / "ONTOLOGY-json-changes.txt").read_text(encoding="utf-8").splitlines()
for i in range(0, len(log) - 2, 3):
    label, old = log[i], log[i + 1]
    parts.append(f"**{label}.**\n\n" + fence(re.sub(r"^  OLD: ", "", old)) + "\n")

OUT.write_text("".join(parts), encoding="utf-8")
print(OUT, sum(1 for p in parts if p.startswith("**")), "passages")
