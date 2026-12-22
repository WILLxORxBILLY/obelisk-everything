"""tracker #223, after review-223: append a pointer to the history file and ROUND2.md to each per-document table."""
from pathlib import Path

RUN = Path(__file__).parent.parent
LINE = ("\n**After review-223 (2026-11-14).** The old words above are abridged; every replaced passage, exactly as it "
        "stood at `main` `5cbe6e17`, is in [`theory/history/CARRIERS-superseded-20261114.md`]"
        "(../../../theory/history/CARRIERS-superseded-20261114.md), under this table's numbers. The review's fixes to "
        "this document are listed in [ROUND2.md](ROUND2.md).\n")
for name in ("THEORY.md", "SIGNATURE.md", "SYNTAX.md", "RULES.md", "ONTOLOGY.md", "GAPS.md", "LEAN.md",
             "CURRENT-AND-DECISIONS.md"):
    p = RUN / name
    p.write_text(p.read_text(encoding="utf-8").rstrip("\n") + "\n" + LINE, encoding="utf-8")
    print(p)
