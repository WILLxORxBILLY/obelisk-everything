#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/.." && pwd)
v6="${V6:-$(cd "$root/../obelisk-v6" && pwd)}"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
cd "$v6"
git rev-parse HEAD
lean --version
export LEAN_PATH="$work:$v6/.lake/build/lib/lean"
for directory in "$v6"/.lake/packages/*/.lake/build/lib/lean; do
    export LEAN_PATH="$LEAN_PATH:$directory"
done
sources=(
  minimum-recovery/recursive-otherness/Terms
  minimum-recovery/four-probes/Four
  minimum-recovery/presence/{Presence,Example}
  minimum-recovery/visibility/Blind
  minimum-recovery/occurrence/{Dependence,Occurrence,Trace,Join,Composition,Witness,Code}
  otherness/{Otherness,Rules,Forest,Admissible}
  forcing/Cohen
  minimum-recovery/perp/Perp
  minimum-recovery/composition/FourRules
  minimum-recovery/realization/{Family,PairViews,Bounds}
  charge-separation/{BlockDeletion,Transvection,Motion,Cone}
  Otherness-Invariant/Invariant
  Otherness-Propagation/{Branch,Memory,Confinement,Controls,Schedule,Native,Link}
  memory-from-composition/Core
  memory-without-readout/Cuts
  codex-composition-audit/Interfaces
)
cmp "$root/minimum-recovery/recursive-otherness/Terms.lean" "$root/memory-from-composition/Terms.lean"
cmp "$root/minimum-recovery/identity/Identity.lean" "$root/memory-from-composition/Identity.lean"
cmp "$root/minimum-recovery/origin/Origin.lean" "$root/memory-from-composition/Origin.lean"
for source in "${sources[@]}"; do
    file="$root/$source.lean"
    name=$(basename "$source")
    printf 'Checking %s\n' "$source"
    if [ -f "$work/$name.olean" ]; then
        printf 'Duplicate module %s\n' "$name" >&2
        exit 1
    fi
    lean -j1 -DwarningAsError=true --root="$(dirname "$file")" \
        -o "$work/$name.olean" "$file" | tee "$work/$name.log"
    if grep -q 'sorryAx' "$work/$name.log"; then exit 1; fi
done
printf 'PASS %s modules in one import environment\n' "${#sources[@]}"
