# Report parity study index

Base [5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d](https://github.com/WILLxORxBILLY/obelisk-everything/commit/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d). This branch develops a separate study under `new/report-parity`. [Derivation, restrictions and replay instructions](README.md).

| Question | Evidence | Scope |
|---|---|---|
| What do the four cases and their three opposite-answer pairs hide? | [Four](Four.obl) · [Reports](Reports.obl) · [generated proofs](certs/) | Finite controls, 10 + 7 judgments |
| What happens to all parity expectations under a common law? | [ReportParity](ReportParity.lean) · [axioms](logs/ReportParity.txt) | Every finite covered table. No minimum assumption |
| When does the lower tail reach its arithmetic mean? | [Sharp](Sharp.lean) · [axioms](logs/Sharp.txt) | Character orthogonality, inversion and necessity of equal report masses |
| Which artifacts were checked? | [Replay](verify.py) · [versions and commands](logs/replay.txt) · [pinned sources](logs/sources.sha256) | Local Rust and Lean verification. No CI reliance |

## Earlier sources

* [D and F sources](../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/) D4, F15–F17 for recovery, fibre answers and blindness. [Dictionary](../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md) for the implementation. [Perp](../../3-studies/memory-and-records/earlier/minimum-recovery/perp/Perp.lean#L37) proves the polarity test. [Entropy](../../3-studies/memory-and-records/earlier/minimum-recovery/entropy/Entropy.lean#L58) recovers binary entropy from the supplied independent disagreement rate.
* [Saturation](../../3-studies/memory-and-records/earlier/minimum-recovery/critical-cover/Saturation.lean) supplies the report types, `pivot` and the existing XOR reduction theorem. [Rechecked declarations](logs/Saturation.txt). [Earlier necessity discussion](../../3-studies/otherness/earlier/inevitability/critical.md).
* [Recovered conversation, G00579 and preceding passage](../../recovery-20261228/reports/Codex-verbatim-load-bearing-excerpts.md#L293) uses the covariance of simultaneous parity answers. Its rank statement is about positive support. Our proof uses the missing zero column and the sum of expectations.
* The [first session at a633699](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a633699f71fa0ee615bd8b0d62ae6daad56552aa/OBELISK-RESEARCH.md) already treats the four-case example, choice, preservation, two ends and a shared port. Its examples concern what survives a specified record. The present study treats a common measure on the columns after forming the required pairs.

## Comparison with Claude

[Full snapshot](BRANCHES.tsv) compares `git ls-remote --heads origin 'claude/*'` with [consolidated pins](../../provenance/BRANCH-PINS.json). The counts use `git rev-list --left-right --count pin...tip` and `git diff --name-only --no-renames pin tip`. All eight pins are ancestors or equal. At the first scan six advanced. The following are checkpoints within those deltas.

* `d14b882`, deep pass v93. Anonymous positive pair-local permission with a grant extends across occurrences. The origin-sensitive alternative and the repeat-round hypothesis are explicit. See `deep-pass-20261222/open-questions/ENLISTMENT.md`.
* `e864a38`, algorithm. `algorithm-20261223/checks/lean/Chain.lean` already gives the AND budget curve and the repair criterion. The later budget audit at `a96e92a` reports 83 of 84 build claims and 13 of 13 encode claims tight in its sample. Its exception is Seam. A positive budget verdict alone is insufficient for a lower bound.
* `c1eba01`, framework through step 102. `TheRecordHoldsTheSign.lean` distinguishes records under a signed convention. `WhyTwice.lean` requires a separating reader and closure under reversal to derive both disclosures. The no-priority assumption on the view is visible.
* `50f4bb6`, language through 52. `Futures.lean` considers a specified signed question and reply interface. `Ports.lean` proves a maximum independent pairing count and a private orthogonal subspace under a supplied pairing. These are different from the Walsh statement.
* Charming and Turok advanced in their separate search and code studies. Great Clarke and Vibrant McCarthy were unchanged.

Checked added lines of changed Lean, Markdown and native files at the first snapshot for terms including `Walsh`, `binEntropy`, `ReportParity`, `oddProb`, critical cover, parity bias and saturation of reports. No direct duplicate surfaced there. The search does not establish priority across the archive or literature.

## First-session verification

[Study-by-study audit of a633699](FIRST-SESSION.md) · [Independent replay log](audit/replay_prior.log)

## Sharp entropy and independent preparations

* [Existence of a common law](Attainment.lean) · [entropy bound](AttainmentEntropy.lean) · [fixed-law equivalence and minimum cover corollary](Uniform.lean)
* [Independent draws and flat nonzero gap mass](TwoDraws.lean) · [derivation and historical sources](IDEALS.md)
* [Seven ideals](SevenIdeal.obl) and [sixteen preparations](Ideals.obl) give 4 + 6 more finite verdicts. [Order enumeration](check_ideal_entropy.py) checks all naturally labelled orders through six elements. [Output](logs/order-enumeration.txt).

## Continuation and the limits of a record

[The path that misses an enabled construction](continuation/README.md) gives a Lean counterexample to replacing existential continuation by eventual performance on every path. [Finite prefix](continuation/Prefix.obl) · [native replay](continuation/native.log) · [Lean verification](continuation/replay.log).

The later Claude comparison includes the framework's corrected step 102 and step 104 at `592a00a`. Disclosing two ordered results, distinguishing them and respecting renaming are separate conditions. The rule in `ReadByARule.lean` is an accumulated bit computed by a fixed correction on two meanings. On one pair, under cyclic relabelling invariance up to a common bit, the correction is constant or the sign up to a common bit on positive inputs. This restricts readers in that family. It does not prescribe such a reader. The nine printed dependency reports replayed in Lean 4.15.0. The two 40a/40b native examples matched all ten judgments and the archived request and result fields, allowing for different JSON envelopes.

## Reading the collection

[Integrated map](MAP.md) · [Pinned language replay manifest](audit/language.json) · [Manifest checker](audit/check_language.py)

The language manifest records the 49 consolidated examples plus 50–53 at their original commits. Across these examples 703 judgments passed and 703 single reversals were refused. The generated certificates contributed 852 axiom reports. This count excludes both the first-session audit and our own examples. Run `python3 -I audit/check_language.py` with those commits present to compare all 159 source, receipt and certificate hashes. It checks identity and recorded counts only. For a rebuild use the matching walkthrough's `obl-20261223/obl/check.py` procedure in isolation. These judgments do not establish the correctness of other export paths.

### Later Claude results checked against the initial snapshot

The current [comparison table](BRANCHES.tsv) records its own UTC cutoff. The [first table](https://github.com/WILLxORxBILLY/obelisk-everything/blob/170de05a7015025dbf78d5d2af9e21b39515fbf9/new/report-parity/BRANCHES.tsv) is retained in history. Branches keep moving independently.

* Algorithm row 62 at `4f1c336` includes `ObeliskChain.wire_forms` from `e3f8c68`. On even vectors over at least three positions, bilinearity, self-silence and invariance under the indicated swaps fixing 0 give silence or shared-incidence parity. This restricts the allowed comparison once those symmetries and domain are supplied.
* Framework at `54f1a17`. `BalancedStart.lean` generalizes the existential makeability statement under balanced initial counts, turn-equivariance of the count law, an initial act and no permanent shutout by order. Its `Fair` names invariance under turning the meanings. That is different from requiring every path to take every persistently available step. `OrderEverywhere.lean` shows Boolean recovery of either input given the other forces XOR up to a bit. With its additional charged-frame and symmetry hypotheses, the ability to tell maker order is constant on the linked portion. This does not select a unique reader.
* Language at `861198e`. The separate proof `Counts.lean` establishes full-state rank and size in its charge model. In `Ports.meeting_count`, replacing one generator **at fixed dimension** changes the inner pair count by at most one, with compensating change in the remaining dimension. The nine printed reports matched under Lean 4.36.0. Dimension of a span, distinct gap reports and entropy of a law are separate quantities.
* Charming and Turok progressed to `beb0fd6` and `1886b71` in independent code searches. The deep pass, Great Clarke and Vibrant tips matched their first-snapshot values.

These are overlap checks on selected relevant changes. No claim to a complete re-verification of all eight branches is made.

The table's last three columns also compare the tips against the first remote heads observed during this session, separately from the consolidation pins. The intermediate snapshot in the first published commit falls between these two observations. The first-observation and consolidation histories both have zero left-only commits for all eight branches.

Lean 4.15.0 independently reproduced the full printed logs of `Chain.lean` at row 62 and `OrderEverywhere.lean` at step 106. The six native 41a checks passed. These framework examples are separate from the 53 language walkthrough programs. The [additional continuation replay](continuation/README.md#additional-check-with-lean-415) records exactly how the historical toolchain was checked.

## Six-state continuation

[Six states, fifteen gaps](six/README.md) · [Proof and native replay index](six/INDEX.md)

## Recovery by the same firing

[Maker recovery without a supplied group](makers/README.md) · [Evidence and replay](makers/INDEX.md)

[Transitivity theorem and sharp limits](makers/SYMMETRY.md) · [Four cases over the original six turns](makers/SIXTURNS.md) · [Group realizability from paths](makers/COLOURS.md) · [Thirty readings and a central fourth root](makers/EDGES.md) · [Eight-branch update](makers/BRANCHES.tsv)

## Distinguishable futures

[Counterexample and exact disclosure criterion](futures/README.md) · [Sources and replay](futures/INDEX.md) · [Five sign readings](futures/native/FUTURES.md)

[Exact crossing threshold and the seven-gap obstruction](futures/THRESHOLD.md) · [Eight-branch update](futures/BRANCHES.tsv)

[Smallest possible failure and classification](futures/DISTANCE.md) · [608 signed discrepancies](futures/native/DISTANCE.md)

[Minimum 50 comparisons at one sign sensor](futures/SUITE.md) · [Test list](futures/suite.tsv)

## Original crossing and trace futures

[Profile theorem and one-bit obstruction](crossed/README.md) · [Sources and replay](crossed/INDEX.md) · [Smallest nontrivial plane](crossed/native/CROSSED.md)

[Retained-meaning criterion using the framework's State.lean](crossed/state/README.md) · [All 32,768 sets](crossed/state/CENSUS.md)

[Crossed sign answers and the square of the actor](crossed/WORDS.md) · [One-wire comparison](crossed/native/WORDCROSS.md) · [Eleven missing triangle comparisons](crossed/SQUARES.md)

[Silent inputs and retained preparations](crossed/state/SILENT.md)

[Classification for arbitrary views of unordered swaps](crossed/NET.md) · [Native support witness](crossed/native/NET.md)

[Minimum return families on the six sites](crossed/RETURNS-LOWER.md) · [Native permutation tests](crossed/native/TWORETURNS.md)

[Bare start, charged signs and F22](crossed/live/README.md) · [Updated comparison of all eight branches](crossed/BRANCHES.tsv)

[Equal charged endpoints and one different retained comparison](crossed/native/PATH.md) · [Complete replay](crossed/INDEX.md#replay-the-entire-study)

## Carrying from the bare pair

[The first split and the lossless order-sensitive witness](bare/README.md) · [Sources and verification](bare/INDEX.md) · [Native computation](bare/native/README.md)

[An exact four-test criterion after cyclic return](bare/RETURN.md) · [Independent counterexamples](bare/PROBES.md)

[Two answers and transitive symmetry](bare/BINARY.md) · [Nine states and 38 ternary classes](bare/CENSUS.md) · [Twelve states with both fourth powers](bare/FOURTH.md)

[The 6, 8 and 14 exact bounds](bare/UNIVERSAL.md) · [Optimal equality tests](bare/SUITE.md) · [Single actor obstruction](bare/PERIOD.md)

[Optimal short comparisons and the 15 smallest cyclic sign refinements](bare/CYCLE-SUITE.md)

[All sixteen right-carrying quotients](bare/QUOTIENTS.md) · [One left test and the first leaf](bare/UPGRADE.md)

[Carrying by the two original actors and the six-state obstruction with loss](bare/LOCAL.md)

[The 16 and 10 bounds under seed tests](bare/SEED-BOUND.md) · [Two comparisons at the third actor](bare/Third.lean)

[Bare-pair replay and receipts](bare/INDEX.md#complete-replay)

## The two remaining equalities

[Depth and the original complete-run definitions](direct/README.md) · [Sources and verification](direct/INDEX.md) · [Eight branch tips](direct/BRANCHES.tsv)

[Five and six states for the exact two tests](direct/MINIMUM.md) · [Native witnesses](direct/native/README.md)

[Signed minima of eight, ten and twelve](direct/SIGNED-MIN.md) · [Recovery and symmetry](direct/EXTREMA.md) · [A reversible twelve-state witness](direct/native/TWELVE.md)

[Recurrence, single active use and the finest right-carrying quotient](direct/REUSE.md)

[All right carrying failures and the nine-state signed minimum with both seeds carrying](direct/REUSE.md#where-can-a-carrying-equation-fail) · [Native replay](direct/native/REUSE.md)

[What survives every finite list of right turns](direct/REUSE.md#every-finite-sequence-of-right-turns)

[Exactly which depths give each direct answer](direct/SPECTRUM.md) · [Two active extensions](direct/native/Spectrum.obl)

[Complete replay and branch receipts](direct/INDEX.md#complete-replay)

## Before choosing a view

[The three levels of comparison](before/README.md) · [Optimal finite recognition of construction trees](before/HISTORY.md) · [Uniform formulas on all extensions](before/UNIFORM.md) · [Evidence](before/INDEX.md)

[Native paths and star](before/native/README.md) · [When every two-probe test passes](before/native/STAR.md)

[Exactly what positive contexts can tell apart](before/DOMAIN.md)

[Sharp finite test for uniform XOR answers](before/THREE.md)

[Uniform multiplicities and the classification of positive closure](before/GEOMETRY.md) · [Lean scope](before/ORBIT.md)

[The linear space determined by the positive triangles and its one possible extra bit](before/ENVELOPE.md)

[Positive representability even when new probes can act](before/SEPARATE.md)

[How to read the extra bit and why even three adaptive questions fail](before/QUESTIONS.md) · [Native four-question decoder](before/native/SEVEN.md)

[Exact cost of every extra marking, with fixed or adaptive linear questions](before/QUESTIONS.md#all-connected-finite-starts)

[Cross-corpus source comparison](before/SOURCES.md) · [Combined verification and precise incremental receipts](before/INDEX.md#combined-replay-and-receipts)

## Internal access

[The extra bit and the participants](access/README.md) · [Symmetries](access/SYMMETRY.md) · [Minimum questions using attainable actors](access/ACTORS.md) · [Evidence](access/INDEX.md)

[One target, four recorded interactions and all 15 cases](access/native/README.md)

[Arbitrary prescribed outputs by old turn words, with one moving target](access/TURN.md)

[One final comparison, six verified turn words](access/native/WORD.md)

[What survives the symmetries of a witness](access/WITNESS.md) · [Permanent indistinguishability during reversible positive meetings](access/PORT.md)

[What every possible internal comparison test can recover](access/LOCAL.md)

[Two silent sums, same internal comparisons, opposite combined answers](access/native/RELATION.md)

[The intrinsic bit of a relation and the exact ambiguity criterion](access/RELATIONS.md)

[One fixed word on the positions alone for every property of connected tables of rank at least four](access/COMPILE.md)

[Five positions, one final reply, every ordering](access/native/FIVE.md)

[What can actually fire under the updated pairwise theorem](access/FIRING.md)

[One positive expression can certify a whole connected table](access/POSITIVE.md)

[Either answer by positive products alone on five roles](access/native/FIRE.md) · [Internal access receipts](access/INDEX.md#combined-replay-and-receipts)

## Is the bit forced into operation?

[Operational evidence](operation/README.md) · [Exact condition for eventual appearance of every construction](operation/FAIR.md) · [Verification and branch pins](operation/INDEX.md)

[Same performed positive histories, opposite bits](operation/TOGETHER.md) · [Five-role native test](operation/native/SYNC.md)

[Every individual and every compatible partner meaning](operation/TEN.md) · [Sharp sizes](operation/MINIMA.md)

[The exact first-act boundary for disclosure by performed acts](operation/BOUNDARY.md)

[Shortest history distinguishing any two tables, with reuse and disconnected inputs](operation/COST.md)

[Optimal 44-act prefix leaving just the intrinsic bit undecided](operation/LAST.md)

[Every individual has at least seven immediately decisive partners, indefinitely](operation/READY.md) · [Combined replay and receipts](operation/INDEX.md#combined-replay-and-receipts)

[Concealment with optimal balance at every prefix](operation/BALANCE.md) · [Verification](operation/INDEX.md#balance-and-sampling)

[The same table evidence after forgetting chronology, ancestry and repetitions](operation/SUPPORT.md)

[Equal total availability, and what separate role counts recover](operation/EQUAL.md)

[Sharp thresholds for identifying the ten-role table from role parities](operation/CENSUS.md)

[How many role parities can opposite intrinsic answers share?](operation/OPPOSITE.md)

[Conditional recovery under uniform sampling, and how many pairs actually fire](operation/UNIFORM.md)

[Matching all finite patterns of meaning contacts while the intrinsic bit stays hidden](operation/NORMAL.md)

[Positive probability of matching even the entire contact sequences of two independent runs](operation/CONTACTS.md)

[Short mean waiting time and a polynomial lower bound on rare delays](operation/WAITING.md)

[Continuation verification, updated source comparison and all nine receipts](operation/INDEX.md#continuation-replay-and-receipts)
