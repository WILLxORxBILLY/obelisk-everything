# Can a distinction exist before it is positively witnessed?

[Interactive trace](index.html) · [General proofs](Proof.md) · [Obelisk algorithm run](Run.md) · [Replay](#verification)

**A difference can be formed from two actual positive outputs and remain silent to every available internal comparison.** It has a nonzero meaning only relative to a universe containing a probe that could witness it. That probe need never be called by the expression. The distinction between those claims is already present in [F2](sources/F2.md), [F3](sources/F3.md), [F8](sources/F8.md) and [F13](sources/F13.md).

There is a constructive result for selection. Given a partner that hits the hidden difference, exactly one of the two original products hits that partner. Applying both existing turns, in either order, returns the unique hitting product. No preliminary decision about which one hits is needed. This is conditional on a supplied partner and the admitted turns.

## 1. What is forced

Let S be the span of the profiles available to an expression, in a larger comparison space V if one is given. The radical R is the collection of members of S silent on all of S.

| Meaning of existence | What the primitives establish |
|---|---|
| A formed expression or retained derivation | A silent result is possible. Even other(p,p) is a valid expression. |
| A distinct nonzero meaning on the full defining universe | Some positive probe must exist there. Silence on that entire universe would mean zero. |
| A distinct meaning on just the internal comparisons | Every member of R has the same internal meaning as zero. |
| A profile born directly from a positive interaction with retained parents | It necessarily hits both parents. No member of R can be born this way within S. |
| A difference of two such births in one retained history | It can be nonzero globally and silent everywhere in S. |

[WitnessLaw.lean](WitnessLaw.lean) proves the exact positive image when all profiles in S are callable. It is S minus R. Every positive factorization of a nonzero z in R instead uses two exterior parents of the form w and w+z. Neither can be singled out from its old comparisons.

**The proposed universal witnessing requirement fails in opposite ways.** For direct positive outputs, a retained parent already supplies the partner. For all constructed meanings, requiring an internal partner immediately at every stage would prevent a span with zero radical from growing one independent direction at a time. The first addition always creates a nonzero locally silent difference. See [the proof](Proof.md#5-what-a-universal-witnessing-requirement-would-do).

## 2. What is supplied

In [Twins.obl](Twins.obl), only a–b and c–d are positive port pairs. The internal roles are a,b,t. The two cases assign t the value a+b or a+b+c. The experimenter knows the assignment. The expression can only use comparisons on its supplied roles and the terms it constructs.

```obl
p = produce(a,b)
y = other(p,c)
start = produce(b,p)
middle = produce(p,start)
endA = produce(p,middle)
endB = produce(y,middle)
gapA = other(start,endA)
gapB = other(start,endB)
```

The native file displays both assignments. Within the second history alone, start and endB are outputs of actual positive steps in the trace, and their difference gapB is formed from those two retained products. The comparison with the first history tests what the internal evidence can establish.

| Term | First history | Second history |
|---|---|---|
| t | a+b | a+b+c |
| p | a+b | a+b |
| start | a | a |
| middle | b | b |
| finish | a | a+c |
| gap | 0 | c |
| Outside reading on d | 0 | 1 |

Every production hits. All 64 pairwise comparisons on the eight retained names agree across histories. The [interactive example](index.html) shows each stage. Toggle the outside probe to see which values it separates. [Anchors.obl](Anchors.obl) gives a second realization with two primitive ports in the role of the two actors, so the local computation never has to construct an actor using c.

The native audit also compares both fixed representatives p and y to the two possible outcomes. Even these extra comparisons coincide. No third-party knowledge of the input coordinates is included in the record.

The internal agreement persists for any further comparison-based computation. More generally, for an ordered list of roles with comparison matrix D, every subspace K of ker D can be the set of formal sums that vanish in the ambient universe. The actual silent space is ker D / K. This classifies the missing information exactly. [SameTable.lean](SameTable.lean) and [Relations.lean](Relations.lean) check both the comparison criterion and the classification. Dimension limits and the exact number of realizations are in [the proof](Proof.md#3-what-all-possible-internal-histories-can-tell). The result assumes no extra coordinate, ambient equality or provenance oracle.

## 3. Minimum repair

For the two cases above, one exterior comparison separates them. For an r-dimensional space of actual hidden differences, r independent probe directions suffice and are necessary to separate all its members from zero. Positively testing each original nonzero difference as an operand takes at least 2^r−1 events. Each count has its own permissions and [matching construction](Proof.md#5-what-a-universal-witnessing-requirement-would-do).

For a sparse inventory, a hidden expression may require the XOR of arbitrarily many coexisting positive outputs even if r=1. [Path.obl](Path.obl) exhibits the first three-output example in a family with [a sharp bound](Proof.md#6-when-the-available-inventory-is-smaller-than-the-span).

## 4. The next irreducible reduction

Let x and q be two retained positive products with a nonzero gap z=x+q in R. Use a partner w. Their two hit bits differ exactly when w hits z.

| Goal | Exact result under the stated interface |
|---|---|
| Name which of x or q hits, knowing only that w hits z | Both answers remain possible. One more comparison suffices. |
| Return the unique positive product | The word turn(q,turn(x,w)) works in either order. Two is shortest among fixed sequential turns. |
| Require every attempted call to hit across that full domain | Only the comparison row of z is uniformly safe. If z is callable, every uniformly positive fixed word repeats this row. |
| Make the next encounter occur | The primitives give no such scheduling implication. |

[WhichTwin.obl](WhichTwin.obl) tests all eight witnesses in the four-port dictionary. [ChoicePair.lean](ChoicePair.lean) and [ForcedActor.lean](ForcedActor.lean) prove the general results. On internal targets the same two turns can move an expression to a locally indistinguishable profile. On an external witness they implement the correct selection. This is one identity with two domains of use.

**One successful case can force the whole map.** Suppose an update preserves every comparison, and on every witness w of z it must give either w+x or w+q. If it makes a positive choice on even one such witness, it agrees with the two-turn word on every input, including all silent inputs. [Lean proof](Completion.lean) · [Short derivation](Proof.md#one-successful-choice-determines-the-entire-map).

The [four-port enumeration](evidence/completions.json) found 720 comparison-preserving maps. Exactly two satisfy the two-candidate condition. One succeeds on all eight witnesses and the other succeeds on none. A single successful comparison without the candidate condition leaves 384 alternatives for the map, counting the correct one. F2 does not say its witnessed comparison belongs to this choice problem.

The remaining question for execution is narrower. Is the relevant outside probe present in a given expression's actual admitted interface, and does any existing rule require executing the pair of turns there? Neither the conditional calculation nor [F22](sources/F22.md) supplies that occurrence. The study introduces no requirement to search, test, fire or expand.

## Verification

| Native source | Judgments | Result | Checked certificate |
|---|---:|---|---|
| [Twins](Twins.obl) | 24 | [JSON](evidence/Twins.json) | [Lean](evidence/Twins.lean) |
| [Anchors](Anchors.obl) | 14 | [JSON](evidence/Anchors.json) | [Lean](evidence/Anchors.lean) |
| [Lifts](Lifts.obl) | 18 | [JSON](evidence/Lifts.json) | [Lean](evidence/Lifts.lean) |
| [Path](Path.obl) | 9 | [JSON](evidence/Path.json) | [Lean](evidence/Path.lean) |
| [WhichTwin](WhichTwin.obl) | 21 | [JSON](evidence/WhichTwin.json) | [Lean](evidence/WhichTwin.lean) |

The [repository evaluator](evidence/algorithm.log) checked all 86 judgments, none skipped. The native runner agreed. Reversing each judgment individually caused a failure only at its own index. The two fresh builds matched on source hashes, native output, generated proof text, results and successful Lean logs. The [first](evidence/verification.log) and [second](evidence/second-replay.log) summaries and the [first command log](evidence/commands.log) and [second command log](evidence/second-commands.log) are retained.

The isolated runner uses an obelisk-core stand-in. All five direct certify commands exited 2 for an unavailable StandardComplexity module in this build. The [verifier](verify.py) removes exactly the unused import, preserving the raw files, errors and checked copies. Lean 4.36.0 then checked 147 generated dependency reports and 56 supplemental theorem reports. Dependencies were limited to subsets of propext, Classical.choice and Quot.sound. [NativeWitness.lean](NativeWitness.lean) binds examples to generated definitions.

The counts, dimension arithmetic, restricted inventory bounds, protocol induction and optimization arguments are written proofs. The theorem files and finite tests cover the parts specified in [the mathematical note](Proof.md). They do not constitute a formalization of every paragraph.

* [Table enumeration](evidence/audit.json) checked 336,552 assignments of profiles to roles, including zero controls.
* [Dynamics](evidence/dynamics.json) checked all 72 subspaces in the canonical tables of dimensions two and four.
* [Positive inventory](evidence/inventory.json) checked 1,099 seed graphs and the path family through eleven roles.
* [Selection](evidence/choice.json) checked 61,200 pair and input cases in dimensions four and six, plus 65,520 promise and word cases in dimension four.
* [Offline page](evidence/page.log) checked all six stages at 360 and 1120 pixels with and without the external probe.

### Replay

This local study is in new/witness in WILLxORxBILLY/obelisk-everything, based on a633699f71fa0ee615bd8b0d62ae6daad56552aa. The [source receipts](sources/receipts.json) identify original paths, Git blobs and SHA-256 hashes. The cumulative ZIP retains the 995 files of Obelisk-Encounter.zip, whose SHA-256 is fbd6b0e40b28402df0cea07395291e81d03d99afb8e863fefffdda881c535493.

From witness/ use Python 3.12 and Lean 4.36.0 on PATH. The independent checks run without the native build. The page test requires Playwright and Chromium. The final verification needs the [preceding isolated builds](../encounter/README.md#replay) and a fresh output directory. Substitute their paths as needed.

```sh
set -eo pipefail
sha256sum -c MANIFEST.sha256
python3 -I -B ../encounter/sources/algorithm-20261223/checks/obl_eval2.py . | diff - evidence/algorithm.log
python -B audit.py | diff - evidence/audit.json
python -B inventory.py | diff - evidence/inventory.json
python -B dynamics.py | diff - evidence/dynamics.json
python -B choice.py | diff - evidence/choice.json
python -B completions.py | diff - evidence/completions.json
python -B test_page.py | diff - evidence/page.log
base=/workspace/scratch/obelisk
python -B verify.py "$base/boundary/replay" "$base/witness/fresh" "$base/access/release" "$base/formation/release" "$base/active-existence/release" "$base/fixation/checked" "$base/turn/verified" "$base/orientation/verified" "$base/five/final" "$base/accessibility/checked" "$base/visibility/verified" "$base/self-identification/final" "$base/encounter/first"
diff evidence/results.json "$base/witness/fresh/evidence/results.json"
```
