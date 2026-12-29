# Obelisk algorithm run on derivation identity

Codex, 2026-12-29 UTC, 22:56–23:05 for the main checks. The active request was “Answer it forcibly” following the question whether preserving the construction of [x,q] forces enactment of T_q T_x, execution and selection. The order is from this conversation. There is no separate transcript file. The [algorithm](../encounter/sources/algorithm-20261223/ALGORITHM.md#L1147) and [template](../encounter/sources/algorithm-20261223/TEMPLATE-internal.md) guide the checks.

## 0. Grounding

Use F2 for performed positive comparisons, F4 for formation, F6–F8 for binary comparison profiles, F12 for the formulation, F13–F15 for trace, equivalence and preservation, F18–F19 for turns and crossing, F20–F22 for continuations. The [proof](Proof.md) gives exact hypotheses and links to the registers and prior declarations. In particular [Enact.dichotomy](../enactment/TwoChoices.lean) needs silent parents, a common positive probe, a witness of the sum, full comparison preservation, a specified self-read and the stated span bound. [LocalTable.invariant](../witness/SameTable.lean) uses equal labelled comparison tables and corresponding expressions. Rank, determinant and span are standard linear algebra on binary profiles. No register item or runner operation changed.

## 1. Formulation

| Field | Specification |
|---|---|
| X | Retain uses idle, A, C, then A, rebuilt C, C and reversed C for the second comparison. Records uses first parents a,b,a+b,d,a+d,b+d,a+b+d with sum c. Decode takes the first three, then both orders. Panel orders 0,a,c,a+c,d,a+d,c+d,a+c+d and separately 0,d,b+d,b. All indices start at 0. |
| S | Test the retained prefix, the map alone, and the labelled table before and after acting separately. All input and output rows are stated explicitly in each source. |
| Constant | No free constant one is supplied. A guaranteed positive self-read on the seven cases supplies the one in the decoder. |
| T | For each experiment use the indicated target, respectively occurrence or output bit, parent comparison, unordered factors or order, and observable future class. |
| Allowed operations | Existing profile `other`, `produce`, `turn` and `compare`. Boolean readings use `other` and `change`. Execution is specified in each program, with no autonomous selection assumed. |
| Cost and bounds | Boolean other costs zero and change one per distinct node. All finite domains were exhausted with no unknown outcomes. Printed formulas are witnesses. No global change-cost optimum is asserted. |
| Repair | Count added parent-reading rows in the fixed observation problem, and required binary distinctions in the map problem. These are separate measures. |
| Witness order | Least first index, then least second index. |
| F14 | Compare trace, profile, net action and continuation views separately. No silent replacement. |

## 2. Strip

* Remove the exclusive use of the net map as record. The retained trace already identifies the operands for either continuation.
* Remove the comparison bit as required outcome. All-A meets the representation conditions.
* Exclude positive pairs. The bit is constant. Without uniformity even an injective silent-only assignment can use A once per sum.
* Permit extra independent profiles in the action. The three-input span proof no longer applies. [Earlier enumeration](../enactment/README.md) gives more maps.
* Drop the self-read requirement. Identity preserves the geometry. Drop the geometry requirement and A and C can be chosen independently per input on silent pairs.
* Remove an independent observer. The local comparison tables coincide. Remove the premise to act. The checked prefix can end at z.

## 3. Test

[Retain](evidence/Retain.json) has least collision (0,1) for the self-bit on a common prefix, then (1,2) for the separator with a positive self-bit. [Records](evidence/Records.json) gives (0,3) for the positive parent bit with a single turn, and again when only case 0 is reassigned to that turn. It gives (3,5) for positive-pair information still lost by the best map. [Decode](evidence/Decode.json) has (0,1) for order and for two exceptional single turns. [Panel](evidence/Panel.json) gives (0,1) for the b reading on identical local readings, corresponding to zero and a.

## 4. Force

| Given | Outcome and least witness |
|---|---|
| Same prefix | Both self-bit values at 0 and 1 |
| Self-bit 1 on Retain | Both b readings at 1 and 2 |
| Self-bit 0 on Retain | b reads 0 at 0 |
| Self-bit 1 on Records | Both parent bits at 0 and 3 |
| At least one of u,v positive on Records | Parent bit 0, first u at 1 and first v at 0 |
| Decode | Hit reads 1 and miss reads 0 against d, first case 0 |
| Panel, common-probe difference 0 or 1 | Sum reading respectively 0 at 0 and 1 at 1 |

## 5. Certificate

On Records let u and v be the a and b readings of the updated d. The parent comparison equals the positive self-bit XOR u XOR v XOR their product. The explicit formula and a separately synthesized formula both pass. On the silent three cases the hit is d XOR the output, and the miss is c XOR that hit. [NativeDeriv](NativeDeriv.lean) checks equality of all four recovered readings with the original ones and instantiates the general theorem. Least twins and raw receipts are linked in [verification](README.md#verification). The two verification directories agreed byte for byte after replacing the fresh work directory name in command and error logs. The standalone dispatch test and enumeration also matched on repeat.

## 6. Compose and repeat

Retain appends a turn by b to both results, then a comparison with a exposes the choice. Panel uses the same eight states and the same four turn labels in both compilations. Its three local readings are reusable with four classes, the additional b reading gives eight classes. This tests a specified view and menu. [Observation.lean](Observation.lean) proves the unrestricted table criterion for any retained family of input profiles. The [independent audit](evidence/audit.json) checks every pair of targets for the determinant identity on every silent decomposition in dimensions 2, 4 and 6.

## 7–9. Outcome and scope

[Four-part report](README.md). Refuted the implication from F13 identity to mandatory action. Proved conditional uniqueness and the observation criterion in Lean. The partition optimality and counts follow by the written counting arguments. The explicit traces and experiments are finite. An external execution or selection law was neither assumed nor derived. No claim about unobserved implementations follows.

## Replay

Local supplement in `new/derivation` on research branch `research/obelisk-shared-boundary-5d1b7f0-7e7d98cd`, based on a633699f71fa0ee615bd8b0d62ae6daad56552aa. [Receipts](sources/receipts.json) distinguish repository blobs from local preceding studies. The cumulative archive preserves all 1,151 earlier files from Obelisk-Enactment.zip, SHA-256 92a9e6d3ee8d268184cbe9519e300cac66e9a8c13096fdf8f46704d71992f28d.

From derivation/ use Python 3.12 and Lean 4.36.0 on PATH. The first three checks need only the archive contents and Python. The remaining steps require the [earlier isolated builds](../enactment/README.md#replay) and [instrumentation](../formation/diagnostics/README.md). Use fresh output paths. The diagnostic executable hash can differ after rebuilding.

```sh
set -eo pipefail
sha256sum -c MANIFEST.sha256
python3 -I -B ../encounter/sources/algorithm-20261223/checks/obl_eval2.py . | diff - evidence/algorithm.log
python -B audit.py | diff - evidence/audit.json
base=/workspace/scratch/obelisk
python -B dispatch.py "$base/boundary/replay/target/debug/obelisk-lang" "$base/formation/diagnostics/extended/target/debug/obelisk-lang" "$base/derivation/freshTrace" | diff - evidence/dispatch.json
diff -r "$base/derivation/freshTrace" evidence/dispatch
python -B verify.py "$base/boundary/replay" "$base/derivation/fresh" "$base/access/release" "$base/formation/release" "$base/active-existence/release" "$base/fixation/checked" "$base/turn/verified" "$base/orientation/verified" "$base/five/final" "$base/accessibility/checked" "$base/visibility/verified" "$base/self-identification/final" "$base/encounter/first" "$base/witness/finalA" "$base/enactment/finalA"
diff evidence/results.json "$base/derivation/fresh/evidence/results.json"
```
