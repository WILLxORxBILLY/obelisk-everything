"""Resolve sealed Markdown links through the repository's shared relocation rules.

Used in one batch by check_research.mjs; no model or experiment code is run.
"""
from __future__ import annotations

import json
import os
import sys
from pathlib import Path
from urllib.parse import urlsplit

ROOT = Path(__file__).resolve().parents[2]
REPOSITORY = ROOT.parents[1]


def resolve_targets(requests: list[list[str]]) -> list[list[str]]:
    sys.path.insert(0, str(REPOSITORY))
    from oversight.records.checks.tools.relocation import link_target

    resolved = []
    for name, target in requests:
        document = (ROOT / name).resolve()
        # Match check_docs.py: frozen theory/run text keeps its historical paths.
        if not (document.is_relative_to(ROOT / "theory") or
                document.is_relative_to(REPOSITORY / "oversight/experiments/runs")):
            continue
        parsed = urlsplit(target)
        if not target or parsed.scheme or parsed.netloc or Path(target).is_absolute():
            continue
        destination = link_target(document, target, REPOSITORY)
        if destination is not None:
            resolved.append([name, target, Path(os.path.relpath(destination, ROOT)).as_posix()])
    return resolved


if __name__ == "__main__":
    print(json.dumps(resolve_targets(json.load(sys.stdin))))
