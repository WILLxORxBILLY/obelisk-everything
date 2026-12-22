# The fusion receiver needs exactly 15 fixed Boolean questions, or 10 adaptive

**Normalized claim.** Take the 36 unrestricted transformations still indistinguishable in [Receiver](../convergence-29203/Receiver.md). One trial starts afresh with the full 16-label set. Intersect with two mixed demands, apply the unknown transformation and intersect with one more mixed demand. Read only whether the result is empty. The minimum worst-case numbers of such trials for exact identification are 15 fixed and 10 adaptive.

**Verdict — proved as written**, with a finite exhaustive lower-bound check for the fixed cost. The [reader](readers/live.md) obtained the adaptive result and a fixed panel costing 15. The missing exclusion of 14 is below. The other 2,161 partial transformations are outside this identification problem. The earlier four-preparation theorem used a different instrument.

## Reduction

Let a mixed demand impose B(x,r)=1. Three nonzero equations over the binary field, all with right side one, conflict precisely when their three normals sum to zero. Indeed inconsistency requires an odd dependence, and a single normal cannot vanish. Pulling the last demand back through g, the empty answer is g(r+s)=t. Every g permutes the two named triples separately. Two distinct mixed pairs add to a mixed pair exactly when disjoint. Their sum then represents the third edge completing their perfect matching. Every edge occurs. Thus the informative questions are exactly

    ijxy  asks  p(i)=x and q(j)=y,      (p,q) in S₃ × S₃.

Here indices within each side run from 0 to 2, q denotes a permutation in this section. Every question accepts four worlds. One demand on each side can never produce a contradiction, since even duplicate equations agree. This proves the old blindness directly.

Eight successive negative answers leave at least four candidates, even under adaptation. Two more bits are necessary. Probe eight possible images of edge 00, stopping on success, with the ninth by elimination. The two remaining choices for p can be separated using the known q(0), and conversely. The [checker](native/boolean.py) verifies all 81 edge-image questions on all 36 worlds, and [all decision depths](native/boolean.log).

## Fixed panels and the missing equality case

For k questions, 36 distinct binary strings have total weight at least k+2(35−k) when k≤35. There is at most one zero string and at most k singletons. The actual weight is 4k. Thus k≥14. At equality there must be one zero, all 14 singletons, and 21 doubletons. Each test owns exactly one cell that no other test covers. No two tests can overlap in two cells because the two cells would both have the same doubleton code.

Draw the 36 cells as six rows by six columns. On each axis order the three even permutations first, then the three odd ones. Fixing one image in S₃ picks an even and an odd permutation. Conversely any pair of opposite parity agrees on exactly one input, since their relative permutation is a transposition. Thus a test is precisely a rectangle with one row and one column from each parity. Independent permutations within the parts and swaps of the parts move the unique zero to cell (0,0). These are symmetries of the question family.

[Exhaustive check](proof/boolean.cpp) enumerates by the three top rows. Each rectangle occurs in exactly one such row. In a top row with m tests and d nonempty cells, the number of singly covered cells is 2d−2m. Since this cannot exceed m, and d is five or six, m is at least four. At most six tests fit by the upper bound of two per cell. Choose distinct column pairs in increasing order. A repeated pair in a row would already give two overlaps. Reject a degree over two, a missed required cell, and a test with two singletons in this row. For each test choose its bottom row, rejecting two tests from the same top row covering a common bottom cell. They would also overlap at the corresponding top cell.

The [enumeration](proof/boolean.log) gives 144 options for the row with the zero and 2,448 for each other top row. By permuting bottom rows put the first rectangle's bottom endpoint in row 3. Combine rows with 14 tests total. Require bottom coverage once or twice everywhere, using bit masks for the union and the doubly covered cells. Of 2,941,056 remaining candidates, **zero** have exactly one singleton in every test. These are necessary conditions only, so ignoring other possible conflicts strengthens the exclusion. This proves k≥15.

An attaining panel is

    0000 0120 0211 0212 0220 1002 1011 1021 1022 2101 2102 2120 2121 2211 2212

The 36 codes have weights 0,1,2,3 with multiplicities 1,13,19,3. The native check fixes five questions as the initial record and requires all ten others from this panel. That last check verifies irredundancy within the panel. The lower bound over all panels comes from the rectangle proof.

| Obligation | Status and evidence |
|---|---|
| Same candidates and normalization | 36 ordered permutation pairs on labelled triples. Each symbol has the same image convention throughout the check. |
| Necessity against every fixed rival | Four accepted cells per test, counting equality and exhaustive exclusion above. Constant questions cannot help. |
| Feasible controller | External reset and exact emptiness supplied. The adaptive strategy retains the answers required to select later probes. |
| Independent execution | Enumerating responses verifies the witness. Native Core and Local check residual separation. No assertion of a Lean certificate for the C++ search. |
| Missing physical implication | A sensor on one label cannot decide that no label survives. Establishing a physical realization of joint emptiness requires a separate preparation and readout law. |

Run from this study with `clang++ -std=c++17 -O3 proof/boolean.cpp -o proof/boolean && proof/boolean` and `python3 -B native/boolean.py`.
