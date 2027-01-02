# Fixed versus adaptive acquisition

[Adaptive proof](STATE.md) · [Exclusion](obstruction.py) · [Search](panel.py) · [List](state/panel.log) · [Native check](state/Fixed.receipt.json)

An exact fixed panel works **if and only if** the selected points on each support span that support. Necessity follows by flipping a sign character trivial on the selected span. For sufficiency, take the span of all hits to identify the support and use their signs on a basis. This distinguishes the states even without a supplied support oracle.

## A growing gap

In rank r there are (2^r−1)(2^(r−1)+1) singular nonzero points. Count pairs (u,v) with u·v=0, then remove zero. Each support has 2^r−1 points and by transitivity each point belongs to the same number of supports. Summing required ranks gives

    minimum fixed ≥ r(2^(r−1)+1)
    minimum adaptive worst ≤ 10·2^(r−3) + 3 − r   for r ≥ 4.

Thus the ratio is at least (2/5)r for r ≥ 4. The same exact scalar observations give an unbounded advantage from adapting the next expenditure. This extension assumes all singular coefficient locations can be accessed and ignores routing. Only rank four has the native three-turn check here.

## Why 36 fails

Every singular point lies on 30 of the 270 supports. At equality every support must meet the panel in a basis. Fix one support and its chosen basis P by isometry. This normalization is valid for the unrestricted lower bound because any ordered basis of a maximal singular subspace extends to a hyperbolic basis. Signs play no role in this test.

For each x in P the 30 supports through x give 30 planes modulo x. Their 35 possible nonzero quotient points are pairs {y,y+x}. No pair can be entirely selected, since it lies with x on a support. Mark a quotient point when exactly one lift is chosen. On each plane exactly three marked points must form a basis. On the starting plane these marks are prescribed by P.

The [checker](obstruction.py) enumerates independent triples plane by plane, restricting each successive choice by every mark and absence already set. It retains **24** compatible patterns for each x. Each absent pair excludes both lifts. Each marked pair is a binary exclusive choice. Merging the four sets of constraints, propagating those choices and rejecting contradictions leaves [24, 288, 1728, 5184](state/obstruction.log) partial assignments by stage. For each survivor reject if any support already has more than four selected or can no longer span using every available point. Branch on either value of an undecided lift when needed. Any viable branch reaching 36 would abort verification. None does. This is finite Python exhaustion, with the transitivity argument external. It excludes 36 even allowing all 135 axes.

## Upper bound and cost

[Generator](panel.py) maintains the span on every support and chooses a column increasing the largest number of ranks, with seeded tie breaking. In 12,000 restarts over the 129 accessible columns it found a 39-column solution on trial 11740 counting from zero. Native refutation of every deletion failed on axis 44. Removing it gives 38. This uses standard submodular rank coverage. Discovery is heuristic. The certificate is checked directly on 4320 distinct transcripts and by native covers with each of 38 single deletions failing. Irredundancy does not settle 37. The first exploratory restriction to four disjoint nine-point sets through a particular first set had failed. That restriction supplies no bound.

Each fixed run reads 38 coefficients against adaptive worst 19. A fixed device can parallelize and install fewer locations than the 70 used across adaptive paths. A 459-entry adaptive table, control, extra locations and state maintenance must be charged. At a common marginal read price p and additional adaptive setup cost C over a particular fixed implementation, query savings alone recover C after at most ceil(C/(18p)) cases for C ≥ 0 and p positive, assuming equal other running costs. The actual break-even requires reset, access, control and preparation prices. No time advantage follows from counting reads alone.
