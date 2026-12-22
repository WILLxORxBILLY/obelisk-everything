# When can the same message serve several readers?

[General Lean proof](proof/Release.lean) · [Axiom report](proof/Release.log) · [Calculations](proof/privacy.json) · [Constructive lower and upper certificates](proof/storage.json) · [Interactive cases](index.html#release)

## Exact theorem

Choose a domain X. In one state x the encoder observes S(x). Reader d starts with R_d(x) and is authorized to learn Q_d(x). A single deterministic message L must satisfy the following three conditions on all pairs of cases.

1. Equal S implies equal L. This characterizes computability as a function on attained readings, with no efficiency promise.
2. At fixed R_d, equal Q_d implies equal L. This forbids an additional distinction.
3. At fixed R_d, equal L implies equal Q_d. This permits recovery.

Call a pair forced equal if it has equal S or if some reader has both the same view and the same answer there. Take the symmetric transitive closure, including the diagonal. Mark a pair as a conflict when some reader has equal view and different answer.

**A legal message exists with an unrestricted alphabet if and only if no conflict has its two ends in one forced class.** A specified finite alphabet suffices exactly when the graph of classes, with an edge for each conflict, can be colored with that many labels.

Every legal message is constant on forced pairs, hence on chains of them. Therefore it cannot separate an internal conflict. Conversely assign to x its entire class. The assignment is constant on encoder fibres and on each authorized view-answer fibre. Equal class and equal view force equal answer by the absence of conflicts inside a class. A coloring may merge classes only when no conflict requires different colors, which proves the second claim. On arbitrary infinite domains the class construction is mathematical. The finite algorithm below supplies actual tables.

The [Lean file](proof/Release.lean) proves necessity by induction on chains. Sufficiency uses characteristic predicates for classes. Its axiom report includes propositional extensionality and quotient soundness, with classical choice also reported for the fixed-alphabet equivalence. The proof concerns deterministic observations and a stated distinction ceiling. An information policy has to specify whether a proof object, a presenter’s identity or a refusal is itself an authorized answer.

## Three failures worth keeping separate

**Study 59, ownership.** The rows A only, B only and both give first-owner availability 101 and second-owner availability 011. Both questions start with pooled success 111. The first forces 0∼2 and the second forces 2∼1. Yet 0 and 1 must differ. The two reader groups {0,3} and {1,2} can each use one bit. The [stored construction](proof/stores/Store59.obl) uses three states. Its partitions are first-occurrence ranked, so label 0 need not mean false.

**Study 40, price of the ceiling.** Recovery alone admits a two-label index 0110. Rows 2 and 3 must be glued for the second reader, and the conflicts are 0–2, 1–3 and 0–1. After gluing those conflicts form a triangle. The one-message solution 0122 requires three values. Even with separate releases a two-state custodian cannot work. Its only conflict-respecting partition up to renaming is 0110. The required equality on 2 and 3 then makes the second output constant on both states, losing 0 versus 1. [Native circuit](proof/stores/Store40.obl)

**Study 46, provenance.** Cases `secondHigh` and `changeDown` give the same pooled present readings but disagree about whether a change occurred. A new successful challenge can reveal capability while leaving previous use undecided. No function of those present readings can supply the required distinction. Capture the event when it occurs or obtain an independent attestation. [Model](../BlindSpots62/models/46.obl) · [Conditional construction](proof/stores/Store46.obl)

## How the calculations were done

The [62 bound tables](proof/cards.json) include expressions of several types. The [solver](proof/privacy.py) reconstructs each original failed `covers` request, checks its actual columns, and draws conflicts on pairs of rows. It tests the transitive equality requirement and colors the quotient by bounded backtracking. It enumerates reader partitions by requiring the next group to contain the first remaining demand. Its objective is fewest groups, then the sum of their rounded widths, then a stable order. A group is a set of requests that may share one label. This problem assumes each request receives only its assigned label.

A [second algorithm](proof/handoff.py) enumerates all set partitions of the demands directly, checks the resulting minimal group counts and validates the supplied chains of contradiction. The [62 release tables](proof/offers) check recovery and its converse for all 175 readers. They take a label as given. The [62 direct encoders](proof/encoders) go further. Their code selects a smallest subset of the named input fields for each fixed vector, builds a decision tree, and lowers it to XOR and AND with explicit constants. The original assignments use 44 one-field, 35 two-field, eight three-field and four four-field implementations. The 97 output bits agree with independent table targets.

A selected input field can be a tuple. Each field is ranked by order of first occurrence and expanded into binary planes. For a fixed desired vector, a subset works exactly when it distinguishes every pair that the desired vector separates. The generator searches by increasing cardinality. This minimizes **field count for the fixed vector** within the supplied menu. It gives no minimum for sensor cost, gate count, physical wire width or all possible alternative encodings.

Twenty-four models need more information than their pooled views. The supplied supplemental observation named `acquired` in those models is an assumption at the input boundary. The generator uses it where necessary. In an actual deployment even the pooled observations need permission and a preparation plan. A compiler must return an unmet acquisition obligation when a required observation cannot be produced lawfully.

## Why a trusted store needs 87 bits here

Let W be retained after acquisition. Each group’s output must be a function of W alone once its group is named. A same-view conflict for any reader forces different W. Every exhibited clique therefore bounds the number of stored states from below. A successful tuple of releases provides an upper bound by storing just the tuple index.

The concurrent [Observatory calculation](../ActiveObservatory/Grand.md) improved study 61. The old two channels used all four pairs. The alternatives 0100 and 0101 use only three. A new [native implementation](proof/stores/Store61.obl) computes W = 0102 from the declared inputs, then both outputs from W. This improves the product by a factor of 3/4 over the first assignments, although its rounded width stays unchanged.

I independently fixed the clique colors to remove redundant permutations and tried all smaller proper store assignments in the five cases where the clique alone did not meet the upper bound. Within **one demand at a time**, close equal W and equal (R,Q). An internal conflict kills that candidate even if every reader gets its own message. Studies 2, 32, 40, 43 and 58 reject respectively 1, 2, 1, 1 and 1 complete candidates after symmetry and conflict pruning. All other lower bounds meet the construction immediately. [Search and certificates](proof/storage.py) · [Witnesses](proof/storage.json)

The resulting alphabets are 31 binary, 21 ternary, nine of size four and one of size sixteen. On the full Cartesian product of the preparations, all combinations must be representable. This product argument also works if a central encoder sees the whole product, provided each reader’s initial view and authorized answer are local to its study and its output is decoded from the store and its fixed request only. Holding that study fixed holds (R,Q) fixed. The ceiling therefore makes its output independent of the other studies. The local output tuples range independently. Since the store must determine the entire tuple, its cardinality is at least the product. Mixed-radix storage attains it.

~~~text
2³¹ × 3²¹ × 4⁹ × 16 = 94,218,485,574,389,148,602,597,376
2⁸⁶ < product < 2⁸⁷
~~~

| Different contract | Fixed bits |
|---|---:|
| Pooled prior readings and just enough supplemental data to acquire answers | 25 |
| First demand chosen in advance per study | 66 |
| Worst separately preselected demand | 67 |
| Late reader, unrestricted recovery label | 84 |
| Trusted state for strict releases, packed jointly | 87 |
| Same state alphabet, rounded per study | 95 |
| Each of the 91 binary-coded release fields rounded separately | 97 |

The first four rows come from [the earlier bank](../BlindSpots62/Findings.md). Labels counted there may reveal extra distinctions. No row measures private archive size, expected compression rate or the number of bits one reader must receive. If inputs are correlated, other side channels are available, output reconstruction can use extra side information, or the license authorizes joint evidence, recompute.

The [new storage programs](proof/stores) derive W and then L. Only after the outputs are defined do they introduce the verification targets. The [542 checks](proof/Storage.lean) consist of 95 stored bit comparisons, 97 output bit comparisons and 350 directed recovery judgments. Both the native interpreter and the Lean projections passed. The derivation of the input encodings and binding of external evidence remain visible host responsibilities.

## Composition across time

For a sequence of interactions, include all observables in the release. If two worlds have the same initial reader information and same authorized transcript, every visible prefix must agree. Under a fixed reader strategy, if each next visible message is a deterministic function of that prior visible prefix and the authorized answer prefix, equality follows by induction. Conversely a differing first visible prefix on equal authorized histories witnesses excess disclosure. A separate recovery decoder must reconstruct the promised answers to the required deadlines.

An illustrative failure is a receiver permitted one value from A. An implementation sends that value correctly but also reports whether B competed. If the permission excludes B, two otherwise equal authorized worlds differ in their receipt. The content test passes while the transcript test fails. A varying refusal, source identity, response length or timing can have the same effect. Either include it in the authorized view, hide it with an actual mechanism, or refuse the stronger claim. Pairwise one-step tables alone give no guarantee for arbitrary interacting owners or colluding audiences.
