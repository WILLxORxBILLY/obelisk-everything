# Verification of the operational necessity study

[Reading copy](Necessity.pdf) · [Main proofs](README.md) · [Original setup](../Verification.md#reproduce) · [Snapshot of branch heads](heads.txt)

The study builds on the [previous revision](https://github.com/WILLxORxBILLY/obelisk-everything/tree/0b2c9cb153dd77b75d4d37477cf5d51d3a27865c/new/entropy-geometric-frontier-20261228/obligation) of this branch. The designated source base remains 5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d. The [audit](sources/README.md) uses the new branch heads as sources, with no assumption that their separate computations replay here.

## Replay

Use the [parent guide](../Verification.md#reproduce) with absolute MATHLIB and WORKDIR paths, Python 3.12.14, Lean 4.36.0 at 611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9 and [this Mathlib revision](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842). To prepare the archived evaluator using the [v8 stand-in](../native/README.md#reproducing-the-checks) run `python3 -I native/replay.py "$WORKDIR/verified"` once from the parent study root.

Then run the following with Bash from this directory. The twelve output comparisons matched here. The evaluator binary digest can change on a different build. Compare judgment outcomes and dependency reports as well as the hashes.

~~~bash
set -eo pipefail
export MATHLIB WORKDIR
bash replay.sh | diff -u lean.log -
for name in tours finite sensors; do
    python3 -I "$name.py" | diff -u "$name.log" -
done
python3 -I native.py "$WORKDIR/verified" | diff -u native.log -
python3 -I wires.py "$WORKDIR/verified" | diff -u wires.log -
for lane in sources physical robust; do
  (cd "$lane"
   if [[ "$lane" == sources ]]; then bash check.sh | diff -u lean.log -
   else bash replay.sh | diff -u lean.log -
   fi
   python3 -I check.py | diff -u check.log -)
done
~~~

Use `python3 -B render.py` for the 21-page report with the parent's Pandoc, XeLaTeX and fonts plus TikZ. It links to the supporting proofs and programs in the repository. The study-only ZIP omits archived source dependencies.

## Kernel checks

There are **40 new named Lean dependency reports** across the four replays, excluding imported results. Warnings are errors on the new files, both forms of automatic implicit arguments are disabled and the new proofs have no placeholders, axioms introduced here or native decision shortcuts. Reported dependencies are subsets of propext, Classical.choice and Quot.sound.

| Files | New reports | Directly checked |
|---|---:|---|
| [Audit](Audit.lean) | 2 | Necessary and sufficient sampling of all nonsingleton fibres for a hidden Boolean claim, and simultaneous attainment by summing lower bounds. |
| [Live](Live.lean) | 6 | Rooted path sums, equivalence with a potential, a witness from a failed edge, capacity after reserving a walk and a repeated-vertex obstruction. |
| [Clock](Clock.lean) | 4 | Eventual periodicity in a finite monoid and transfer of a cut in either direction. |
| [Sense](Sense.lean) | 7 | Walsh cancellation and inversion for the specified character table, translation, diagonalization and the equivalence of the translated kernel conditions. |
| [Detector](robust/Detector.lean) | 6 | Permutation count, saturation, arbitrary decoder bound and attainment under replication. |
| [Physical](physical/Physical.lean) | 4 | Predecessor and block capacity for a blind reversible controller, thresholds and peak count. |
| [Dual](sources/Dual.lean), [Cancel](sources/Cancel.lean) | 11 | Nine results on the archived score including the gap and endpoints, and two on cancellation of prefixes. |

[Main log](lean.log) · [Detector log](robust/lean.log) · [Physical log](physical/lean.log) · [Source log](sources/lean.log). The last two also include dependency reports from the earlier policy proof and unchanged archived sources. These are excluded from the count above.

The complete proofs are written arguments. In particular, Lean checks the algebraic kernel criterion, while the construction of the rational perturbation, controller realization, gate lower bound and the full passage from operational protection to that criterion are on paper. The graph proof uses written automaton compilation, feasibility and traversal arguments in addition to the formal path lemmas.

## Exact controls and limits

* [Controllers](tours.py) · [log](tours.log). Check all blocks of three packet returns, aggregate slot totals, distinguished lengths, crossing and the small table's 256 binary tests. This is a block computation. It does not replay 97,542,144 tick instructions individually.
* [Sensor](sensors.py) · [log](sensors.log). Compute all integer Walsh spectra for 0 through 9 remaining coordinates, verify squared norms and inversion, and check the missing mode and the 294-symbol construction. The reported ranks follow by adding the independent profile rows at each frequency. No search over gate circuits is used as a lower bound.
* [Graph procedure](finite.py) · [log](finite.log). Input is the finite graph after compilation, with start and reset represented by a common root. It may bundle fixed paths into one edge. The code prunes by reachability and exact rational feasibility. It outputs the obstruction when one exists. It does not construct the packet-sized automaton. The small examples include all 300 pairs from a list of 25 menus of one trip each. The independent bounded check tries up to seven copies of each trip, without treating that cutoff as a general theorem.
* [Robustness](robust/README.md), [physical inspection](physical/README.md), [prediction](sources/README.md) document their exact arithmetic, full tick or window checks, archived dependencies and limitations separately.

### Why the small feasibility routine is exact

A nonnegative circulation decomposes into nonnegative multiples of simple circuits, by subtracting a circuit through positive edges until the support shrinks. Write the projected name differences of the circuits as columns. A nonnegative dependence among columns decomposes into positive dependences on minimal supports. Indeed subtract a positive multiple of a minimal-support relation until a coefficient vanishes and repeat. On a minimal support the kernel is a line, since an independent direction would let one move to a boundary retaining a nonzero dependence. Hence each minimal support has at most the number of rows plus one columns. The routine enumerates these subsets, uses rational elimination and clears denominators. The sum exposes every edge that can carry positive flow. Iteration is needed because some positive circuits can lose all access to the root.

## Native judgments

The [runner](native.py) accepted all 32 judgments in [Oracle](Oracle.obl), [Rows](Rows.obl) and [Sensor](Sensor.obl), then reversed each one in isolation and checked that only the intended judgment failed. The [wire comparison](wires.py) independently reads all native answers for the 16 truth tables, 12 sample positions and 512 signed inputs. [Output](wires.log).

[Native log](native.log) gives all hashes and dependencies. Each raw certificate attempt exited 2 on the unavailable StandardComplexity import. Lean accepted the temporary copies with only that unused import removed. During development an earlier large all-pairs sensor proof consumed excessive memory and was stopped. The published final fixture checks the XOR identity by force on each value of the parity, alongside the four freedom and two collision checks. The separate wire comparison verifies every evaluated value. No archive was modified. No native check by itself certifies a full controller simulation.
