#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${1:-"$HOME/Developer/obelisk-v6"}"
work=$(mktemp -d)
trap 'python3 -c "import shutil,sys; shutil.rmtree(sys.argv[1])" "$work"' EXIT
export LEAN_PATH="$work:$PWD/.lake/build/lib/lean:$(echo "$PWD"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
git rev-parse HEAD
lean --version
for m in Carry Displacements Progression Generated Gap Prime Free One Derive Axiom Unbounded Partner Quarter \
  Interchange Insertion Replies Boundary Silence CopyScale Orbit Counter CountFromContrast \
  QuotientSize SilenceLaw Descent Returns Recover Profiles \
  Shear Transport Charge Probe Terms Separation Collapse; do
  case "$m" in
    Carry|Displacements|Progression|Generated|Gap) dir="$here/../universal";;
    Prime|Free|One|Derive|Axiom|Unbounded) dir="$here/../axiom";;
    Partner|Quarter) dir="$here/../consequences";;
    Interchange|Insertion|Replies|Boundary|Silence|CopyScale|Orbit|Counter|CountFromContrast) dir="$here/../grouping";;
    QuotientSize|SilenceLaw|Descent|Returns|Recover|Profiles) dir="$here/../frontier";;
    Shear|Transport|Charge|Probe) dir="$here/../continuation";;
    Terms) dir="$here/../../minimum-recovery/recursive-otherness";;
    Separation) dir="$here/../recursive-probe";;
    *) dir="$here";;
  esac
  printf '\nChecking %s\n' "$m"
  lean -j1 -DwarningAsError=true --root="$dir" -o "$work/$m.olean" "$dir/$m.lean" | tee "$work/$m.log"
  if grep -q 'sorryAx' "$work/$m.log"; then exit 1; fi
done
printf '\nLean replay passed.\n'
