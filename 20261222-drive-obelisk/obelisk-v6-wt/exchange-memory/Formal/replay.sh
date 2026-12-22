#!/usr/bin/env bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${1:-$HOME/Developer/obelisk-v6}"
work=$(mktemp -d)
trap 'python3 -c "import shutil,sys; shutil.rmtree(sys.argv[1])" "$work"' EXIT
printf "Dependency checkout "
git rev-parse HEAD
lake env lean --version
cd "$here"
shasum -a 256 Backup.lean
cd - >/dev/null
lake env lean -j1 -DwarningAsError=true --root="$here" -o "$work/Backup.olean" "$here/Backup.lean" | tee "$work/axioms.log"
if grep -q 'sorryAx' "$work/axioms.log"; then exit 1; fi
printf "Clean Lean replay passed.\n"
