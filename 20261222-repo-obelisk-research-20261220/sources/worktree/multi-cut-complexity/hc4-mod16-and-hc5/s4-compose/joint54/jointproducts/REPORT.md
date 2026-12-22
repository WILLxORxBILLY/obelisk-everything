# A common gate bank at gap six and above

[Map](Map54.html) · [Counts](tally.log) · [Surviving placements](open.json) · [Kernel proofs](Probe.lean) · [Audit](audit54.log) · [Replay](replay.sh)

## What is forced

Conditional on the [normalized prefix ledger](../../joint48/ledger48.json), the [exterior moment expansion](../../joint83/five/RESULT.md), and the [previous raw orbit and gap computation](../slack/REPORT.md), the two finite families have **one open orbit out of 5,008** at maximum gap at least six. The census excludes 1,818,768 of 1,819,152 spaces across all 38 live rank-five prefixes. Five coordinate axes account for 81,408 exclusions. Four coordinate axes and an XOR of two others account for 1,737,360 exclusions. Counts include 96 spaces in the previously studied coordinate orbit 0. They are coverage of the gap slice, with no claim that every exclusion is new.

|Maximum gap|Representatives|Spaces|Excluded|Open|
|---:|---:|---:|---:|---:|
|6|3486|1292688|1292688|0|
|7|1172|415600|415216|384|
|8|285|94080|94080|0|
|9|59|15968|15968|0|
|10|6|816|816|0|

This leaves smaller gaps, raw spaces outside the two families and all ten rank-six patterns outside the study. Gap is a dimension difference, distinct from raw rank and moment order. The study gives no unrestricted 32-AND bound.

## How the same three gates and two multipliers enter

All sums and ranks are binary. On 32 cells evaluate all three products in order, including any specified uses of previous products. V is the seven-column bank of the six operand readings and one. Use τ completing V from the first two products, and z the third product. Generate all a in τ+V, b in z+V and p=ab+d with d in V. The odd total and zero first raw sums are tested on ab since V has degree at most three. Fix one map of raw cells to this chart. For this entire choice write Y=(p,a,b,1)V with 28 columns.

The actual bank annihilator is now determined, F=ker Yᵀ. Its intersection with any optimizer E must be exactly F∩E. Testing all F at once bypasses the choice among intersections at any slack. In particular there is no freedom to select a new (a,b) or a different gate for a new annihilator. For a true chart S=YX where S is the conditional first moment map and X is a single lift. Membership is tested by annihilation on F. Singleton indicators required by span(S,affine) must be in Y. This gives quick filters, including two- and three-cell indicators in fast.py. The first columns can be shifted by constants because one is in V. The mass itself is fixed exactly by moments of order at most five.

The mass match reduces the linear group before any lift search. For five nonzero mass points of rank four, any four are independent and the fifth is their sum. There are 120 orders and 16 choices off their span. The 4,436 charts in B.json each use this same 1,920-map search. For three points, the exceptional five-point set and seven points, extend a support basis and test the support. For rank four with seven nonzero points, the dependency space has dimension three and contains the full word. Each complementary pair of nontrivial words has weights three and four. The three triples intersect in one common point, since their XOR has odd weight and is the full word. One generator on each line together with that point gives a basis. For singleton mass use a basis from the forced unit set.

For larger masses, heavy.py eliminates impossible counts of forced units inside and outside the mass. iso.py matches the full table of weights of linear readings on the mass by extending the dual basis. A true map preserves every table entry. Conversely the weights and mass size give the full Walsh transform and determine the mask. The routine checks each completed map directly. One isomorphism and every automorphism give all maps. The 33 histogram classes split into 38 mass orbits. This uses arbitrary ordered bases within each listed raw space. The 384 cube symmetries from the earlier orbit reduction preserve the target. Negative indices encode coordinate orbit −1−i.

## The common lift and the additional obstruction

Let K consist of x with Sx constant. Subtract its constant from the last slot of P in Xx=(L,M,N,P), leaving k in ker Y. Write q_f(x,y) for the true second cell readings paired with f in F. The inherited expansion on arbitrary coefficient columns u,v is

    B_f(u,v) = ⟨f, L_u Yv + L_v Yu + p L_u L_v + M_u N_v + N_u M_v⟩.

Changing P by a constant has no effect because f kills V. Thus all q_f(x,y), as a single map on K, factor through k. Their stacked rank is at most dim ker Y. For coordinate cases where F vanishes pointwise on the support of S, projection to nonconstant M,N suffices. Indeed if these coordinates vanish then pL is in V by Yk=0. The residual pL times any L is killed here since p is among the first readings. Constant M,N multiply elements of V. This sharper cap is only used with exact support.

**A stronger comparison.** Take the entire linear subspace of f in F on which B_f vanishes on ker Y × ker Y. For each k in ker Y, B_f(k,−) then descends through Y. Solve r_fk Y = B_f(k,−) by elimination. Its response on y is exactly r_fk Sy, independent of the lift of y. Stacking across these f and y, each true row for x in K must belong to the span of the rows indexed by k. A separating linear functional annihilates the whole predicted space and hits the actual row. This forces the same k through every reading. Orbit 9490, placement 492, bank 3100 has stack rank three at capacity three. A two-reading prefix gives predicted packed rows 0, 2^49, 2^48 and actual row 2^24. Reading bit 24 alone excludes the placement. Across the main five-point class the 8,168 extracted tests use 6,012 singletons, 2,050 pairs and 106 triples of packed coordinates. These are witness sizes, with no assertion of minimality except for one-bit tests.

Finally exactpair.py computes the complete raw first columns from the parity support, then enumerates the full lift fibre of each column. For a fixed pair x,y every combination of the two lifts must be tested across the same annihilator basis. A missing vector rejects that chart. This eliminated 2,406 of the last 2,470 charts on 36 orbits. It allows independent choices across different pairs for rejection. Every surviving chart has zero-dimensional coefficient kernel so this relaxation disappears.

## Exact collision and repair

Sparse 9222 has generators 0,1,8,24,9 XOR 17 in zero-based labeling. The mass mask is 1717977642. There are 32 charts each for IDs 130 and 136. Their first banks have rank 28. Each supplies a unique lift for all 33 first columns, all 496 distinct raw pairs match against all four independent annihilators, and all 15 nonzero combinations follow by linearity. The [witness file](open.json) gives raw-to-chart permutations, chart-cell masks a,b,p, raw-cell annihilators and the packed lifts in seven-bit blocks ordered L,M,N,P. The last coordinate in each block is constant. The lift is for exact first readings. A chart is a necessary local model, not a 31-AND circuit.

The records above fail to separate the target from these charts. No Boolean combination of the already matched equations repairs that collision. A single new inconsistent bit would suffice for one chart. No such bit or minimum global repair is established. On the rejected quotient example a single binary probe is both necessary and sufficient for its two supplied labels. On the 16 annihilator labels four coordinate probes are optimal from a constant record. The native local compiler checks both finite comparisons. Neither repair cost is a gate count.

## Higher-order checks and limits

The main exclusion uses the conditional first sums modulo constants, exact mass and cubic masks against second sums. These require through fifth order. The direct pair enumerator also reads exact first columns, which may use order six. Constants change only P, so the pair obstruction is invariant under this extra information. No claim of a fourth-order-only census is made.

The 64 survivors also pass exploratory mixed third checks (mixed.py) and fourth checks on the smaller subspace killing both Y and VV (full4.py). These use target readings through orders six and seven respectively. They are diagnostics and contribute zero exclusions. The proposed formulas subtract the local L terms, recover exterior pair and triple coefficients through the unique first bank, and compare products of these lower brackets on the remaining masks. The fourth test keeps the p-weighted three pairings, the a,b-weighted pair/triple terms, and the two cross pairs with the remaining pair. These formulas and their sufficiency have not been formalized. A next test must retain the fourth responses outside the VV annihilator with one common exterior realization of the variable covariance and higher brackets.

## Verification boundary

Probe.lean proves the rank inequality from a common factor, the first-column test, descent and separation for arbitrary dimensions with explicit hypotheses. Arithmetic.lean and Extra.lean check extracted separator arithmetic and pair differences. Positive.lean checks the packed 64 lift products and the packed pair residual parities. The Lean kernel checks the supplied arithmetic, not generation of its inputs, orbit completeness, the exterior expansion or the whole DAG reduction. The separate audit reconstructs the actual target from parity support and checks every surviving prefix and pair equation. The 80 native expected receipts cover the 64 gate tables and selected projection and separation calculations. They do not enumerate the entire search. Run bash replay.sh for verification. Full mode regenerates the stages and requires the frozen caches. Stages were run individually. Full mode was not timed as one command. All earlier manifests in the inherited chain were checked before and after. No Lake build was used.
