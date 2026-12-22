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
  Anchors Dihedral FourGates Commutator Shears Conjugate OrbitProgram Channels Matching Words \
  Machine PortLetters ColumnWords Cost FiveReplies Feedback PortCount Rigidity \
  QuotientSize SilenceLaw Descent Returns Recover Profiles CompileReturn Selection; do
  case "$m" in
    Carry|Displacements|Progression|Generated|Gap) dir="$here/../universal";;
    Prime|Free|One|Derive|Axiom|Unbounded) dir="$here/../axiom";;
    Partner|Quarter) dir="$here/../consequences";;
    Interchange|Insertion|Replies|Boundary|Silence|CopyScale|Orbit|Counter|CountFromContrast) dir="$here/../grouping";;
    QuotientSize|SilenceLaw|Descent|Returns|Recover|Profiles|CompileReturn|Selection) dir="$here";;
    *) dir="$here/../transfer";;
  esac
  printf '\nChecking %s\n' "$m"
  lean -j1 -DwarningAsError=true --root="$dir" -o "$work/$m.olean" "$dir/$m.lean" | tee "$work/$m.log"
  if grep -q 'sorryAx' "$work/$m.log"; then exit 1; fi
done
printf '\nSupplementary checks\n'
python3 -B "$here/index_check.py"
python3 -B "$here/mixed.py"
python3 -B "$here/generators.py"
python3 -B "$here/trace.py" --verify
printf '\nClean replay passed.\n'
