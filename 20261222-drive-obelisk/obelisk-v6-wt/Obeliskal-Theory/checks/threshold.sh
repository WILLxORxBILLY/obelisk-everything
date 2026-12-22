#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"/General
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH=$work
lean --version
for m in Definitions Necessary Seeds Threshold Supports;do
  lean -DwarningAsError=true -j1 -o "$work/$m.olean" "$m.lean" >"$work/$m.log" || { cat "$work/$m.log"; exit 1; }
  shasum -a 256 "$m.lean"
done
B=$(lean --print-prefix)
export LEAN_SYSROOT="$B"
date -u
"$B/bin/leanchecker" -v --fresh Supports
date -u
echo PASS
