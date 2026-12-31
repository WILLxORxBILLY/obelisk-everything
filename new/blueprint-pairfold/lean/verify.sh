#!/usr/bin/env bash
# Lean 4.36.0, Lean core only. Run from any working directory.
set -euo pipefail
cd "$(dirname "$0")"
LEAN="${LEAN:-lean}"
"$LEAN" --version | grep -F 'version 4.36.0'
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work"
check() {
  local n="$1" root="$2"
  if ! "$LEAN" -DwarningAsError=true -R "$root" -o "$work/$n.olean" "$root/$n.lean" >"$work/$n.txt" 2>&1; then
    cat "$work/$n.txt" >&2
    return 1
  fi
  cat "$work/$n.txt" >>"$work/verified"
}
check PairFold ../peers
check Walk ../peers
for n in Mass History Lattice Reverse Index Examples; do
  check "$n" .
done
diff -u axioms.txt "$work/verified"
cat "$work/verified"
