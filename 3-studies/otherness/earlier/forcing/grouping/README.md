# What must a comparison remember?

12 December 2026 · Obelisk · Research companion

[Six-page note](Grouping.pdf) · [Editable source](Grouping.tex) · [Lean replay](check.txt) · [Independent checks](verify.py)

The question in the pasted discussion is whether losing the grouping of a collection forces aggregation of comparisons. The [port axiom](../axiom/Axiom.lean) has no variable for a collection readout. Its paired [record actions](../consequences/Quarter.lean) can be left unchanged while the reading on whole collections is varied. The [fixed-probe example](Counter.lean) agrees with the atlas on every atom pair, and even on the sign and silence of every comparison. It forgets grouping completely. Two experiments with identical partial labels nevertheless give different totals.

## The main theorem

Assume reversible input blocks, a label for silence, silent self-comparisons and silent comparisons with the empty block on either side. Assume a reference that can produce every individual label in the first slot. Allow arbitrary label sets.

Take three blocks at any one probe on either side of the comparison. Match the three individual labels at the reference in the first slot. The **three-block test** requires that if the original triple together goes silent, then every such matched triple together goes silent at the reference.

The test is necessary and sufficient for some recoding of the labels to detect silence exactly and combine replies by one law in both slots. Retain the set of continuations that silence a label at the reference. This is the coarsest sufficient code in the sense of distinctions retained. Its combination law is unique. It is an abelian group, and reversing the comparison takes the inverse. No operation on the original labels is presupposed.

Two-block tests fail in this general class, even with a working combination law at every probe. This lower bound concerns tests that transfer the silence of joined blocks across probes given matching component labels. It does not claim a minimum among all possible axiom languages.

## Proof map

All new theorems are in the Obelisk.Grouping namespace.

| Claim | Source and declaration |
|---|---|
| Exact test for a common rule after recoding | [Threshold](Threshold.lean) · Replies.necessary, recover, threshold |
| Minimality and explicit cancellation code | [Profiles](Profiles.lean) · Replies.least, same, reflects, sufficient |
| Sharpness for two-block silence | [Colors](Colors.lean) · Colors.binary, stable, fails_triple and [Threshold](Threshold.lean) · Replies.sharp |
| Why original labels can contain redundant information | [Extra](Extra.lean) · Colors.Extra.triple, fails_separation, fails |
| Exact uncompressed test with a separating reference | [Silence](Silence.lean) · Replies.three_iff, three_group, triples |
| Equal partial replies must predict equal totals | [Replies](Replies.lean) · Replies.unique, criterion and [Boundary](Boundary.lean) · Replies.unital_criterion |
| Original split argument and a weaker insertion hypothesis | [Interchange](Interchange.lean) · Split.reverse, commute and [Insertion](Insertion.lean) · insertion_iff |
| Integer copy scaling plus stability under continuation | [CopyScale](CopyScale.lean) · CopyScale.iff_additive, sharper. Copy scaling here concerns raw counts. |
| Same signs and symmetries, different whole replies | [Counter](Counter.lean) · Bags.atoms, signs, scale_both, separates, obstruction |
| Five silent pairs fix the comparison up to a generator | [Five](Five.lean) · Bags.five |
| Unique integer decoding iff the triple test holds under the signed-model conditions | [RecoverH](RecoverH.lean) · Bags.Conditions, decode, exact_criterion |
| Exchange and transpose tests in place of the five pairs | [ExchangeTests](ExchangeTests.lean) · Bags.realized, exchange_criterion, counter_exchange |
| Classification with possible elements of order two and the doubling correction | [Orbit](Orbit.lean) · Orbit.classify, admissible, primitive_iff, enlarged, fourfold |
| One-sided incidence gives the primitive matrix | [Incidence](Incidence.lean) · Incidence.normalized, doubled, recovers |
| Determinant, quadratic count, bracket and complementary total | [CountFromContrast](CountFromContrast.lean) · CountFromContrast.derived_unique, orientation_from_responses, bracket, old_bracket, total_pos |

In the signed model the input collections already admit integer multiplicities. Detectability means each nonzero input has at least one probe that gives a nonsilent reply. This prevents the generator from having finite order. The integer decoding uses the convention that the comparison of s against a reads +1. The count additionally uses signed matches, the complementary reference and a second primitive, separately additive comparison vanishing on the diagonal. Identifying normalized counts with physical probabilities remains an extra step.

## Reproduction

From this directory run the following commands. The first uses only Python 3. The second compiles 17 new modules and 12 local prerequisites serially, then repeats the numerical checks. It expects the existing built Obelisk v6 checkout, including its Mathlib packages and compiled DistinctionGroup bridge. It defaults to the checkout under the home Developer directory. An explicit checkout path also works.

```sh
python3 verify.py
./check.sh "$HOME/Developer/obelisk-v6"
shasum -a 256 -c SHA256SUMS
```

The [checker](check.sh) builds temporary Lean objects with warnings treated as errors. The recorded run used Lean 4.36.0, Obelisk v6 at b52ee00427ee9f7ac1e694f1b616ac3aac4450c8 and Mathlib at fc4f59e577feb1a4956671bc04ac18aaaf8cd842. The archive includes the 12 local prerequisites plus [Copies](../reduction/Copies.lean) and [Count](../reduction/Count.lean) as references for the formula comparison. The latter two files are compared as text. They are outside this compilation target. The external checkout and its build cache are not bundled.

To regenerate the PDF from its source, run `tectonic Grouping.tex`. The rank-five calculation in the note uses linear algebra and an exact integer minor check. Lean verifies sufficiency of the five tests. The claims about the optimum number of scalar linear conditions and about the scope of the original axiom are written arguments.
