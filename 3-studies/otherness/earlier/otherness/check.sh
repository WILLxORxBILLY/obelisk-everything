#!/usr/bin/env bash
# Use the existing Lean installation. Generated object files stay outside the worktrees.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
repo=$(cd "${OBELISK_REPO:-$here/../chatgpt-intake}" && pwd)
tmp=$(mktemp -d "${TMPDIR:-/tmp}/otherness.XXXXXXXX")
trap 'rm -rf -- "$tmp"' EXIT
cd "$repo"
export LEAN_PATH="$tmp:$(lake env printenv LEAN_PATH)"
compile_module() {
  local name="$1" log="$2"
  lean -DwarningAsError=true -R "$here" -o "$tmp/$name.olean" "$here/$name.lean" > "$tmp/$log" 2>&1 || { cat "$tmp/$log"; return 1; }
  if grep -Eq 'sorryAx|native_decide|error:|warning:' "$tmp/$log"; then cat "$tmp/$log"; return 1; fi
  diff -u "$here/$log" "$tmp/$log"
  printf '%s OK\n' "$name"
}
compile_module Otherness core-check.txt
compile_module Rules rules-check.txt
compile_module Exchanges exchanges-check.txt
compile_module Contrast contrast-check.txt
compile_module Forest forest-check.txt
compile_module Admissible admissible-check.txt
compile_module Square square-check.txt
compile_module Ten ten-check.txt
compile_module TenExamples examples-check.txt
compile_module Result result-check.txt
compile_module Fibers fibers-check.txt
python3 "$here/exact.py" > "$tmp/results.json"
diff -u "$here/results.json" "$tmp/results.json"
printf 'Exact enumeration OK\n'
