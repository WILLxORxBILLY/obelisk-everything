#!/bin/sh
# tracker #225. Read-only compile of this run's Lean modules against the MAIN CHECKOUT's prebuilt
# Mathlib and Obelisk libraries. It runs plain `lean` (never `lake`), so nothing is written into
# any checkout; every output goes to the scratch directory given as the first argument.
#
# Usage:  sh leanc.sh <scratch-dir> [module ...]
#   default modules: StokesCone FoldClosure
#
# What it does:
#   1. copies Geometry.olean from the main checkout's build into <scratch-dir>/Obelisk/ (the
#      module search takes the first path entry that has an `Obelisk` folder, so every Obelisk
#      module a new file imports has to sit in one folder);
#   2. compiles Obelisk/ConeStateSpace.lean to an .olean there (it is outside the build root and
#      has no built .olean), unless one is already present;
#   3. compiles each requested module of THIS worktree, writing <module>.olean and <module>.log
#      (the log holds every `#print axioms` line), and prints a one-line verdict for each;
#   4. runs the module's axiom report check/<module>Axioms.lean when there is one (log in
#      <module>Axioms.log) and prints a verdict for it too.
#
# Override the main checkout's Lean folder with OBELISK_LEAN=/path/to/theory/proofs/lean.
set -u
SC="${1:?usage: sh leanc.sh <scratch-dir> [module ...]}"; shift
[ "$#" -gt 0 ] || set -- StokesCone FoldClosure
HERE="$(cd "$(dirname "$0")" && pwd)"
WT="$(cd "$HERE/../../.." && pwd)"                       # this worktree's root
SRC="$WT/theory/proofs/lean/Obelisk"
L="${OBELISK_LEAN:-/Users/will/Developer/obelisk/theory/proofs/lean}"
LEAN="$HOME/.elan/bin/lean"
TOOLCHAIN="+$(cat "$WT/theory/proofs/lean/lean-toolchain")"
mkdir -p "$SC/Obelisk" || exit 2
cmp -s "$SRC/Geometry.lean" "$L/Obelisk/Geometry.lean" || {
  echo "leanc: Geometry.lean differs from the main checkout's; its prebuilt .olean cannot be used" >&2; exit 2; }
cp "$L/.lake/build/lib/lean/Obelisk/Geometry.olean" "$SC/Obelisk/" || exit 2
LP="$SC"
for d in "$L"/.lake/packages/*/.lake/build/lib/lean; do LP="$LP:$d"; done
export LEAN_PATH="$LP"
compile() {  # $1 = module name
  "$LEAN" "$TOOLCHAIN" -o "$SC/Obelisk/$1.olean" "$SRC/$1.lean" > "$SC/$1.log" 2>&1
  rc=$?
  ax=$(grep -c "depends on axioms\|does not depend on any axioms" "$SC/$1.log")
  bad=$(grep "depends on axioms" "$SC/$1.log" | grep -v "depends on axioms: \[propext, Classical.choice, Quot.sound\]" \
        | grep -v "depends on axioms: \[propext, Quot.sound\]" | grep -v "depends on axioms: \[propext\]" \
        | grep -v "depends on axioms: \[Quot.sound\]" | grep -v "depends on axioms: \[propext, Classical.choice\]" \
        | grep -v "depends on axioms: \[Classical.choice, Quot.sound\]" | grep -v "depends on axioms: \[Classical.choice\]" | wc -l | tr -d ' ')
  err=$(grep -c "error" "$SC/$1.log")
  warn=$(grep -c "warning" "$SC/$1.log")
  srry=$(grep -c "sorry\|admit\|native_decide" "$SRC/$1.lean")
  echo "leanc: $1: exit $rc, errors $err, warnings $warn, axiom reports $ax, non-standard axiom reports $bad, sorry/admit/native_decide words in source $srry"
  return $rc
}
report() {  # $1 = module name; runs check/<module>Axioms.lean against the .olean just written
  R="$WT/theory/proofs/lean/check/$1Axioms.lean"
  [ -f "$R" ] || return 0
  "$LEAN" "$TOOLCHAIN" "$R" > "$SC/$1Axioms.log" 2>&1
  rc=$?
  n=$(grep -c "depends on axioms\|does not depend on any axioms" "$SC/$1Axioms.log")
  want=$(grep -c "^#print axioms " "$R")
  bad=$(grep "depends on axioms" "$SC/$1Axioms.log" | grep -c "sorryAx\|Lean.ofReduceBool\|Lean.trustCompiler")
  other=$(grep "depends on axioms" "$SC/$1Axioms.log" | sed -e 's/.*depends on axioms: \[//' -e 's/\]$//' | tr ',' '\n' | sed 's/^ *//' | grep -Ev '^(propext|Classical\.choice|Quot\.sound)$' | sort -u | tr '\n' ' ')
  echo "leanc: $1Axioms: exit $rc, axiom reports $n of $want asked, sorryAx or compiler-trust reports $bad, axioms other than the three standard ones: ${other:-none}"
  [ "$rc" -eq 0 ] && [ "$n" -eq "$want" ] && [ -z "$other" ]
}
if [ ! -f "$SC/Obelisk/ConeStateSpace.olean" ]; then compile ConeStateSpace || exit 1; fi
status=0
for m in "$@"; do compile "$m" || status=1; report "$m" || status=1; done
exit $status
