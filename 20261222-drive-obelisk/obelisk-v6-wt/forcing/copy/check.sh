#!/bin/bash
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "${1:-"$HOME/Developer/obelisk-v6"}"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
export LEAN_PATH="$work:$PWD/.lake/build/lib/lean:$(echo "$PWD"/.lake/packages/*/.lake/build/lib/lean | tr ' ' ':')"
git rev-parse HEAD
lean --version
for m in Cohen Carry Displacements Progression Generated Gap Prime Free One Derive Axiom Partner Quarter Frame Odd Axes Squares Comparisons Third Normal Operational Ball Calibration Pooling ComplexForm Reconstruct Sectors Phase Differences Positive Rational Records IncidenceH Lattice Control Sharp Dense Classify Recover Range Integer Balance Copies Equivalence Single ShiftAlgebra Shift Key Count Formal Names Cancellation Partners Collections Interactions Once Local GeneralLocal Transfer Fewest Minimum Floor Repeat Mixed Unary Terms OneInput FrameTest Cover Conserved Inside Defect Parity Upper Whole Factor Optimal Clearing Stable Limit PortProbe Reading Passage ChargeRefinements ThirdCharge NamedCharge ChargeTests ResidueCharge EveryFactor Separate Batches Blind; do
  case "$m" in
    Cohen) dir="$here/.." ;;
    Prime|Free|One|Derive|Axiom|Unbounded) dir="$here/../axiom" ;;
    Carry|Displacements|Progression|Generated|Gap|Root|Recurrence|Universal|Residue) dir="$here/../universal" ;;
    Partner|Quarter) dir="$here/../consequences" ;;
    Frame|Odd|Axes|Squares|Comparisons|Third|Normal|Operational|Ball|Calibration|Pooling|ComplexForm|Reconstruct|Sectors|Phase) dir="$here/../reconstruction" ;;
    Differences|Positive|Rational|Records|IncidenceH|Lattice|Control|Sharp|Dense|Classify|Recover|Range|Integer|Balance|Copies|Equivalence|Single|ShiftAlgebra|Shift|Key|Count|Formal|Names) dir="$here/../reduction" ;;
    Cancellation|Partners|Collections|Interactions|Once|Local|GeneralLocal|Transfer|Fewest|Minimum|Floor|Repeat|Mixed|Unary|Terms|OneInput|FrameTest) dir="$here/../bridges" ;;
    Cover|Conserved|Inside|Defect|Parity|Upper|Whole|Factor|Optimal|Clearing|Stable|Limit|PortProbe|Reading|Passage) dir="$here/../refinement" ;;
    ChargeRefinements) dir="$here/.." ;;
    *) dir="$here" ;;
  esac
  printf '\nChecking %s\n' "$m"
  lean -j2 -DwarningAsError=true --root="$dir" -o "$work/$m.olean" "$dir/$m.lean" | tee "$work/$m.log"
  if grep -q 'sorryAx' "$work/$m.log"; then exit 1; fi
done
printf '\nClean replay passed.\n'
