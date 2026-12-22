#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
work=$(mktemp -d)
trap 'python3 -c "import shutil,sys; shutil.rmtree(sys.argv[1])" "$work"' EXIT
modules=(Backup Persistent Precision FirstReading Three)
for m in "${modules[@]}"; do cp "$here/$m.lean" "$work/$m.lean"; done
cd "${1:-$HOME/Developer/obelisk-v6}"
printf "Dependency checkout "
git rev-parse HEAD
lean --version
export LEAN_PATH="$work:$(lake env printenv LEAN_PATH)"
for m in "${modules[@]}"; do
  (cd "$work"; shasum -a 256 "$m.lean")
  lean -j1 -DwarningAsError=true --root="$work" -o "$work/$m.olean" "$work/$m.lean" | tee "$work/$m.log"
  if grep -Eq 'sorryAx|Lean.ofReduceBool|Lean.trustCompiler' "$work/$m.log"; then exit 1; fi
done
printf "Clean Lean replay passed.\n"
