# Replaying the response and entropy study

[Reading copy](Reduction.pdf) · [Proofs](README.md) · [Source decisions](Sources.md) · [Branch snapshot](heads.txt)

This continues the [participation revision](https://github.com/WILLxORxBILLY/obelisk-everything/tree/cb8b6d65017a9449fc60f19ee7991a8a60997788/new/entropy-geometric-frontier-20261228) on the dedicated research branch. The archival base stays at 5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d. The [recovery index](../history/README.md), [atlas](../atlas/Obelisk-atlas.pdf) and [original report](../Report.pdf) give the historical evidence and geometric conventions. The following tests concern the new study alone.

## Proof status

* [Probe](Probe.lean) checks linearity, concatenation, the charge identity, the zero-charge image condition for invisibility, transposition and the comparison criterion given separating columns. [Character](Character.lean) proves the passage from matching products of pair signs to all required moments of the kernel size. The row hypothesis says either every sign is one or a permutation reverses them all. For an alternating form subtract the reference form, then translate the second argument by a vector detected by the nonzero row. [Bound](Bound.lean) checks polynomial positivity on the stated support and the atom comparison given the moments, central value and witness hypotheses. [Log](lean.log).
* [All words](form/README.md#4-formal-status) constructs the ordered presentation by induction, proves the exact firing counts over every displacement, identifies the common radical and proves descent. [Cost](cost/README.md) checks the local sweep algebra and inequalities used for the boundary and decision arguments. The [form log](form/lean.log), [cost log](cost/lean.log) and root log contain 43 dependency reports in all. These are local Lean checks without placeholders, native decision oracles or new foundational axioms.
* The complete theorems use **written proofs**. These include attainability of the hidden space, the linear recoding classification by shears, the [length and parity classification](length/README.md), the schedule and optimality arguments, the character and rank criterion, field constructions, entropy bounds, disk and sign results, and the affine and fixed-parity classification. The [source note](Sources.md) reviews the connected positive-closure input and separates the additional classification used in the optional old-table count. No fresh compilation of the other research branch is claimed.
* The population results concern laws on distinct total responses in a fixed single-probe fibre. A batch acts on one realization. Replacing that common realization by a fresh draw for each pair would change the experiment. The report identifies limits of observation and feasible distributions, without postulating a law of visitation.

## Independent finite checks

* [Direct turns](examples.py) use the enlarged comparison table on all targets for the 16 single columns and 256 ordered pairs with mutually silent probes on the four-name star. They also test the lifted full-set wedge and the seven-name odd relation. [Output](examples.log).
* [Breadth-first search](classes.py) computes responses and both forgetful maps on the 30 connected unlabelled shapes on two through five positions and on the six-position star. [Output](classes.log). [Star checks](star.py) regenerate the native source, test all 105 independent direction pairs and check the six-bit readings against the evaluator. [Output](star.log).
* [Exact rank and entropy checks](entropy.py) enumerate all alternating forms through dimension seven, compute the witness spectra and moment bounds and check difference ranks, with additional dimension-eight difference tests. [Output](entropy.log). [Disk](disk.py) enumerates the equality supports and checks the two-point obstruction. [Output](disk.log). [Affine](affine.py) checks all rank-four promises and all 65,536 deterministic tables in the normal coordinates, verifies full affine span of all 64 entropy minimizers and checks the sign changes of coordinates. [Output](affine.log).
* The other lanes have separate tests for the [form](form/check.log), [length](length/check.log), [window costs](cost/check.log) and [sweep](cost/sweep.log). Tests include 6,099 length states and 69,904 words in the sweep control. Finite checks supplement the general proofs. The drawings and rounded entropy values illustrate the exact formulas.

## Native judgments

[Runner](native.py) · [Log](native.log) · [Archived evaluator setup](../native/README.md#reproducing-the-checks)

[Single](Single.obl), [Pair](Pair.obl) and [Star](Star.obl) passed 5, 11 and 8 judgments respectively with the documented v8 stand-in. For each judgment the runner swaps prove and refute in isolation and verifies that precisely this index fails. All 24 negative controls succeeded. The star test also compares all 48 individual readbacks with the predicted values. The source fixtures do not themselves quantify over all extensions.

All three unmodified certificate attempts exited 2 at the missing StandardComplexity module. For each generated file Lean accepted a temporary copy with only that unused import removed. The runner checks the dependencies of the generated proofs. No proof lines or archival files were changed. Raw certification remains blocked.

## Replay

Use the [setup guide](../Verification.md#reproduce) with absolute MATHLIB and WORKDIR paths and the prepared [Mathlib revision](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842). The run used Python 3.12.14 and Lean 4.36.0 at 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9. From the parent study run `python3 -I native/replay.py "$WORKDIR/verified"` once to prepare the evaluator. Then run these Bash commands from this directory. All fourteen comparisons matched in this checkout. Binary hashes may differ across builds.

~~~bash
set -eo pipefail
export MATHLIB WORKDIR
bash replay.sh | diff -u lean.log -
for file in classes examples entropy disk star affine; do
    python3 -I "$file.py" | diff -u "$file.log" -
done
python3 -I native.py "$WORKDIR/verified" | diff -u native.log -
for lane in form cost; do
    (cd "$lane" && bash replay.sh | diff -u lean.log -)
done
for lane in form cost length; do
    (cd "$lane" && python3 -I check.py | diff -u check.log -)
done
python3 -I cost/sweep.py | diff -u cost/sweep.log -
~~~

For the reading copy run `python3 -B render.py` with Pandoc, XeLaTeX, TikZ, Liberation Serif and Sans, and DejaVu Sans Mono. The final figure gives a lower bound on extra entropy in bits. Only its endpoint at unit bias is claimed sharp for positive sign product.
