# Exact acquisition cost of all 4,320 signed states

[Source theorem and observation model](https://github.com/WILLxORxBILLY/obelisk-everything/blob/1f86809486d83a35fc0c2828353fcb285ba6edd9/new/joint-acquisition-frontier/core-concordance-v1/STATE-GEOMETRY-THEOREM.md) · [Compatibility pass](replay_port.py) · [Policy generator](identify.py) · [Policy](state/policy.json) · [Native transcripts](state/Adaptive.obl) · [Lean components](ReadCost.lean)

**Theorem.** With a stable unknown member of this bank, a query names one singular nonidentity grade and obtains its exact signed coefficient, zero or ±1. The minimum worst-case cost of exact identification is **19 adaptive queries**. The same policy attains the minimum mean, **23/2 queries** under uniform weights on the 4320 states. It needs only locations available within three native turns. A fixed list needs **at least 36** queries even with unrestricted depth. This gives a strict separation with the same individual observations. The price of reaching each location and reading a prepared coefficient is separate. A sample from a destructive measurement does not implement this oracle.

## Two lower bounds from the same missing distinction

For general split binary quadratic space of dimension 2r take all maximal totally singular r-spaces L and all their 2^r sign assignments with the signed multiplication convention of the source. A nonzero coefficient occurs exactly on the nonzero points of L. Ratios of sign assignments are linear characters. Hence each independent positive-support query fixes one sign bit. An answer of minus one also counts as a hit. The term “zero” below refers to an absent coefficient. Any successful path requires at least r hits, since a different sign assignment on the same support otherwise remains possible.

Call L and L' neighbors when they meet in a hyperplane. Each of the 2^r−1 hyperplanes H of L belongs to exactly two maximal spaces, since H-perp modulo H is a split binary plane with two singular lines. Every external singular point x belongs to precisely one neighbor of L. Indeed its pairing with L is nonzero since L-perp is L. The kernel in L is that hyperplane and adjoining x determines the neighbor. This is the crucial limit on what one zero can rule out.

**Worst case.** Give a zero whenever some surviving support allows it. A hit is then on every surviving support. Independent hit signs can always be extended to each remaining support. Dependent signs are fixed by the same signed word product on their common span. No support is lost by a forced hit. Follow the path to the surviving L. Each zero could have removed at most one of its neighbors. All of them must go. Thus at least 2^r−1 zeros plus r hits are necessary.

**Mean.** Couple uniform signs on each adjacent pair by matching their restrictions on the intersection. There are equally many extensions on both sides. On each matched pair, the first differing transcript position must be a hit on one side and a zero on the other. Charge it to that zero. At a fixed signed state this is injective on neighbors charged there, since the queried external point determines a unique neighbor. Therefore all edges, counted once for each sign assignment, cost at least (2^r−1)/2 zeros per state on average. Adding r hits gives the lower bound. This also applies to mixtures of always-correct deterministic trees. Neither argument assumes a supplied order of axes or a uniform prior for the worst case.

## Constructive attainment

Recompute the supports from the 135 coefficient columns, with raw values 0,1,2 representing the two signs and absence in the middle. The checker verifies the 270 groups of 16, all differences of sign assignments, every neighbor incidence and agreement of all restriction multisets. Starting with the supports still possible, search the allowed columns for disjoint hit sets covering all candidates. On a hit keep the sign, quotient out the known grade and recurse. The order of scans does not depend on the sign. The final four independent hits identify the signed state.

| Remaining rank | Supports | Tests in a partition | Supports per hit | Mean readings |
|---:|---:|---:|---:|---:|
| 4 | 270 | 9 | 30 | 5 |
| 3 | 30 | 5 | 6 | 3 |
| 2 | 6 | 3 | 2 | 2 |
| 1 | 2 | 2 | 1 | 1.5 |

The last candidate in a scan still has to be read for its sign. Equal sizes make the conditional hit index uniform. The maximum and average sums attain the two lower bounds. The actual policy has 9+45+135+270 = 459 query entries before sharing, using 70 different locations. Tree synthesis visited 650 cover nodes. With one byte per axis and a fixed breadth layout, the arities determine the child offsets without pointers. Four signed hit indices with arities 18,10,6,4 give a 4320-value mixed radix record, 13 bits when packed. Recovering the external historical numbering requires an additional conversion. The JSON tree is a portable certificate, not the byte estimate. The exhaustive replay builds the full table and compares every transcript. Its padding value 3 marks the end and is never queried.

A fixed identifying family must hit each support in at least four independent points. Each axis lies on 30 supports, hence 270·4/30=36. The union of our adaptive locations is a fixed sufficient family of 70. Minimum fixed size remains open here. The raw depth-two panel has only 4296 classes even with all 85 of its locations, so depth three is necessary. If each query starts afresh and each minimum pullback step costs one turn, the exhibited policy uses 38432 turns over the 4320 states, at most 25 per state, plus the readings, reference, preparation and resets. These are access upper bounds, not turn optima.

## Uniform extension

The lower bounds hold for every rank. There is an elementary asymptotic upper bound within factor 5/4 in the leading term of the worst-case query count. For r≥4 fix a singular (r−4)-space E. In E-perp/E use a rank-four nine-point ovoid. Query all nonzero points of E and every lift of those nine points inside E-perp. This costs at most 10·2^(r−4)−1 tests. If a generator avoids E, its intersection with E-perp projects to a maximal singular four-space in the quotient by the dimension formula, hence hits the ovoid. Otherwise the first group already hits it. After any hit recurse on its perpendicular quotient with the known sign. A query there is one lifted query with a known sign convention. At ranks 3,2,1 use the partitions witnessed above. The sum is

    2^r − 1 + r ≤ worst optimum ≤ 10·2^(r−3) + 3 − r    (r ≥ 4).

The upper expression is 19 at r=4. This is a query bound. Maintaining a hyperbolic basis, solving linear systems, enumerating lifts and correcting signs use polynomial work per query on explicit binary forms (ordinary elimination suffices). A universal information lower bound based solely on the number of states misses the exponential growth of these coordinate probes.

## Sources, controls and scope

[Saniga, Lévay and Pracna (2012)](https://arxiv.org/abs/1202.2973) already describe the nine-point ovoids of Q⁺(7,2) and the real four-qubit word geometry. [Rocchetto](https://arxiv.org/abs/1705.00345) and [Gollakota and Liang](https://quantum-journal.org/papers/q-2022-02-02-640/) address PAC and statistical-query settings with different success criteria. The calculations here concern this exact scalar-access decision problem. They establish no priority over all literature or advantage in physical sample complexity.

The source is pinned in [replay_port.py](replay_port.py). Both original files fail unchanged on the pinned Rust reader at a second model header. Splitting models alone still fails on variadic enact. The adapter verifies the compressed and uncompressed hashes, splits the independent models and left-associates ordered word products with more than three factors. No judgment is dropped or rewritten. [Four receipts](state/port.json) account for 2344+9+18+55=2426 checks. [Native](state/Adaptive.receipt.json) accepts all complete response paths and rejects truncation at 18. [Lean](ReadCost.log) checks the injective charging arithmetic, not the complete geometric proof. An earlier direct search for depth 16 and 17 trees was abandoned after timeouts. It supplies no lower bound.
