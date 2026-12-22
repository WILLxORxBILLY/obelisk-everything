#!/bin/bash
set -euo pipefail
obj=$(mktemp -d)
trap 'rm -rf "$obj"' EXIT
source "$(dirname "$0")/env.sh"
names=(BlockDeletion Transvection Motion Cone Invariant Controls Native Branch Schedule Link Seven Price Attain Memory Confinement)
lean --version
for name in "${names[@]}";do
  dir="$here"
  case "$name" in
  BlockDeletion|Transvection|Motion|Cone) dir="$here/../charge-separation";;
  Invariant) dir="$here/../Otherness-Invariant";;
  esac
  lean -DwarningAsError=true -j2 --root="$dir" -o "$obj/$name.olean" "$dir/$name.lean"
done
{
  echo 'import Link'
  echo "import Confinement"
  echo "import Attain"
  for name in Controls Native Branch Schedule Link Seven Price Attain Memory Confinement; do
    awk '/^namespace Otherness[.]/ {ns=$2} /^theorem / {print "#print axioms "ns"."$2}' "$here/$name.lean"
  done
} > "$obj/Audit.lean"
lean -DwarningAsError=true "$obj/Audit.lean" | tee "$obj/audit"
if grep -q sorryAx "$obj/audit"; then exit 1; fi
echo "New named theorems audited: $(grep -c '^#print' "$obj/Audit.lean")"
lean -DwarningAsError=true --run "$here/../Otherness-Foundations-2148/ReplayRepairs.lean" "${names[@]}"
