#!/bin/bash
set -euo pipefail
obj=$(mktemp -d)
trap 'rm -rf "$obj"' EXIT
source "$(dirname "$0")/env.sh"
names=(BlockDeletion Transvection Motion Cone Invariant Branch Memory LocalPair Answers Reuse Budget)
lean --version
for name in "${names[@]}";do
  dir="$here"
  case "$name" in
  BlockDeletion|Transvection|Motion|Cone) dir="$here/../charge-separation";;
  Invariant) dir="$here/../Otherness-Invariant";;
  Branch|Memory) dir="$here/../Otherness-Propagation";;
  LocalPair|Answers) dir="$here/../Otherness-Departure";;
  esac
  lean -DwarningAsError=true -j2 --root="$dir" -o "$obj/$name.olean" "$dir/$name.lean"
done
{ echo 'import Budget'; awk '/^theorem /{ print "#print axioms Otherness.Reuse."$2 }' "$here"/{Reuse,Budget}.lean; } > "$obj/Audit.lean"
lean -DwarningAsError=true "$obj/Audit.lean" | tee "$obj/audit"
if grep -q sorryAx "$obj/audit"; then exit 1; fi
lean -DwarningAsError=true --run "$here/../Otherness-Foundations-2148/ReplayRepairs.lean" "${names[@]}"
