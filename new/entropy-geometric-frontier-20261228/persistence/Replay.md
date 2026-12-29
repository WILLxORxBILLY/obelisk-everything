# Verification of cyclic preservation

[The theorem](README.md) · [Source snapshot](heads.txt) · [Base and prerequisites](../Verification.md#reproduce)

The designated source base remains 5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d. Links to other lines of work in the chapter are pinned separately. No artifact from another session is necessary.

## Reproduce

Use Python 3.12.14 with assertions, Lean 4.36.0 and the [pinned Mathlib](https://github.com/leanprover-community/mathlib4/tree/fc4f59e577feb1a4956671bc04ac18aaaf8cd842) prepared as in the parent guide. Keep the absolute paths of the exported MATHLIB and WORKDIR. To prepare the archived evaluator with the v8 stand-in, run the parent study's native/replay.py once from the study root with the single argument "$WORKDIR/verified". The [earlier qualification](../native/README.md) applies. Run these commands in the persistence directory with Bash.

~~~bash
set -eo pipefail
export MATHLIB WORKDIR
bash replay.sh | diff -u lean.log -
for dir in phase ports metric; do
  (cd "$dir"
   bash replay.sh | diff -u lean.log -
   python3 -I check.py | diff -u check.log -)
done
(cd ports && python3 -I gap.py | diff -u gap.log -)
for script in contact circulation witness window; do
  python3 -I "$script.py" | diff -u "$script.log" -
done
python3 -I native.py "$WORKDIR/verified" | diff -u native.log -
~~~

Use Python with bytecode disabled to run render.py for the linked [reading copy](Persistence.pdf), with the same Pandoc, XeLaTeX and fonts as the parent study and TikZ installed. The PDF links within the study use the task branch. The downloaded ZIP includes the study files. Archived dependencies are in the source repository at the specified pins.

## Proof boundaries

There are 26 distinct dependency reports in the Lean source files. The five phase checks appear in two logs because [Restore](Restore.lean) imports [Phase](phase/Phase.lean). The [main](lean.log), [phase](phase/lean.log), [metric](metric/lean.log) and [ports](ports/lean.log) replays all use warnings as errors and disable both kinds of automatic implicit arguments. Printed axiom sets are subsets of propext, Classical.choice and Quot.sound.

| Source | Checked statement or experiment |
|---|---|
| [Moving](Moving.lean) | Absorption of a class touching two visible names given the idle and boundary-edge properties. |
| [Restore](Restore.lean) | Counting on a report class using permutation prefixes, transitivity and a report-determined score. Translation of a singleton test. |
| [Scale](Scale.lean) | Triangular time flips give uniform counts on a finite domain. Incompatible flip and hold multiples. Capacity of disjoint nonempty marks. |
| [Contact](Contact.lean) | Mixed difference identity with the three vanishing terms as hypotheses, singleton edge extraction, repeated-phase bound, block and numerical bounds. The reduction from actor dynamics to those hypotheses is a written proof. |
| [Contact audit](contact.py) | 441 local triples, 2,160 delayed contrasts in a small single-contact case, and the consecutive-count obstruction in the earlier ring. [Output](contact.log). |
| [Circulation](circulation.py) | Repeated segments, rank words, exact fractions, profile counts, parity periods, a low-bit bias and two separate converse failures. The partial-profile test checks the rank lists and interleaving constraints. [Output](circulation.log). |
| [Full return](witness.py) | Rebuild a selector from occurrence indices, run all 5,419,008 commands, check closure and the signed histogram, verify connected action, compile 293 answer masks and eliminate the reduced count matrix modulo 1,000,003. [Output](witness.log). |
| [Ten-bit prediction](window.py) | Cyclic windows, 131,072 predictor pairs, projected permutation list for the 572-actor construction and the 255-reading counterexample. [Output](window.log). |
| [Orbit](phase/README.md), [defects](metric/README.md), [local service](ports/README.md) | These notes give the scope of their Lean and Python checks separately. In particular the sharp 48-class bound uses finite enumeration. |

The written arguments supply the complete interruption theorem, mask reductions, lower and upper bounds, parity filtration, variation of entropy with phase, optimality and the countermodels. The computer checks support these arguments. No end-to-end Lean formalization of the 9,216 minimum is claimed.

## Native distinction

In [Exposure.obl](Exposure.obl) the first and second quartets are translates of the same two-bit enumeration. The original phase bits are a and b, and c toggles the low bit. The high bit and its next reading determine the original phase, while the translated current pair can leave the next high reading free. The resulting collision occurs at rows 0 and 5. The explicit low-bit supplement resolves it. The perp test is about separating all attained rows. These are local factorization checks. The host proofs handle the cyclic dynamics.

[Replay](native.py) ran the 13 judgments, inverted each judgment separately, and verified that only the reversed judgment failed in each control. The archived evaluator's raw certify step still exits 2 on the missing StandardComplexity module. The script checks a temporary copy with only that unused import removed. The proof terms pass Lean. [Output](native.log) includes file digests, version and dependencies.
