#!/bin/bash
set -euo pipefail
obj=$(mktemp -d)
trap 'rm -rf "$obj"' EXIT
source "$(dirname "$0")/env.sh"
names=(Turns Horizon Pairing Four Sixteen Linear Period Growth)
lean --version
lean -j2 -DwarningAsError=true --root="$here/../Otherness-Invariant" -o "$obj/Invariant.olean" "$here/../Otherness-Invariant/Invariant.lean"
for name in "${names[@]}"; do
  lean -j2 -DwarningAsError=true --root="$here" -o "$obj/$name.olean" "$here/$name.lean"
done
{
  echo 'import Growth'
  for name in "${names[@]}"; do
    awk '/^theorem /{print "#print axioms Otherness.Turns."$2}' "$here/$name.lean"
  done
} > "$obj/Audit.lean"
lean -DwarningAsError=true "$obj/Audit.lean" | tee "$obj/audit"
if grep -q sorryAx "$obj/audit"; then exit 1; fi
lean -DwarningAsError=true --run "$here/../Otherness-Foundations-2148/ReplayRepairs.lean" Invariant "${names[@]}"
