#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
src="$here/../../forcing"
cd "$here/../../../obelisk-v6"
work="$here/build"
mkdir -p "$work"
export LEAN_PATH="$work:$PWD/.lake/build/lib/lean:$(echo "$PWD"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
git rev-parse HEAD
lean --version
check_file() {
  local dir="$1" name="$2"
  echo "Checking $name"
  lean -j2 -DwarningAsError=true --root="$dir" -o "$work/$name.olean" "$dir/$name.lean" | tee "$work/$name.log"
  if grep -q 'sorryAx' "$work/$name.log"; then exit 1; fi
}
if [[ "${1:-}" != local && "${1:-}" != matrix ]]; then
  (cd "$src" && shasum -a 256 -c SHA256SUMS)
  for name in ChargeRefinements Cohen Lift Quantum RecoveryForcing Context Minimal; do
    check_file "$src" "$name"
  done
fi
if [[ "${1:-}" != original ]]; then
  if [[ "${1:-}" != matrix ]]; then check_file "$here" Pooled; fi
  check_file "$here" Calibrated
fi
