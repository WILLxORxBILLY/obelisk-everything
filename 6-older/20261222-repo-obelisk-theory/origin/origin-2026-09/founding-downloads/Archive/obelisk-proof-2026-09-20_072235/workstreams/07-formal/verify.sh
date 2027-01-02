#!/bin/bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
LEAN="$ROOT/toolchain/lean-4.34.0-darwin_aarch64/bin/lean"
SRC="$ROOT/src/ObeliskCore.lean"

"$LEAN" --version
python3 - "$SRC" <<'PY'
import pathlib, re, sys
p = pathlib.Path(sys.argv[1])
s = p.read_text(encoding="utf-8")
for label, pattern in {
    "incomplete proof marker": r"\b(sorry|admit)\b",
    "custom axiom declaration": r"(?m)^\s*axiom\b",
}.items():
    if re.search(pattern, s):
        raise SystemExit(f"FORBIDDEN: {label} found in {p}")
print("SOURCE_SCAN=PASS (no sorry/admit or custom axiom declaration)")
PY
"$LEAN" "$SRC"
echo "VERIFY_EXIT=0"
