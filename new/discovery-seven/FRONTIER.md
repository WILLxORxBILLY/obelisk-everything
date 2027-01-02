# The full price of suppressing eighth turns

Let r be the allowed long-run fraction of trials **reaching** turn eight, including any trial that continues beyond eight. Keep the [same joint cap and input process](THEOREM.md). For limiting expected averages the exact minimum mean is

    F(r) = max(g₀, h₁ − q₁r, h₂ − q₂r)     for r ≥ 0.

All five constants are [rational](evidence/frontier.json). The points list gives (mean, frequency) and prices gives (q, h). The following values are rounded.

| Controller | Mean turns | Events per million | Replacement relative to A |
|---|---:|---:|---|
| [A](../discovery-exact/evidence/plan.txt) | 2.8913224024236546 | 7.6480651453 | none |
| [M](middle/plan.txt) | 2.8913231847647203 | 2.8819570035 | 2936 |
| [B](evidence/plan.txt) | 2.8913265666447314 | 0 | 2936 and 759 |

From A to M costs **0.16414672988188084** turns per prevented event. From M to B costs **1.1734665045799983**. The last events cost over seven times as much to eliminate. This is a change in the marginal price of risk. It cannot be inferred from the ratio between A and B.

## Finding and proving two supporting lines

[Exact row evaluation](prices.py) simultaneously solves the turn and indicator equations of each policy. The only two changed rows of A and B suggest testing the intermediate policy. At each adjacent intersection q the two policies have identical gain h and all 89 relative prices b for the cost turns + q times the indicator. This equality alone tests just the proposed rows.

[The global comparison](toll.cpp) tests **every** competing controller via the [third-turn relaxation](THEOREM.md). Keep the same joint budget in the late branch and remove the cap on remaining turns. Reserve four independent hits. A miss or move consumes one unit from the residual budget. The extra variable counts the remaining untolled moves, initially four after movement three. A move at zero pays q once per surviving support and enters a permanent paid state. A split inherits the counter on both branches. At a known support the shortest feasible completion minimizes price, since exit prices differ by less than one turn and q is nonnegative. Its movement count is read from the interval between consecutive integers after subtracting the minimum exit price. Discarding the toll in the early groups and in the free-information bounds can only reduce the lower estimate.

The [first](evidence/toll1.out) and [second](evidence/toll2.out) runs cover 89 starts each. Five need refinement at each price. They visit 20,372 and 52,381 memoized priced states respectively. Columns give the root, candidates scanned and tried, scaled target and initial shortfall. The run fails on any surviving shortfall after refinement. Thus, conditionally on any legal history at i, with T turns and next start J,

    E[T + q 1{T ≥ 8} + b(J)] ≥ h + b(i).

Sum over trials and divide by their number. The endpoint vanishes. Apply both inequalities and the [unpriced comparison](../discovery-exact/THEOREM.md). No choice of future prices or terminal distribution is imposed on a competitor. In particular q₂ also certifies the seven-turn lower bound if only zero *limiting* frequency is required.

## Matching all budgets

Each adjacent pair attains its shared inequality at equality. [M was built](middle.py) by a single row substitution and [checked on signed inputs](middle/signed.log). To interpolate, use blocks of lengths 1, 2, 3, … and run the desired two policies for fractions α and 1−α in each block, rounding the first length down. Carry the actual frame across switches. Both policies accept every retained boundary. Their fixed-policy turn and event equations bound the expected error per segment by the respective bias spans. Switching, rounding and the unfinished block therefore cost O(√N) in N trials. Bounded martingale differences also give the same limiting averages almost surely. Use B alone for hard elimination, including the cold start. Use A alone above its frequency.

## Forcing the selector

[The finite comparison](selector.py) forms six pairwise expenditure probes on all four combinations of the two row changes. It partitions nonnegative rational tolls by every crossing and samples the points and open intervals, breaking exact ties toward fewer events. Affinity makes those comparisons exhaustive for real tolls as well. The original finite core selects two probes by minimum repair. [Native Obelisk](selector/Toll.obl) proves coverage, refutes both single deletions, derives both patch bits and verifies their nesting with force, other and change. [Rules](selector/rules.json) select 2936 at q₁ and also 759 at q₂. Three distinct answers require at least two binary observations. This synthesis is relative to the supplied comparison language. The global inequalities justify the resulting three answers beyond that language.
