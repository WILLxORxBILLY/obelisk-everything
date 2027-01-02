#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -f "$work"/{Terms,Identity,Origin}.olean; rmdir "$work"' EXIT
export LEAN_PATH="$work"
lean --version
for m in Terms Identity Origin; do
  lean -j2 -DwarningAsError=true --root=base -o "$work/$m.olean" "base/$m.lean"
done
lean -j2 -DwarningAsError=true Frontier.lean
