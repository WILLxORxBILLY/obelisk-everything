# What remains of a history in its possible futures?

[Future comparisons](Futures.lean) · [Classification of weights](Weights.lean) · [Kernel log](lean.log) · [Independent checker](check.py) · [Results](check.log)

## An exact quotient without counting histories

Fix a current three-position path P. Use the [previous unrestricted directed exchange](../actual/Native.lean) on an adjacent ordered pair. An event reports one comparison, namely whether the table changed. Write 0 for unchanged, 1 for changed. No actor, position name, degree, multiplicity or clock time is included. This experiment does require being able to distinguish an event with no visible change from no event. It describes possible continuations, with no requirement that a participant actually test them all.

For a legal history h, let F(h) be the set of all finite strings w such that hw is legal. Histories are distinguishable by subsequent tests precisely when a string belongs to one set and not the other. If the sets agree, they still agree after any shared continuation v, because w is then tested by asking about vw. Hence no recursive processing of these answers separates them. Any summary predicting all such answers must distinguish different F. This argument applies to any language with these observations.

In the native system the two predictive states emerge from this test. A path permits an unchanged contact by a leaf or a change by its center. A triangle T permits only a change. In the first case 0 preserves P and 1 leads to T. From T, 1 leads to P. Thus 0 alone as a future test separates P and T. All paths, regardless of their middle slot, admit exactly the same subsequent strings. Lean proves the native reduction and all-depth equivalence in stepLaw, exactLanguage, quotient and histories. By Obelisk.recovery_iff_constant_on_fibres, minimal shows that every sufficient summary recovers this two-valued state. Starting at P it is parity of changes.

The available comparisons matter. If the same ordered pair can be addressed across continuations, its one-step legality reads a table entry. Then equality of all future answers is equality of named tables (named). If no distinction at all is observed except whether some further move is possible, both shapes can continue forever. Otherness alone supplies no demand for a specific observation scheme.

## All consistent predictions using these states

Let u(h) be the mass of histories beginning with h. A law assigns one to the empty prefix, zero to impossible prefixes and nonnegative masses satisfying u(h) = u(h0) + u(h1). This tests proposed probability assignments. No probability enters the derivation of the states.

Require positive mass on every legal prefix and require the same conditional predictions for every pair h,k with F(h)=F(k). For every w this means u(hw)u(k) = u(kw)u(h). Lean's freeParameter proves that the entire class is indexed by one freely variable p in (0,1). At P the next change has probability p, and at T it has probability one. Every p gives exactly the same support at all depths. Conversely, every legal path-state history has the same future as the empty prefix, so its conditional next change has the same probability p. At a triangle the change is compulsory. This determines all finite prefixes by recursion. No prior Markov assumption is needed.

## Why equality of the past's weights fails

Future equivalence governs predictions conditional on being there. It cannot generally equate the masses of getting there. Even for disjoint prefixes no such unconditional law exists across all lengths (noTimeless). The prefixes 0, 11, 110 and 1111 all return to P. Each of the last three is disjoint from 0. Equating each with 0 gives a common mass q. But 11 partitions into 110 and 1111 because the move after 111 must change. Thus q = 2q. Meanwhile 0 and 11 exhaust all possibilities, so 2q = 1.

## Exactly one local extra condition suffices

Discard the earlier [matching rule](../actual/README.md), the predictive assumption and even the assumption of positive mass on every legal prefix. Impose only the probability identities above and one repeated local condition at every path-state prefix h:

    u(h00) = u(h11).

The first option stays twice. The second changes twice. They have the same duration in counted events and the same future, but their intermediate distinctions differ. Equality of their weights is an additional condition.

Here is the proof for arbitrary dependence on the past. Put f(n) = u(h followed by n zeros). The condition and compulsory departure from T give f(n) = f(n+1) + f(n+2). Let r = (√5−1)/2. Then r²+r = 1. The discrepancy d(n) = f(n+1)−r f(n) satisfies d(n+1) = −(1+r)d(n). Since all f(n) lie between 0 and f(0), a nonzero discrepancy is impossible. Thus every path prefix assigns fraction r to staying and 1−r to changing. The resulting law satisfies the equality. See returnEq, proportional, forcedLaw and characterization.

The unique conditional value (3−√5)/2 coincides with the former anonymous-shape calculation. It comes from the additional equality. Without that equality even p = 1/2 passes every predictive test, but gives weights 1/4 and 1/2 to 00 and 11.

The formal statements are about coherent finite prefix probabilities. The distinction persists on infinite histories: recursively partition a unit interval into subintervals of the specified child masses. The resulting infinite sequences carry those prefix probabilities under interval length. No physical sample point or outcome is selected by that construction.

Run bash replay.sh in this directory. The proof imports the native three-position exchange definitions and prebuilt mathlib. It does not import the older matching theorem. The independent checker enumerates prefixes through 16 events and checks three distinct laws by exact rational arithmetic. The golden value is also checked numerically and proved exactly in Lean. No prior-art priority is claimed.
