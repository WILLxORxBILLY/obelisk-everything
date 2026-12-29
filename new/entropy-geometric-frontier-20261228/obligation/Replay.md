# How to verify the obstruction

[Proof](README.md) · [Eight tests](pairs/README.md) · [Branch snapshot before the new commits](heads.txt) · [Source recovery](../history/README.md)

The source base remains 5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d. The [preceding result](https://github.com/WILLxORxBILLY/obelisk-everything/tree/b05ad5b08fddf60347cdea3e920a432e0e3e3f60/new/entropy-geometric-frontier-20261228/persistence) supplies the interruption lemma and the 293 terminal questions. The new arguments are continuations of the research. They make no claim to recover unrecorded December 21 dialogue.

## Replay

Prepare Python 3.12.14 with assertions enabled, Lean 4.36.0 at 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9 and [Mathlib](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842) as in [the parent instructions](../Verification.md#reproduce). Use absolute paths for MATHLIB and WORKDIR. Prepare the [archived evaluator with the v8 stand-in](../native/README.md#reproducing-the-checks) once from the study root with `python3 -I native/replay.py "$WORKDIR/verified"`. The archive dependencies are in the source repository.

Run in this directory with Bash. All nine output comparisons passed here. A local rebuild of the evaluator may have a different executable digest. Compare the decisions and dependency lists as well as the file hashes.

~~~bash
set -eo pipefail
export MATHLIB WORKDIR
bash replay.sh | diff -u lean.log -
for name in closure means paired; do
  python3 -I "$name.py" | diff -u "$name.log" -
done
python3 -I native.py "$WORKDIR/verified" | diff -u native.log -
(cd independent && python3 -I check.py | diff -u check.log -)
(cd predict
 bash replay.sh | diff -u lean.log -
 python3 -I check.py | diff -u check.log -
 python3 -I native.py "$WORKDIR/verified" | diff -u native.log -)
~~~

Rebuild the [24-page report](Obligation.pdf) with `python3 -B render.py` using the parent study's Pandoc, XeLaTeX, fonts and TikZ. It includes the full eight-test proof and links to the supporting constructions on the task branch.

## Lean coverage

The [main replay](lean.log) and [period replay](predict/lean.log) contain 26 distinct dependency reports. Both demand zero warnings, turn off both forms of automatic implicit arguments and print the input digests. The reported axiom sets are subsets of propext, Classical.choice and Quot.sound. These files contain no proof placeholders or new axioms.

| File | What Lean proves |
|---|---|
| [Future](Future.lean) | The response row updates, the criterion for self-update, minimality, coset form given transport, and separation by one exceptional point. |
| [Blind](Blind.lean) | Induction through mixed commands and the sharp counting inequality under full support. |
| [Mask](predict/Mask.lean) | Reconstructing a doubled mask by OR, matching one deletion under rotation, and the period arithmetic. |
| [Bound](Bound.lean) | A norm bound on algebraic integers, the root-of-unity alternative and its sixth-power consequence. |
| [Split](Split.lean) | The scalar diagonal calculation, elimination for two phases and the six-shift bound. Additional quartet and rectangle identities provide independent checks. |
| [Pair](Pair.lean) | The off-diagonal identity, exceptional multiplicity inequality, binary rectangle, positive part and the capacity of a slice given a common split. |
| [Directions](Directions.lean) | Greedy construction of three generators and the 127 lower bound, given the forbidden subset sum condition from the written eight-test theorem. |

The [eight-test proof](pairs/README.md) is a written theorem. Its Gram matrix alignment, Fourier decomposition, prime-power argument and reduction from the experiment are not formalized end to end. The [fifteen-test proof](README.md#why-a-rotation-forces-a-planar-constraint) has independent arithmetic checks. Neither proof extrapolates from enumerated periods.

## Exact controller checks

| Program and evidence | Scope |
|---|---|
| [Paired controllers](paired.py) · [log](paired.log) | All 2,709,504 projected addresses and 5,419,008 ticks for the reference and two variants. Checks the one-entry edit, the extreme counts and the comparison projection. Initial translations cover other ranks by the written proof. |
| [Mean tests](means.py) · [log](means.log) | Integer deviations for all 293 deleted equations and the common quota. The written construction realizes the cycles. No claim to iterate through that large table. |
| [Cyclic tests](independent/check.py) · [log](independent/check.log) | All 85,849 controller and question pairs using the [layer reduction](independent/README.md). The program checks the compressed constraints, including the 293 isolated failures. |
| [Optimal memory](predict/check.py) · [log](predict/check.log) | Periods and report counts for all 293 masks on the 572-actor ring and the eleven-pass example. The universal bound uses a [written argument](predict/README.md#universal-bound-for-tree-certificates). |
| [XOR](closure.py) · [log](closure.log) | Translation orbits, the four-label construction, the changing two-pulse gap and all 511 directions on the 512-layer clock. The general impossibility proof works for arbitrary finite clocks. |

## Native checks and qualification

[Triangle.obl](predict/Triangle.obl) uses native turns and the reuse and compile judgments on three states. [Gaps.obl](Gaps.obl) checks a finite table for the relative separation of two pulses. The derivation of the table from a long return is mathematical, outside the evaluator.

The [triangle runner](predict/native.py) and [gap runner](native.py) checked 11 judgments each. Each then reversed just one judgment per control and required that exact index alone to fail. All 22 controls behaved as intended. Both raw certificate runs exited 2 on the absent StandardComplexity module. Lean checked temporary copies with only the unused import removed, exiting 0. Both [triangle output](predict/native.log) and [gap output](native.log) include hashes and the printed dependencies. The archive was left intact.
