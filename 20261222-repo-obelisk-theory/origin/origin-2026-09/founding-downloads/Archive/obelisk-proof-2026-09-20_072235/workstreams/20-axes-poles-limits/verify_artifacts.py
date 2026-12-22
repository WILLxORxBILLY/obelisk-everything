#!/usr/bin/env python3
import json
from pathlib import Path

d = json.loads(Path("exact-checks.json").read_text())
assert d["status"] == "pass" and d["checks"] == 14
telemetry = json.loads(Path("TELEMETRY.json").read_text())
assert telemetry["scope_integrity"]["files_modified_outside_assigned_directory"] is False
assert telemetry["scope_integrity"]["T3_silently_identified"] is False
r = Path("REPORT.md").read_text()
required = [
    "isn't", "ought not", "T3", "L3", "q'", "Semantic potency",
    "Rotational symmetry", "center/perimeter",
    "Uninterpretable or underdetermined", "positive-gap",
]
missing = [x for x in required if x not in r]
assert not missing, missing
assert "T3 = L3" in r
print(json.dumps({
    "report_bytes": len(r.encode()),
    "report_lines": len(r.splitlines()),
    "json_status": d["status"],
    "required_markers": len(required),
    "missing": missing,
}, sort_keys=True))
