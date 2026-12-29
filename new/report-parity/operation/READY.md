# Every individual is one act away

After the [44 shared acts](LAST.md), **every individual on each side has at least seven different partners already present with whom it can reveal the bit immediately, in either order**. This holds at every subsequent stage, even for individuals made arbitrarily late. There is a pair of infinite histories where none of those revealing acts ever occurs.

The two histories still have every [recurrence property](TEN.md). Every individual repeatedly meets every compatible partner meaning in its own history. Even when both partner meanings are specified independently, every compatible combination recurs. The distinction is between meeting an individual and meeting another individual with the same meaning.

## Why a single act can settle it

Exactly two initial comparison tables fit the 44 acts. They are the [ten-position assignments](TEN.md) as tables. In the fixed six-site geometry the tables force opposite intrinsic bits under the global relation promise. Any subsequent act whose corresponding pair is silent on the other side eliminates the other table. Its occurrence alone suffices. Both operands can be ordinary earlier products, and no failed comparison has to be observed.

The 54 individuals present after those 44 acts supply a permanent collection of partners. For any of the 225 possible paired meanings $(x,y)$, filter this collection twice.

* At least seven members meet $x$ on the left and miss $y$ on the right.
* At least seven meet $y$ on the right and miss $x$ on the left.

[Immediate.lean](Immediate.lean) checks the two bounds over every joint value, checks distinctness of the 54 ordered trees and proves that all later individuals stay in the same geometry. [Ready.lean](Ready.lean) proves `Last.example_runs`. If a product had already been made in the history, its operands must have met in **both** histories. Therefore all these one-sided products are fresh. The original `Allowed` predicate holds in both orders on the indicated side. On the opposite side even the positive comparison fails. This uses the existing example with unrestricted permission for positive pairs. The pair of histories certifies that avoidance is possible. There is no added rule suppressing any of these products.

In fact the number of such partners grows without bound, uniformly over individuals. Fix a joint value and take an individual with a compatible value in each coordinate. Such an individual exists by full joint coverage. By recurrence it meets partners of the fixed value arbitrarily late. Each specific ordered product can occur only once, so infinitely many partners with that value must appear. There are finitely many joint values, hence eventually every value has at least any prescribed finite number of representatives simultaneously. For an individual of value $(x,y)$ choose a partner value $(x',y)$ with $x'$ meeting $x$, or $(x,y')$ with $y'$ meeting $y$. Self-silence in the unchanged coordinate gives the required mismatch. This last uniform growth argument is by hand.

## What is operational here?

The bit has consequences for what present individuals **can do next**. Those consequences can be abundant and persistent without a single occurrence being inevitable. Evidence in this study is a fact about which inputs fit the acts that actually happened. The transcript keeps every ordered tree and its original role tags. It omits the starting values and answers to comparisons that were never made. The full tables are different from the beginning. No internal reader, choice of partner, fairness rule or identification of possibility with occurrence follows from this example.

[Sources, finite checks and logs](INDEX.md)
