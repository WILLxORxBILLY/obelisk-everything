"""Read the pinned core-only bridge hypothesis audit, independently of Sat.lean."""

import gzip
import hashlib
import json

from .boundary import Invalid
from .snapshot import ROOT

DIGEST = "0b6101ba933a89022bc14501eafdd431a385b1698c296a4e9874d872e3f188c8"


def audit(data):
    encoded = (ROOT / "_bridge_audit.json.gz").read_bytes()
    if hashlib.sha256(encoded).hexdigest() != DIGEST:
        raise Invalid("Bridge audit integrity check failed.")
    index = json.loads(gzip.decompress(encoded))
    query = data.get("query", "").casefold()
    status = data.get("hypotheses")
    start = data.get("offset", 0)
    matches = []
    for name, (module, outcome) in index["rows"].items():
        if name != data.get("name", name):
            continue
        if status not in (None, outcome) and not (status == "open" and outcome.startswith("open-")):
            continue
        if query in name.casefold() or query in module.casefold():
            matches.append({"name": name, "module": module, "hypotheses": outcome})
    return {
        "commit": index["commit"],
        "source": index["source"],
        "audit": index["audit"],
        "summary": index["summary"],
        "theorems": len(index["rows"]),
        "matches": len(matches),
        "items": matches[start : start + 30],
        "next_offset": start + 30 if start + 30 < len(matches) else None,
        "scope": (
            "Stored core-only SatBridges.lean results for theorem hypotheses. "
            "sat reports a successful bounded satisfiability test. unsat flags impossible hypotheses. "
            "open-prop and open-data are inconclusive. The open filter combines both. "
            "The broader Sat.lean audit runs a separate test. This lookup performs no fresh Lean check."
        ),
    }
