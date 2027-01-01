# 03 · Exact delivery and loss of history in a computing tape

For the half-line result see [Return](WAVE.md). Here the geometry supports an arbitrary radius-one binary rule. We prove exact timing in units of productive acts, a separate weighted cost law, and a lower bound for recovering actual order. No elapsed-time signal is accessible to a site.

## Construction

Use vertices Aᵢ and Bᵢ for every integer i. Connect Aᵢ to Bⱼ whenever |i−j|≤1. The root is A₀. Distance d is the least integer ≥|i| of the vertex's parity (A even, B odd). Initialize h=d. At each site of distance ≥2 install a comparison to **one** fixed grandparent on a shortest path, two edges nearer the root. Tie breaking is arbitrary at installation.

Use the [phase code and local formulas](WAVE.md). Require all three neighbors to have the same phase as an A site, or opposite to a B site. If installed, require the grandparent phase to differ. Flip phase on each admitted write. A copies the central B payload. B applies f to the three A payloads. A received symbol, including the phase, tolerates any one flipped coordinate of the eight since its last clean encoding. Each admissible write is a productive original turn. Sample and commit must be coherent. Named ports, wiring, initialization, reliable decision logic and availability of legal commits are assumptions.

## Proof by event order

An event (v,h) is the rise from h to h+2 at v, for h=d(v),d(v)+2,… . The live test implements a local minimum with the grandparent two higher, as in the ray proof. The predecessors are exactly the following generators and their transitive consequences. Omit events below initialization.

* (v,h−2)
* (w,h−1) for each neighbor w
* (grandparent,h) when installed

Indeed the neighbor must have reached h+1. It cannot have passed it by the unit edge gradient. At a minimum the grandparent has height h or h+2, so the extra test requires it to have reached h+2. Conversely these prerequisites suffice. All dependencies decrease (h,d) lexicographically and each event has a finite past. Every finite downward-closed set can therefore be performed in any topological order. This is an operational equivalence, including the same-height constraint.

**The sharp window.** Count the root event at preheight 2k as the last act. For k≥0 its inclusive index J satisfies

    2k²+2k+1 ≤ J ≤ 4k²+1.

Its necessary past, including itself, is precisely h+d(v)≤2k. The set is downward closed. Necessity follows by following any shortest path out from the root through the neighbor predecessors, then using the site's own earlier events. Its size is (k+1)+3k+4Σ_{j=1}^{k−1} j for k≥1. The root is alone for k=0. For the upper bound, every event at height 2k depends on that root event by following the same-height grandparent links. Every higher event needs an event of height 2k by following inward neighbors or its own earlier events. Thus all other preceding work fits into h<2k. Height h has exactly 2h+1 events. Their sum for h<2k is 4k². This whole set can be run before the root event. Take the strict necessary past first, any initial segment of a topological order of the remaining work below 2k next, then the root. **Every intervening index is attained.**

No finite prefix is deadlocked (take a minimal remaining event). Every infinite sequence of admitted productive acts therefore returns to the root without bound. Every site returns without bound by the edge gradient. An infinite idle extension is still possible if the ambient system permits it. The theorem removes scheduler fairness from this model, while leaving the original occurrence question explicit.

**Positive cost can still sum to a finite number.** Charge a serialized cost 2⁻ʰ for each event. Initialize each local charge to 2⁻ᵈ and quarter it per visit. The accounting convention is invisible to the logic. Every infinite legal order costs exactly Σ(2h+1)2⁻ʰ=6. Inclusive extremal costs at the same event are

    6−8/2ᵏ+3/4ᵏ ≤ cost ≤ 6−(8k+5)/4ᵏ.

Sum the slices of the necessary set, of sizes 2 min(h,2k−h)+1 for h=0,…,2k, or take all slices below 2k plus one root. Positive charges give sharpness. With any per-height charge aₕ≥0, finite total is equivalent to Σ(2h+1)aₕ<∞. There is no forced acceleration. A uniform positive floor makes total cost infinite.

## Computation

For f(0,0,0)=0 initialize B₀ with the seed bit, all other payloads zero. Let X₀ be the corresponding row concentrated at the origin and Xₙ₊₁ the synchronous update. A events at height 2n write Xₙ(i), B events at height 2n+1 write Xₙ₊₁(i). At each event every neighbor has precisely the required previous level. A neighbor still at initialization supplies the same answer because its position is beyond the earlier row's radius (at distance d≥2, |i|≥d−1). The B sites at distance one supply X₀ directly. This proves the claim by induction for every order, every allowed read error and either hot representative. The unchecked physical fault modes include errors in the guard logic, wiring, or two changed storage coordinates at one site.

### Effective universality under the same progress premise

Use finitely many tracks per A and B position, one per symbol bit. Connect each to all opposite tracks in the three neighboring positions. Use all A₀ tracks as roots and d as before. Choose a grandparent per eligible vertex. Every root rises unboundedly on an infinite sequence. Indeed if all root counts are bounded, each high event requires a high root event by the preceding descent and each level is finite. Any two roots share a neighbor, so counts differ by at most one. The single-root timing formulas above apply to one track. For m tracks the total charge is 6m.

A finite-alphabet rule with quiescent exterior is a finite Boolean table per track. Implement each output as XOR of mutually exclusive conjunctions of literals using other, change and a constant one. Encode a deterministic one-tape machine by a tape letter and optional head state at each position. At the old head write the transition's new letter. Accept the new state at the indicated neighbor or keep it on a stay. Unvisited cells copy their letters. Exactly one head is preserved. A halt can set a persistent flag spread by OR across neighbors. Any finite input can be emitted by a finite startup chain of head states from the center and followed by a return to the start. This is an effective compilation of machine and input, with track count allowed to depend on the description. A fixed machine can instead use stationary auxiliary input tracks initialized consistently on A and B, queried by the active head. The background remains stationary outside the expanding cone. Thus this construction simulates ordinary computation under every infinite legal order. No universality property of a particular single-seed Rule 110 trace is needed.

## How much history is lost?

Fix a deterministic representative selection, with no errors. At the **latest** cut all histories contain exactly the same events. Each vertex sees the same sequence of inputs, including its own old grade, so even the complete final raw register agrees. Let Lₖ be the number of linear extensions of the events h<2k. A fixed binary supplement for exact order requires and suffices to have ⌈log₂ Lₖ⌉ bits by indexing these extensions. In particular

    log₂ Lₖ = 4k² log₂ k + O(k²).

For the upper bound each of N=4k² acts names a site from O(k) possibilities and determines its next event. For the lower bound group events in increasing rank 2h+d. Every predecessor has smaller rank, including the neighbor case where d increases by one. There are ≤6k groups for k≥1. Any permutation within each group is legal. The product of group factorials is at least N!/(6k)ᴺ by the multinomial bound. Stirling's estimate proves the leading term. Counting the fault choices as additional history would be a different target.

| Root visit | Index interval | Histories at latest cut |
|---:|---:|---:|
| 1 | 1 | 1 |
| 2 | 5 | 6 |
| 3 | 13–17 | 130,800 |
| 4 | 25–37 | 9,726,304,743,875,376 |
| 5 | 41–65 | 76,648,325,427,583,204,513,526,294,618,684,208 |

[Exact dynamic programming](orders.py) counts whole histories by memoizing the remaining choices for each ideal. [Histogram](data/orders.json) · [Swift Core](data/order.core.json) finds the minimum of three pair-order observations on the first six-fold collision. [Native](data/Order.obl) tests the outer pair collision and recovers the three ordinal bits. [Replay](tape.py) independently schedules nearest, furthest and seeded random choices with one flipped coordinate on every initialization and every write. It compares each write against the synchronous reference row. [Data](data/tape.json) includes three complete twelve-visit traces, each event encoded as side, position, preheight, received grade, turn axis, clean grade, disturbed coordinate, next received grade, output bit, eligible count. Only the root index is one-based.
