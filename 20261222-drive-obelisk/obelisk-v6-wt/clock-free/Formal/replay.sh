#!/usr/bin/env bash
set -euo pipefail
src=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "${1:-$HOME/Developer/obelisk-v6}"
printf 'Dependency checkout '
git rev-parse HEAD
lean --version
export LEAN_PATH="$work:$(lake env printenv LEAN_PATH)"
for name in Support Circle; do
  cp "$src/$name.lean" "$work/"
  (cd "$work" && shasum -a 256 "$name.lean")
  lean -j1 -DwarningAsError=true --root="$work" -o "$work/$name.olean" "$work/$name.lean" | tee "$work/$name.log"
  if grep -Eq 'sorryAx|Lean.ofReduceBool|Lean.trustCompiler' "$work/$name.log"; then exit 1; fi
done
printf 'Clean Lean replay passed.\n'
