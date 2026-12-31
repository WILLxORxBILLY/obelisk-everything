#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
cd "$(dirname "$0")"
if grep -E 'sorry|native_decide|implemented_by|^axiom ' *.lean; then
  exit 1
fi
scratch=$(mktemp -d)
trap 'rm -f "$scratch"/Routing.{olean,olean.private,olean.server,ir,ilean}; rmdir "$scratch"' EXIT
export LEAN_PATH="$scratch"
output=$(
  "${LEAN:-lean}" -DwarningAsError=true -o "$scratch/Routing.olean" Routing.lean || exit 1
  for f in *.lean; do
    if test "$f" = Routing.lean; then continue; fi
    "${LEAN:-lean}" -DwarningAsError=true "$f" || exit 1
  done
)
printf '%s\n' "$output" | diff -u axioms.txt -
printf '%s\n' "$output"
