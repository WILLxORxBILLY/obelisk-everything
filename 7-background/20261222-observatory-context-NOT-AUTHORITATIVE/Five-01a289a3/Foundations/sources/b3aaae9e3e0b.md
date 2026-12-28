# When does generation force exchange?

[Rotate the five- and seven-mark examples](five.html) · [Lean](Once.lean) · [Finite checks](verify.py) · [Replay](replay.log) · [Earlier phase result](../generation-phase/README.md)

**The distinction between counting and admitting matters.** Counting equal results once allows all ten charges to coexist. A stronger rule about which charges may be active together forces an entire pentagon to exchange with its diagonals. The proof does not postulate replacement, cardinality conservation, an inverse or a second step.

## The Deduplication Theorem

In the earlier model a charge is an unordered pair of marks. Distinct charges are positive when they share one mark. The product of AB and BC is AC, their symmetric difference. This is a specific comparison geometry and product law.

1. **One copy of each charge.** Take the set of all ten pairs on five marks. Every generation returns an element already in the set. Set union counts it once. Its size remains ten.
2. **One copy of each comparison profile.** All ten rows in that table differ. For incident charges an endpoint charge distinguishes the two rows. For disjoint charges a link from one endpoint to the unused fifth mark distinguishes them. Quotienting equal rows still leaves ten.
3. **No dependence of any order.** Encode a charge by its two marked bits and sum by XOR. The five sides of a pentagon sum to zero because each mark occurs twice. Each side is already the sum of the other four. Thus complete linear independence would exclude the seed itself. The ten charges can be counted as four independent binary directions in their span without removing any charge from the table.

In particular AC and AB + BC have exactly the same answers to every comparison. One can identify these as two expressions for one value while keeping AB, BC and AC available. By **Obelisk.recovery_iff_constant_on_fibres**, the value cannot tell direct from composed in that example. A two-valued extra tag is necessary and sufficient only if the presentation is itself the target. See Turn.presentation. No presentation-recovery condition is used to force exchange.

## The One-Step Exclusion Theorem

Consider the alternative principle that an active charge may never be the product of two other simultaneously active charges. This is exclusion of a direct and a one-step composite presentation within the active set. It is a hypothesis about admissibility, stronger than identifying equal values. It does not require arbitrary independence or unique parents for each inactive product.

Let S be a simple graph of active charges and P(S) all products from S. The rule is S ∩ P(S) = ∅. It means precisely that S has no triangle. A single actual generation AB + BC = AC forces at least one of AB and BC out of the next active set if AC is made active. It does not specify which one, or require keeping either one. The theorem Turn.single formalizes this local constraint.

## The Pentagon Exchange Theorem

Start at ABCDE. Suppose all products of the current population become active together. This specifies which results are realized. Let T be the new active set. We allow arbitrary old charges to remain subject to the same exclusion condition.

    S      = AB BC CD DE EA
    P(S)   = AC BD CE AD BE
    P²(S)  = AB BC CD DE EA

The second product row is a simultaneous test of the candidate state, not a demand that a second event happen. For example AD and BD must be active. Their product is AB. Keeping AB would violate the rule. Rotating proves the same for all five old charges. The five diagonals form a triangle-free pentagon, so there is a valid outcome.

There are no other charges in the five-mark universe. Hence T = P(S). Equality of population sizes and inversion upon a second application follow by calculation. If an operation occurs again under this rule, the two ternary classes alternate by the earlier phase result. The choice of a first event, further execution and a physical clock are not consequences.

Even a demand for every product can be weakened in this particular case. If the output population is a deterministic function of the unmarked pentagon respecting every symmetry, then its set of diagonals is all or none by rotation. The appearance of just one new charge forces all five. Without that activation hypothesis, the empty output and unchanged seed are allowed as well. If a particular pivot, history or external choice breaks the symmetry, this argument need not apply.

## The Five-Cycle Criterion

Let S and W = P(S) both satisfy the exclusion principle. If W fails, no output containing all products can satisfy it. For the classification assume W ⊆ T ⊆ W ∪ S, so no unrelated charges are introduced. The exclusion of a particular old edge still holds if unrelated charges may be introduced.

**An old edge ab must disappear from every admissible full-product outcome exactly when ab lies on a simple five-cycle of S.**

Proof. An old edge can be added to W by itself exactly when its endpoints have no common W neighbour. Indeed any newly formed triangle must use that edge. Thus ab is excluded precisely when ab belongs to P(W). A common W neighbour z gives two paths in S, a–x–z and b–y–z. Along with ab these form the closed walk a–x–z–y–b–a. The five marks are distinct. Loops are excluded, the two endpoints of each path are unequal, and the remaining identifications x=y, x=b or y=a would give a triangle in S. Conversely a five-cycle through ab provides both paths. See Turn.five_iff, Turn.addOne, Turn.force and Turn.exactCriterion.

**Why only pentagons survive as connected examples.** A vertex of S with three neighbours generates all three edges among them in W, violating exclusion there. Thus every degree is at most two. See Turn.no_three. A five-cycle in such a graph is a whole connected component. It follows that every old link is forced out exactly when every component containing an edge is a pentagon. In the connected nonempty-edge case this derives five without fixing the number of marks beforehand. Isolated marks may be added. This is a classification of systems exhibiting forced exchange, not a proof that the world must exhibit it.

On seven marks, for example, the products of a cycle connect marks two steps apart. The ends of an old side have no common product neighbour. That side can stay. Demanding an anonymous symmetric output is a separate constraint and is deliberately omitted from this classification.

## What the rule does not select

For ABCDE and just the product AC, 24 subsets of old charges can accompany it without a triangle. Even if the three uninvolved charges remain, one may drop AB, drop BC, or drop both. For the earlier BC pivot producing AC and BD there are 20 legal supports, six invariant under the pivot reflection. The previous single-pivot turn is not uniquely forced. The full-product result exchanges one active population for another and does not establish the individual microscopic turn.

## Verification

Run sh check.sh in this folder. It checks the recovery source against the v7 original when present and runs Lean 4.36.0 with one job and warnings as errors. Lean checks the general five-cycle equivalence, the criterion for uniqueness, the degree bound, the local exclusion and the presentation test. The connected-component corollary is a written proof. Python enumerates every labelled simple graph on 1 through 6 marks and all pentagon retention masks. The SVG controls have DOM stub checks, without a browser rendering inspection.
