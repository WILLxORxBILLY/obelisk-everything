#!/bin/bash
set -euo pipefail

ROOT="/Users/founder/exports/obelisk-proof-2026-09-20_072235"
CERT="$ROOT/workstreams/16-semantics-certificate/Certificate.lean"
PROJECT="$ROOT/workstreams/12-real-analysis-certificate/mathlib4"
LAKE="$ROOT/workstreams/07-formal/toolchain/lean-4.34.0-darwin_aarch64/bin/lake"

python3 - "$CERT" <<'PY'
import pathlib
import re
import sys

path = pathlib.Path(sys.argv[1])
text = path.read_text()
for label, pattern in {
    "sorry": r"\bsorry\b",
    "admit": r"\badmit\b",
    "native_decide": r"\bnative_decide\b",
    "custom axiom declaration": r"(?m)^\s*axiom\s+",
}.items():
    if re.search(pattern, text):
        raise SystemExit(f"forbidden construct found: {label}")
print("static soundness scan: PASS (no sorry/admit/native_decide/custom axiom declaration)")
PY

cd "$PROJECT"
"$LAKE" env lean --run "$CERT"
printf '%s\n' "lean executable verifier: PASS"
