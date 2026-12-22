# Which comparisons can settle an outcome?

[Native exchange and realization](Native.lean) · [Recursive comparison](Recursive.lean) · [Kernel log](lean.log) · [Independent enumeration](compare.py) · [Exact brackets](check.log)

## Three different questions

A possibility report says which alternatives remain live. A numerical valuation compares collections of possibilities. A settled report says which questions are true of one realized alternative. These are different mathematical objects. We use the prior [unrestricted exchange](../origin/README.md), with no starting distribution or scheduler. The formal examples condition on a specified current shape.

## The exact difference between live and settled

Let A be a finite set of distinguishable alternatives and admit all yes/no questions about A. A report sends each question to yes or no. Require no on the empty question, yes on the exhaustive question and preservation of disjunction. These are semantic conditions on a report. Bare inequality does not posit a report or these conditions.

Native.support proves that a report answers yes precisely when the question contains a live singleton. Thus a normalized report of this type represents some nonempty subset S of A. If S contains a and b with a different from b, the question “a?” and its opposite can both receive yes. If S consists of one alternative, opposite questions always get opposite answers. Conversely Native.point proves that respecting negation forces evaluation at a unique point. No numerical weights occur. Native.noFixed shows that exchanging two live alternatives cannot preserve a settled report on that pair. The proof characterizes what it means for these answers to be settled. It does not turn a support into one of its members.

Example: three continuing positions. On the path P with middle 0, 0 acting on 1 closes the triangle T. The opposite contact 1 acting on 0 leaves the comparison graph unchanged. Both contacts are legal. Before the event, the complete language of possible finite moves and the complete current table coincide in the two cases. Any recursive comparison initialized from those data and any function of its entire sequence therefore coincide too. The target “does this contact yield T?” differs. Directly by Obelisk.recovery_iff_constant_on_fibres no such reading suffices. On this pair one bit is necessary and sufficient and any supplement works exactly when its values differ (Native.gap). Supplying a realized next table would already supply evidence of an event. The previous [four-move construction](../origin/README.md) also gives alternatives with visible changes in both cases.

## Starting from matching, with no input weights

For three positions, a directed contact toggles the recipient's relations to the actor's other neighbors. At T every one of six moves produces P. At P two moves produce T and two produce P. Native.shapeRules and Native.counts verify the actual update on named positions. Among paths we identify the endpoint shape up to relabeling, while in the first calculation different directed histories still count separately. Holding the graph unchanged counts as a move.

Consider bundles of equal-depth histories. Record the numbers x and y ending at T and P. Expand every history by every legal next move. More generally, write this operation as

    F(x,y) = (s y, s (m x + y)).

Here m=3 and s=2 for directed histories. All arithmetic in this next test is on natural numbers.

**Matching rule.** A fits strictly inside B if after some common finite number of expansions every history in A can be injected into B preserving ending shape, leaving at least one unmatched history in B. The test compares two integers per bundle. It uses no weights. It treats different histories ending at equivalent positions as exchangeable for this comparison. A choice to count histories separately and to compare them by this rule is extra structure.

Put t=(√(1+4m)−1)/2. For positive integers m,s, Lean proves

    A fits strictly inside B  iff  t A₁ + A₂ < t B₁ + B₂.

For the proof, t(t+1)=m, so V(x,y)=t x+y multiplies by s(t+1) on expansion. Strict fitting forces strict numerical order. Conversely the second expression W(x,y)=−(t+1)x+y multiplies by −st. When V(B)−V(A)>0, after finitely many expansions it exceeds the absolute W difference because t+1>t. Subtracting and adding those inequalities shows both coordinate differences are positive. See Recursive.criterion. The comparison also detects equality as neither side fitting strictly inside the other.

### A unique normalized number

For a bundle E inside a nonempty total U, test every pair of natural numbers a,b by matching a copies of U against b copies of E. Copies here are formal disjoint repetitions of a count, with no repeated physical preparation.

    a copies of U fit strictly inside b copies of E
        iff a < b V(E)/V(U).

The full list of Boolean answers determines exactly one nonnegative real number. Between any two candidates some such integer test separates them. Lean proves both representation and uniqueness in Recursive.ratio and Recursive.unique. This constructs the number from finite comparisons. No assumption of probabilities or optimization enters the matching test.

At depth n from a fixed starting shape S assign the bundle E the number

    V(E) / ([s(t+1)]^n V(S)).

It is nonnegative, additive on disjoint bundles, normalized on all histories and unchanged by extending all included histories by one step. See Recursive.add, normalized, scaling and preserved. In particular it is a consistent probability assignment on finite histories. To see uniqueness among normalized consistent assignments that give equal mass to every equal-length history of the same ending shape, any matching of repeated bundles gives a weak inequality on their masses by additivity and refinement. If a mass differed from the displayed value, strictly separate the two numbers by a rational threshold. The matching then forces the opposite weak inequality, a contradiction. This last implication is a written argument. The Lean theorem proves uniqueness of the real representing the strict matching tests. No Markov assumption is needed.

For infinite paths one can assign the root the unit half-open interval and recursively split each interval into child intervals of the prescribed lengths. A point determines a unique nested sequence of choices. Transporting length gives the same cylinder probabilities. This is a mathematical representation of the extension. It supplies no actual point. The formal checks concern finite histories.

## Which alternative is counted?

From P the resulting triangle weight is t/(t+1). The same recursive matching rule gives different values under different distinctions.

| What counts as a separate next alternative | T gives (T,P) | P gives (T,P) | Triangle weight from P |
|---|---|---|---|
| Ordered contacts | (0,6) | (2,2) | (7−√13)/6 ≈ 0.5657414541 |
| Distinct named successor tables | (0,3) | (1,1) | (7−√13)/6 ≈ 0.5657414541 |
| Distinct successor shapes at every step | (0,1) | (1,1) | (3−√5)/2 ≈ 0.3819660113 |

The first quotient removes the same factor at both shapes, so it cancels. The second changes the relative branching. Recursive.split and Recursive.distinct prove the formula and strict inequalities around 1/2. The independent script computes the three matrices from neighbor sets, then brackets the weights with integer counts through 40 expansions. It does not fit the algebraic formula.

Even with the directed alternatives fixed, giving each immediately legal contact equal weight is a consistent, renaming-invariant, full-support alternative. It assigns 1/2 to the triangle. It fails the equal-depth endpoint condition. From the same named path, two leaf actions leave it unchanged with weight 1/16, while closing the triangle then restoring that very path gives 1/24 for one specified such word. Both words have the same length and endpoint. The comparison rule equates them. Bare otherness permits both weighting conventions. No numerical assignment by itself selects an actual event.

## Verification

Run bash replay.sh here under Lean 4.36.0 with one job and warnings as errors. It reads the existing v7 Recovery and mathlib modules without building v7. No literature priority is asserted. The finite report result and the two-eigenvalue calculation are elementary mathematical arguments applied to this exchange system.
