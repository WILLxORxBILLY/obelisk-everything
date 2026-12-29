# A fixed display forces a tradeoff without choosing a winner

[Lean threshold proof](Survival.lean) · [One pair in Obelisk](Choice.obl) · [Checks](Survival.py) · [Local output](replay.log)

The previous [turn result](Components.md) varied the retained record. Here fix the initial expression, the update law, the observable display, the permitted tests and even the instruction to continue forever. Only the history varies.

Use the [pending majority model](../occurrence/Majority.md) in framework-20261223/checks/pending/F22Enacted.lean. Take a binary nondegenerate alternating space V of size N ≥ 4, one copy of each meaning at birth. A positive act retains a new product x and all previous things. Every nonzero x is available at every stage. Y is the complete display of probes other to strictly more than half the population. Put D=N/2. The initial excess m(y) of positive over negative votes is zero at each nonzero probe y. A product x changes it by 2B(x,y)−1.

The distinctions compared here come from the archive's own batch construction. For each nonzero y compare two continuation words on the **same** population:

* Read the display immediately.
* First perform the full batch by y, then read the display.

The batch turns each original thing other to y once. It adds D to m(y) and zero to every other nonzero margin. The order inside it has no effect. Initially these two tests give the empty display and the singleton {y}. Say the distinction at y **survives** when the two tests still give different displays. These are counterfactual tests at each stage. Testing all of them does not itself consume the population. They are a specified, symmetry-respecting family of distinctions among continuations. No assertion that the primitive calculus privileges this family is needed.

## The exact first step and the exact infinite condition

[Survival.band](Survival.lean) proves that the distinction survives exactly when

    1 − D ≤ m(y) ≤ 0.

[Survival.first](Survival.lean) proves that after a first product x survival is exactly B(x,y)=0. Thus every first act keeps D−1 of these distinctions and merges the other D, whichever nonzero product was made.

**Theorem.** A specified set E of these distinctions can be kept simultaneously at every finite prefix of one infinite legal history iff its probes span a proper subspace of V. In fact every permissible first product for E admits such an infinite extension.

*Necessity.* The first product must be nonzero and silent to all of E, hence to their entire span. If that span has dimension k there are exactly N/2^k − 1 choices of first product.

*Sufficiency.* For E empty any positive sequence works. Otherwise write W=span E and R=|W|, so 2 ≤ R ≤ D. The restrictions B(v,–) to W realize all R linear forms on W by nondegeneracy. Choose one nonzero product for each form. For the zero form use the specified permissible first product, which lies in W-perp.

Use R/2−1 copies of this zero-form product as preparation. Then cycle through the R representatives forever, starting each cycle with the zero-form product. Even when R=2 the first product is as specified. For each nonzero y in W the cycle contains exactly R/2 votes each way and starts with a negative vote. The partial sums within one cycle lie between −R/2 and R/2−1. Add the initial offset 1−R/2. Every margin of interest stays between 1−R and 0, including preparation, and resets at the end of each cycle. This proves indefinite simultaneous survival. ∎

**Consequences.** The maximal sustainable families are precisely the nonzero points of the hyperplanes x-perp. Each family forces a unique first **product**, though multiple acting pairs can yield it. Conversely all N−1 alternatives are realizable. For N=4 there are three initial distinctions. The first act keeps exactly one, and each choice can last forever. For N=16 the first act keeps seven of fifteen. Even every collection of three can survive together, but a specified four forming a basis cannot.

**Why a unique intrinsic priority is impossible here.** A deterministic choice based solely on the unmarked comparison structure must respect renaming by every symmetry of that structure. Symplectic changes of coordinates fix the initial population, preserve the action law and carry each display and batch test to its renamed counterpart. They act transitively on nonzero products, hence on the maximal families. To see transitivity, pair any specified nonzero vector with one other to it and complete the pair to a symplectic basis. Map between such bases. No single maximal family is fixed by every symmetry. In fact the only invariant subfamilies of the initial tests are empty and full, and full is unsustainable. An invariant rule may keep the entire set of alternatives. An external designation, a literal ordering or another asymmetry could select one, but is additional information for this test.

## What a commitment forces even without probabilities

Choose a maximal family W minus zero, where W=x-perp and |W|=D. If all of it survives forever, group products by their form f on W. These classes are the pairs {v,v+x}, omitting zero, so the zero-form class is just {x}. Write c_f for occurrences of class f in any interval of L acts. For nonzero y in W write Δm(y) for the margin change across the interval. Character orthogonality gives

    D c_f = L − Σ over nonzero y in W of Δm(y) (−1)^f(y).

Indeed each step of class g contributes (−1)^g(y) to the negative margin change. Summing against (−1)^f(y) over all y gives D for g=f and zero otherwise. The y=0 term accounts for L.

Since each protected margin stays in [1−D,0], every interval satisfies

    |D c_f − L| ≤ (D−1)².

Every class must appear in every interval of (D−1)²+1 acts. Its limiting frequency is 1/D on **every** successful history. No random sampling or fairness rule is assumed. At least D distinct products have to appear. The construction above achieves exactly D, and D is also the shortest possible eventual period in product classes, since every repeated period must give each class the same integer count.

Thus a particular choice of distinctions really does force irreversible changes in the population and loss of future options. It does not specify all the products or their order.

## Even maximizing the remaining options leaves a choice

As a separate optimization, among paths protecting the chosen maximal family, maximize how many different whole displays stay attainable forever. This is a count of options, not a probability. By [the reachability theorem](../occurrence/Majority.md), if S is the set of products ever used, a display A survives as an option iff

    (span A)-perp is disjoint from S.

S is finite and eventually stops growing. Unavailability is permanent. The optimal sets S are **exactly** the D sets P(z) of all products other to z, where z lies outside W. In this case the surviving options are precisely those A with z in span A. In particular each optimal choice keeps a different single yes answer attainable. No second singleton stays attainable.

*Proof.* S contains x and meets every other class {v,v+x} by the frequency bound. A subspace avoiding S therefore projects injectively to V/span(x). For each subspace of that quotient there is at most one avoiding lift. The zero vector must lift to zero, and each nonzero quotient element has at most one remaining representative. The number of candidate displays having a given orthogonal subspace depends only on its dimension, since it counts the subsets spanning its perpendicular. Each weight is positive. This bounds the option count by the sum counting one lift per quotient subspace.

For z outside W, P(z) meets each class exactly once. Its complement in V is the hyperplane z-perp, which projects bijectively to the quotient. Every lift bound is attained and the cycle construction realizes this S. Conversely equality requires a lift of the full quotient. Such a lift is a hyperplane missing x, with exactly the one permitted representative in each class. Its complement must be S, hence S=P(z). Orthogonal complementation gives the stated test for A. ∎

There are still D equivalent choices even after fixing x. For any z,z′ with B(x,z)=B(x,z′)=1, map the symplectic basis beginning with x,z to one beginning with x,z′. This symmetry fixes x and the protected family as a set.

## Scope of the word “survive”

These results concern present visibility of the two specified continuation answers. Loss here can be temporary. Any one such distinction can later be revived by shifting its probe margin back to zero with appropriate votes. In contrast the set of attainable whole displays can only shrink. The complete F22 state remembers the product counts, so two distinct cumulative counts remain distinct under any common suffix. These are different tests of survival.

There are even distinctions that every possible first act must erase. Compare the empty suffix with one copy of **every** nonzero product. Initially every nonzero margin is 0 versus 1. Any first product shifts each coordinate by +1 or −1 in both displays, yielding identical yes sets. The batch family above is instead a case where the *number* of losses is forced but no particular member must lose.

## Verification

[Survival.lean](Survival.lean) proves the interval and first-product equivalence for actual legal histories and the imported batch and majority view. The latter theorem assumes a batch of length at least two, true here. It uses Lean 4.15.0 with propext, Classical.choice and Quot.sound, no new axioms or holes. The span, symmetry, frequency and optimization proofs are written. [Survival.py](Survival.py) reconstructs positive products and batches from the pair law, checks all 8 and 32,768 families on one and two planes, and tests all minimal representative choices and their exact display counts. For N=4 the two optimal supports per first choice keep 5 of 8 displays possible. For N=16 each first choice has 8 optimal supports, each keeping 31,905 of 32,768 displays possible. Across first products the latter test checks 1,920 representative choices. Any larger support loses a display by [Persistence.recover](../occurrence/Majority.lean).

[Choice.obl](Choice.obl) checks the three first products in the small model. The data columns are verified in Python. The evaluator accepts all eight judgments and rejects each individual reversal. See [replay](replay.sh) and [output](replay.log).
