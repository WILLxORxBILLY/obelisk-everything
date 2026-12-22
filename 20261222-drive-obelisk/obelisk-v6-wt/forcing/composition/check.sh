#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${1:-"$HOME/Developer/obelisk-v6"}"
work=$(mktemp -d)
trap 'python3 -c "import shutil,sys; shutil.rmtree(sys.argv[1])" "$work"' EXIT
export LEAN_PATH="$work:$PWD/.lake/build/lib/lean:$(echo "$PWD"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
git rev-parse HEAD
lean --version
for m in Carry Displacements Progression Generated Gap Prime Free One Derive Axiom Partner Field Closure Tower Slice Crossed Names Local Fiber Exact Preserve Collapse Detector Kernels AffineWord AffineChoices; do
  case "$m" in
    Carry|Displacements|Progression|Generated|Gap) dir="$here/../universal";;
    Prime|Free|One|Derive|Axiom) dir="$here/../axiom";;
    Partner) dir="$here/../consequences";;
    Field|Closure|Tower) dir="$here/../recursion";;
    Slice|Crossed|Names) dir="$here/../duplication";;
    *) dir="$here";;
  esac
  printf '\nChecking %s\n' "$m"
  lean -j1 -DwarningAsError=true --root="$dir" -o "$work/$m.olean" "$dir/$m.lean" | tee "$work/$m.log"
  if grep -q 'sorryAx' "$work/$m.log"; then exit 1; fi
done
printf '\nSupplementary checks\n'
python3 "$here/verify.py"
printf '\nClean replay passed.\n'
