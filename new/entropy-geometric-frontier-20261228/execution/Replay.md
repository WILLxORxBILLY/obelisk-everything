# Checking the return theorem

Use the [parent verification instructions](../Verification.md#reproduce) with Lean 4.36.0, the stated Mathlib checkout and Python 3.12.14. For the native checks first prepare the archived evaluator with its v8 stand-in by running the earlier study's `native/replay.py` in the parent directory, with the single argument `"$WORKDIR/verified"`. Keep the same absolute paths for the work directory and prepared Mathlib. Use Bash from this directory.

```bash
set -eo pipefail
export WORKDIR MATHLIB
bash replay.sh | diff -u lean.log -
(cd controls && bash replay.sh | diff -u lean.log -)
(cd controls && python3 -I check.py | diff -u check.log -)
(cd selector && python3 -I check.py | diff -u check.log -)
(cd sources && python3 -I verify.py | diff -u verify.log -)
for script in ring observe same_menu reuse; do
  python3 -I "$script.py" | diff -u "$script.log" -
done
python3 -I native.py "$WORKDIR/verified" | diff -u native.log -
```

Each command sequence returned zero. The root [log](lean.log) records the version, Mathlib pin, input hashes and printed dependencies. The [other log](controls/lean.log) records the future-class equivalence. The 23 dependency reports use subsets of propext, Classical.choice and Quot.sound. All-size files use no extra axioms or placeholders.

| Proof or experiment | Exact scope |
|---|---|
| [Interrupt](Interrupt.lean) | Suspending the selector and replaying its turns makes the allowed domain a product. Distinct incident actor count and the involution obstruction. |
| [Force](Force.lean) | From one rank target at an address to all ranks, return after two projected laps, 2K bound, bijective at equality, and complete coverage of projected addresses. |
| [Answer](Answer.lean) | Actual counts in the two-lap enumeration, including the terminal bit assuming the formula for the preimage. The reduction to that formula uses the written F15 argument. |
| [Observer](Observer.lean) | Exact dichotomy for a branch on extra information, given the fixed counts and the two families of separating tests. |
| [Predictive](controls/Predictive.lean) | Prefix equivalence under closure and raw separation. Group sizes, preparation threshold, Euler tours and limit arguments are written proofs. |
| [Selector](selector/check.py) | Independent table construction and checked projected cycles with merge, extra slot and split controls. |
| [Ring](ring.py) | Local memory, actor and slot minima. Compressed tour, feedback and omitted target. The program implements the one-hot restriction of the proven pairing, as in the [earlier direct replay](../sweep/challenge.py). |
| [Same menu](same_menu.py) | Equal moving actions after normalization on the same 572 actors. Unique visible marker per projected cycle. Counterexamples at 257 and 512 slots. |
| [Reuse](reuse.py) | Compilation using only the 4,000 distinct actors in the earlier list. The list is used for existence, never as an input to the lower bound. |
| [Observer check](observe.py) | Shift relabeling, exact conditional defect, independence of one bit and gain under selection. |
| [Native](native.py) | [Gate](Gate.obl) and [Mask](Mask.obl) checked and individually reversed. The evaluator certificate's unmodified Lean import fails with exit 2 as in the [earlier diagnostic](../native/README.md#additional-raw-import-attempt-with-the-full-mathlib-cache). Each adapted copy deletes only that unused import. The host enumerates the gate cases over 75,264 addresses and composes eight mask stages plus high XOR over 131,072 inputs. |
| [Source experiment](sources/verify.py) and [finite tests](controls/check.py) | Exhaustive traversal and additional-trial controls, finite group and window counterexamples. These tests check instances of the written results. |

For the PDF use `python3 -B render.py` with the parent's Pandoc and XeLaTeX installation. [Head snapshot](sources/heads.txt) records the cross-read remote branches. Base files are linked at the original pinned SHA in the reading copy. Local study links use the research branch.
