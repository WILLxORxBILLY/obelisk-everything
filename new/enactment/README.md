# Does forming [x,q] enact the two turns?

[Interactive comparison](index.html) · [Mathematical proof](Proof.md) · [Obelisk algorithm record](Run.md) · [Verification](#verification)

**No.** The bracket gives the comparison profile z=x+q. The two turns give an action on a target w. They represent the bracket under the before-and-after observation exactly when the two parents are mutually silent. Even in that case the bracket does not determine this action or command its enactment.

The strongest positive result is a precise choice between two maps. The [previous study](../witness/README.md) assumed that an update had to return one of two candidate products on every witness. We can now remove that requirement, keep the specified profile grammar and identify exactly what remains undecided.

## 1. What is forced

The mathematical bracket is written `other(x,q)` in the executable language. Literal square brackets in the runner denote a list. In [SameBit.obl](SameBit.obl), the four ports compare positively only along a–b and c–d. Construct two actual outputs of a positive history.

```obl
p = produce(a,b)
t = other(p,c)
x = produce(b,p)
mid = produce(p,x)
q = produce(t,mid)
z = other(x,q)
```

Now x=a, q=a+c, z=c. The [formation prefix](evidence/dispatch/Prefix.obl.txt) ends here. In each evaluator pass forming z made one other call, materialized a profile and made **zero turn calls**. [Recorded callbacks](evidence/dispatch/Prefix.trace.log) · [control comparison](evidence/dispatch.json).

Supply the target d in a separate calculation.

```obl
one = turn(z,d)
halfway = turn(x,d)
two = turn(q,halfway)
```

| Result | Full profile | Comparison with original d | Comparison with retained b |
|---|---|---:|---:|
| Turn by the bracket | c+d | 1 | 0 |
| Turn by each parent | a+c+d | 1 | 1 |

Both yield exactly the bracket's comparison answer on **all 16 inputs**, yet their outputs differ on 12. They both preserve all pairwise comparisons. The second action returns the unique hitting parent's product on witnesses of z. The first acts by the difference itself.

## 2. What is supplied

Let x,q be distinct, nonzero, mutually silent profiles. Consider an update built from only x,q,w using other, turn and produce, with arbitrary choices among the results. Give the proposed operational identification two further tests.

* It preserves the full comparison table.
* Comparing every input w with its resulting profile gives B(z,w).

Then **exactly two maps survive**, T_z and T_q T_x. This follows from [Enact.dichotomy](TwoChoices.lean), with both alternatives exhibited in the language. If only z and w survive as input values, the same requirements force T_z. If additional profiles are available, more maps are possible. The complete four-dimensional table has four isometries giving this same nonzero readout. Its six-dimensional counterpart has 76. [Enumeration](evidence/audit.json) · [classification](Proof.md#7-what-if-other-profile-values-are-allowed).

For positively comparing parents the two-turn readout actually fails. On w=x+q the bracket answers zero and either ordering of the two turns answers one. [Crossing.obl](Crossing.obl) and [SumAction.lean](SumAction.lean) give the exact obstruction.

## 3. Minimum repair

Take any retained probe a hitting both parents, and any b hitting the difference. Compare the reading on a before and after acting on b. A changed bit forces the two-parent map on every input. An unchanged bit forces the single turn. This is sufficient under the above three-value grammar and necessary in the sense that the complete before-and-after self-read alone leaves both possibilities open. See [Enact.strict](TwoChoices.lean).

For the F22 experiment that keeps the original input for comparison, a single subsequent turn hitting either parent can expose the difference for some input. If every offered actor is silent to both parents, no finite sequence of those turns can expose it. [Continuation.lean](Continuation.lean) and [Futures.obl](Futures.obl) specify the view and input domain.

## 4. The next irreducible reduction

There is a general obstruction to converting brackets into sequential acts. On a whole subspace, it is possible to represent XOR by composition of comparison-preserving actions with this readout **exactly when every pair in that subspace compares silently**. A basis gives a construction there. A single positive pair precludes it globally. This holds even when arbitrary isometries are allowed in place of turns. [Proof](Proof.md#5-can-formation-consistently-mean-composition) · [Lean obstructions](Composition.lean).

For a fixed menu of silent actors the sum determines their turn product precisely if its distinct nonzero actors are linearly independent. When every actor of a d-dimensional silent space is available, each sum admits exactly 2^(d(d−1)/2) different turn products. The formula counts the information discarded by retaining the sum alone. [Factors.obl](Factors.obl) · [counting argument](Proof.md#6-how-much-information-is-lost-by-keeping-only-the-sum).

Thus the remaining question about a particular launched expression is which target, observations, and actions its actual interface supplies. Whenever the two-parent operation is supplied and a partner hits the difference, the matching product is forced without a separate selector. Even then, the order, trace and occurrence are not determined by profile equality. No new execution or selection rule was added.

## Verification

| Native file | Judgments | Evidence | Checked proof |
|---|---:|---|---|
| [SameBit](SameBit.obl) | 16 | [JSON](evidence/SameBit.json) | [Lean](evidence/SameBit.lean) |
| [Crossing](Crossing.obl) | 12 | [JSON](evidence/Crossing.json) | [Lean](evidence/Crossing.lean) |
| [Factors](Factors.obl) | 11 | [JSON](evidence/Factors.json) | [Lean](evidence/Factors.lean) |
| [Futures](Futures.obl) | 15 | [JSON](evidence/Futures.json) | [Lean](evidence/Futures.lean) |

The [repository evaluator](evidence/algorithm.log) and isolated native runner agreed on all 54 judgments, zero skipped. Each of 54 individual reversals failed only at the intended judgment. Two fresh builds matched on native receipts, raw and checked proofs, Lean logs and [result hashes](evidence/results.json). [First summary](evidence/verification.log) · [second summary](evidence/second-replay.log) · [commands](evidence/commands.log) · [second commands](evidence/second-commands.log).

This runner uses the collection's obelisk-core stand-in. All four stock certify calls exited 2 because the isolated build lacked StandardComplexity. The verifier removes exactly its unused import. The original emissions, errors, checked files and logs remain in evidence/. Lean 4.36.0 checked 93 generated and 40 supplemental dependency reports. Dependencies are subsets of propext, Classical.choice and Quot.sound. [NativeEnact.lean](NativeEnact.lean) checks examples directly against the generated definitions and instantiates the dichotomy on the native model.

[The proof](Proof.md) identifies the general Lean declarations. The dimension and matrix classifications, menu count, basis construction and some degenerate cases are written arguments. The empirical checks are separate. [audit.py](audit.py) enumerates the comparison-preserving maps, [menus.py](menus.py) enumerates the [silent menus](evidence/menus.json), [dispatch.py](dispatch.py) compares instrumented and original evaluator output, and [test_page.py](test_page.py) checks [all 16 inputs and four probes](evidence/page.log) in offline Chromium at 360 and 1120 pixels.

### Replay

Local supplement under new/enactment in WILLxORxBILLY/obelisk-everything, based on a633699f71fa0ee615bd8b0d62ae6daad56552aa. See the [source receipts](sources/receipts.json) and [previous study](../witness/README.md#replay) for dependencies. The cumulative archive preserves the 1,086 files of Obelisk-Witness.zip unchanged. That earlier ZIP has SHA-256 ac0267a81dda5066fa03b7c45e9f691958bdbbc0ab3a0d130c075fd9d48b69aa.

From enactment/ use Python 3.12 and Lean 4.36.0 on PATH. The independent enumerations and repository evaluator do not need the earlier compiled projects. The page test uses Playwright and Chromium. The native replay uses the preceding isolated builds and the [instrumented evaluator](../formation/diagnostics/README.md). Use fresh destinations. Substitute actual prior build paths where needed. A rebuilt diagnostic binary may have a different executable hash.

```sh
set -eo pipefail
sha256sum -c MANIFEST.sha256
python3 -I -B ../encounter/sources/algorithm-20261223/checks/obl_eval2.py . | diff - evidence/algorithm.log
python -B audit.py | diff - evidence/audit.json
python -B menus.py | diff - evidence/menus.json
python -B test_page.py | diff - evidence/page.log
base=/workspace/scratch/obelisk
python -B dispatch.py "$base/boundary/replay/target/debug/obelisk-lang" "$base/formation/diagnostics/extended/target/debug/obelisk-lang" "$base/enactment/freshTrace" | diff - evidence/dispatch.json
diff -r "$base/enactment/freshTrace" evidence/dispatch
python -B verify.py "$base/boundary/replay" "$base/enactment/fresh" "$base/access/release" "$base/formation/release" "$base/active-existence/release" "$base/fixation/checked" "$base/turn/verified" "$base/orientation/verified" "$base/five/final" "$base/accessibility/checked" "$base/visibility/verified" "$base/self-identification/final" "$base/encounter/first" "$base/witness/finalA"
diff evidence/results.json "$base/enactment/fresh/evidence/results.json"
```
