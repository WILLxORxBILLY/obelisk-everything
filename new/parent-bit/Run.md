# Obelisk algorithm record and replay

[Full result](README.md) · [Algorithm, Part 4](../encounter/sources/algorithm-20261223/ALGORITHM.md#L1147) · [Internal template](../encounter/sources/algorithm-20261223/TEMPLATE-internal.md)

Codex, 2026-12-29 UTC. The user asked in this conversation “ok so let's see if the primitives themselves force the parent comparison bit to survive in the action itself and whether that forces execution and selection. follow the math and logic all the way through in .obl without introducing any new rules”. No separate transcript file.

## 0. Grounding

[Source receipts](sources/receipts.json) verify 25 existing inputs at a633699f71fa0ee615bd8b0d62ae6daad56552aa. Use F2 and F4–F8 for positive comparisons and profile arithmetic, [F12](../witness/sources/F12.md) for the formulation, [F13](../witness/sources/F13.md) and [F14](../enactment/sources/F14.md) for trace and equality, F15–F17 for recoverability, F18–F19 for turns and [F20](../witness/sources/F20.md) through F22 for continuation. The [proof](README.md) gives hypotheses for the imported classification and fixed-point results. The determinant-free arguments here use binary linear algebra, row equality and composition. No new operational rule or evaluator change.

## 1. Formulate

| Field | Choice |
|---|---|
| X | OneChain orders silent then positive. Marked and SilentChange order first parents a,b,a+b,d,a+d,b+d,a+b+d, paired with each plus c. AllInputs uses masks 0–15 in basis a,b,c,d with weights 1,2,4,8. Signs uses XI·XX then IJ·IZ. |
| S | Full map as primary record. Separately test the labelled input, intermediate profile, fixed probe, full target profile and signed product. |
| T | B(x,q), or its two-order analogue in Signs. For AllInputs test equality of every output row and compare specified future classes. |
| Constant | No free input 1 required in the profile programs. The positive d reading on c supplies one when needed. |
| Allowed operations | Existing other, compare, change, produce and turn. The optional signed control uses the existing word and enact. The checks use force, covers, derive, reuse and compile. No A1 or A2 premise. |
| C | Profile and Boolean tests as written. Boolean other costs zero and change costs one per distinct node. No change-cost optimum claimed. All finite domains exhausted without Unknown. |
| Repair | Extra binary information alongside T_z, separately before and after z becomes available. |
| Witness order and equality | Lexicographically least ordered pair of case indices with smaller index first. Full map equality is assessed on every input modulo equal rows, with trace equality kept separate. |

## 2. Strip

* Allow a marked parent. The self-read recovers the bit even without an isometry. Isometry is used for its persistence through iterations.
* Require both parents to be actual positive productions, and require the bit to participate. OneChain still collides. Require the bracket itself to equal a positive direct production of the two parents and e is already 1. This removes all silent cases.
* Restrict to a single F18 turn. A silent net displacement is impossible. Remove the span bound on silent pairs and the equivalence proved in Motion still holds, but uniqueness of the two-turn map uses the earlier bound.
* Remove the full mixed domain. If only one parent bit occurs per sum, the single turn suffices. Rank two is an example.
* Demand an executed suffix. The [prefix control](evidence/dispatch/Prefix.obl.txt) already performs the positive births and finishes without any target turn.
* Change F22's interface by exposing the intermediate branch. This distinguishes the paths. Identical final maps alone still agree in every common experiment.

## 3–4. Test and force

| Native source | Judgments | Witnesses and results | Receipts |
|---|---:|---|---|
| [OneChain](OneChain.obl) | 19 | (0,1) has identical sum, endpoint and fixed probe with opposite parent bits. First checkpoint reads 1,0. Each of three target steps reads 1 for both paths. | [JSON](evidence/OneChain.json) · [Lean](evidence/OneChain.lean) |
| [Marked](Marked.obl) | 13 | (0,3) defeats recovery from the sum. Both parent tests read 0 in case 0 and 1 in case 3. Repetition preserves both. | [JSON](evidence/Marked.json) · [Lean](evidence/Marked.lean) |
| [SilentChange](SilentChange.obl) | 15 | (0,3) defeats only testing self-reads. A alone misses (0,3) and B alone misses (1,3), referring to the two fixed target probes a,b. Their combined movement detector is 1,1,1,0,0,0,0. | [JSON](evidence/SilentChange.json) · [Lean](evidence/SilentChange.lean) |
| [AllInputs](AllInputs.obl) | 13 | All four output readings on each path agree with the elementary action for every input. | [JSON](evidence/AllInputs.json) · [Lean](evidence/AllInputs.lean) |
| [Signs](Signs.obl) | 2 | (0,1) has the same complete forward product and opposite order bits. | [JSON](evidence/Signs.json) · [Lean](evidence/Signs.lean) |

## 5. Certificates

The [verifier](verify.py) checked the 62 expected outcomes, then reversed each in isolation. Each reversal exited 2 with only the intended index failing. The [repository evaluator](evidence/algorithm.log) also accepted 62, zero skipped. Two fresh verification runs agreed on hashes and outputs. Command and stock certificate error logs differ only in the work directory name.

The isolated runner uses the collection's obelisk-core stand-in. Stock certify on each file exited 2 because StandardComplexity was unavailable. As in the previous scoped replay, only that unused import was removed for checking. Both stock error logs and raw Lean files are retained alongside the checked versions. Lean 4.36.0 with warnings treated as errors accepted 178 generated and 31 supplemental dependency reports. Dependencies are subsets of propext, Classical.choice and Quot.sound. No proof hole, replacement module or additional postulate was introduced.

* [Through](Through.lean) proves the action identity, all three positive target steps on a witness, and the general collision.
* [Motion](Motion.lean) proves persistence at a marked parent, the exact movement criterion, and the one-direction obstruction.
* [Prior](Prior.lean) proves the prior-record bound under its explicit orthogonal complement assumption. The rank and counting implications are written arguments in the report.
* [NativeParent](NativeParent.lean) checks the native definitions, including the actual eight positive births, equal maps, and full signed-word equality.

[First summary](evidence/verification.log) · [second summary](evidence/second-replay.log) · [first commands](evidence/commands.log) · [second commands](evidence/second-commands.log) · [hashes](evidence/results.json).

[Independent enumeration](audit.py) checked all 253,368 ordered pair and target triples at ranks 2,4,6, of which 126,684 hit the sum. Every positive target test agreed with the three gate equations. See [counts by rank](evidence/audit.json). [Dispatch replay](dispatch.py) compared stdout from the original and [instrumented](../formation/diagnostics/README.md) evaluators and checked matching prefix events and both paths. [Exact dispatch receipts](evidence/dispatch.json). These counts describe program evaluation only.

## 6. Repeat after composition

OneChain's identical common suffix still collides on (0,1). AllInputs compiles four observable classes for the d reading under one turn label and again under both identical turn labels. The d reading alone fails reuse. Adding the c reading passes. The complete four-port view compiles 16 classes. The induction for arbitrary common continuations applies only when there is no independent access to the differing paths.

## 7–9. Report and scope

[Four-part report](README.md). The map-only necessity claim is refuted. The movement criterion is an equivalence for the specified family. Unique choice of the two-turn map on silent pairs is conditional on the earlier representation tests and the exclusive map record. The observations establish neither mandatory enactment nor autonomous selection. No claim about physical machinery.

## Replay

The local supplement lives in new/parent-bit on research branch research/obelisk-shared-boundary-5d1b7f0-7e7d98cd. The cumulative ZIP carries forward all 1,223 files of Obelisk-Derivation.zip unchanged, SHA-256 729341ad860adac72c1f7650bbbac3d4cd40b297cdd056780e3caad0282bbb7c for that prior ZIP.

Use Python 3.12 and Lean 4.36.0 on PATH. From parent-bit/ the first three checks need only Python, the archive and standard shell tools. Native replay uses the [earlier isolated builds](../derivation/Run.md#replay), with fresh output directories. Rebuilt instrumented binaries can have different hashes.

```sh
set -eo pipefail
sha256sum -c MANIFEST.sha256
python3 -I -B ../encounter/sources/algorithm-20261223/checks/obl_eval2.py . | diff - evidence/algorithm.log
python -B audit.py | diff - evidence/audit.json
base=/workspace/scratch/obelisk
python -B dispatch.py "$base/boundary/replay/target/debug/obelisk-lang" "$base/formation/diagnostics/extended/target/debug/obelisk-lang" "$base/parent-bit/freshTrace" | diff - evidence/dispatch.json
diff -r "$base/parent-bit/freshTrace" evidence/dispatch
python -B verify.py "$base/boundary/replay" "$base/parent-bit/fresh" "$base/access/release" "$base/formation/release" "$base/active-existence/release" "$base/fixation/checked" "$base/turn/verified" "$base/orientation/verified" "$base/five/final" "$base/accessibility/checked" "$base/visibility/verified" "$base/self-identification/final" "$base/encounter/first" "$base/witness/finalA" "$base/enactment/finalA" "$base/derivation/finalA"
diff evidence/results.json "$base/parent-bit/fresh/evidence/results.json"
```
