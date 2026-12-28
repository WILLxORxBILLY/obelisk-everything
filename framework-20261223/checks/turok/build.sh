#!/usr/bin/env bash
# Rebuild the Turok Lean files with Lean 4.36.0 and Mathlib v4.36.0, in import order.
# Usage: build.sh V6ROOT [LEAN]  (V6ROOT: a Lake project on v4.36.0 with Mathlib built, e.g. the v6 core build;
#        LEAN: the Lean 4.36.0 binary, default `lean` on PATH)
set -u
V6="$1"; LEAN="${2:-lean}"; HERE="$(cd "$(dirname "$0")" && pwd)"; OUT="$(mktemp -d)"
LP=$(cd "$V6" && PATH="$(dirname "$LEAN"):$PATH" lake env printenv LEAN_PATH)
rc=0
for f in GhostParity PushLink OneWay Constraint Resolved Vacuum Complement Tower Rigid Space Matter SignLaw TurnLift Size24 Size16 Maxwell BitMaxwell CarryBound CellCarry SizeInput Hide GhostParityControl; do
  out=$(cd "$HERE" && LEAN_PATH="$OUT:$LP" "$LEAN" -o "$OUT/$f.olean" "$f.lean" 2>&1) || rc=1
  echo "$out" | grep -q "error\|sorryAx" && { echo "FAIL $f"; rc=1; } || echo "ok $f"
done
out=$(cd "$HERE" && "$LEAN" GhostModel.lean 2>&1) || rc=1
echo "$out" | grep -q "error\|sorryAx" && { echo "FAIL GhostModel"; rc=1; } || echo "ok GhostModel"
exit $rc
