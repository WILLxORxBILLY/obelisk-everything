#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
here="$PWD"
export LEAN_SYSROOT="${B03A_TOOLCHAIN:-/Users/will/.elan/toolchains/leanprover--lean4---v4.36.0}"
export PATH="$LEAN_SYSROOT/bin:$PATH"
base="${B03A_CACHE:-/Users/will/Developer/obelisk-v7/.lake}"
work="$(mktemp -d "$here/.replay.XXXXXX")"
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work:$base/build/lib/lean"
for dep in "$base"/packages/*/.lake/build/lib/lean; do export LEAN_PATH="$LEAN_PATH:$dep"; done
export LEAN_NUM_THREADS=1
mkdir -p "$work/Product" "$work/Flags"
lean --version
modules=()
build() {
  local source="$1" name="${2:-$1}" d=.
  if [[ "$source" == Gauge/* ]]; then d=Gauge; source="${source#Gauge/}"; name="$source"; fi
  if grep -nE '(^|[[:space:]])(axiom|unsafe|sorry|admit|native_decide|implemented_by)([[:space:]]|$)' "$d/$source.lean"; then exit 1; fi
  echo "compile $d/$source.lean"
  ( cd "$d"; lean -j1 -o "$work/$name.olean" "$source.lean" )
  modules+=("${name//\//.}")
}
for i in Product/Tensor Product/Quotient Product/Marked Sparse Product/Rows Product/RowSpan Product/Normalize Product/Helpers Product/Interval Flags/Flags Rates Main Product/IntervalGrowth Product/Physical Polynomial Numeric Flags/Exponent Gauge/Gauge Gauge/Routing Gauge/Incidence Gauge/Coordinates Gauge/SparseFix Gauge/Inputs Gauge/Result; do build "$i"; done
lean -j1 Product/Audit.lean
lean -j1 Product/IntervalAudit.lean
( cd Gauge; lean -j1 CoordCheck.lean )
( cd Flags; export LEAN_PATH="$work/Flags:$LEAN_PATH"; lean -j1 Axioms.lean; lean -j1 ExponentAxioms.lean )
echo "compiled ${#modules[@]} modules"
leanchecker -v Result
bash replay-export.sh "$work/result.ndjson"
python3 -B Flags/tripod_check.py
echo "PASS"
