# The Last Tick Theorem

For every positive fibre rank d the least uniform horizon in the six-site model is **H(d) = 2d+1**. The lower bound and a second result on the monitoring cost are checked in Lean 4.36.0.

## 1. What the record forced

The registered upper bound applies to every fair alternating unitary device on the hexagon. The record is the family of monitored move effects. A move word escapes when its vertices cannot fit in one three-site arc. The escape effect is the sum of K(w)†K(w) over escaping words. Its kernel consists of vectors giving zero weight to every such word. The permanent space is the sum of the invariant arc spaces.

The shortest useful construction for this proof uses a single cyclic permutation with site labels

    (0 1)ᵈ (2 3)ᵈ (4 5)ᵈ .

Every occurrence is a separate coordinate in the complex Hilbert space. Each of the six sites has d coordinates. At each even site go forward to its odd neighbor. At each odd site return to its even neighbor and advance the slot, except on the last slot, when the path continues to the next even site and resets the slot. This includes d=1. The full shift permutes the coordinates and its two routed parts give the alternating moves.

Fairness must hold for arbitrary invariant subspaces. Starting at any slot (i,k), after 2(d−k) moves the coordinate is at (i+2,0), outside every edge containing i. A vector in an invariant subspace supported on one edge must therefore vanish in each coordinate. This excludes hidden superpositions as well as trapped basis states.

Start at slot (0,0). Through time 2d the path stays inside {0,1,2}. It is at 2 at time 2d and at 3 one step later. No arc contains both 0 and 3. The proof checks all nonzero monitored histories from this input and constructs a nonzero history of the required length. Thus the input lies in ker E₂d and outside ker E₂d₊₁. It cannot belong to the permanent space, which lies in every escape kernel. The definition of settling includes all later lengths, so no cutoff at or below 2d works. The registered upper bound supplies the other inequality.

[Cycle.lean](Cycle.lean) imports the v7 module. [Original.lean](Original.lean) uses the earlier Device name. [SharpVisibility.lean](SharpVisibility.lean) includes the frozen upper-bound proof and the matching lower bound together. The final theorem is LastTick.exact. The file uses only Obelisk.Recovery and Mathlib imports.

## 2. What it did NOT force

The theorem describes exact zero probability. It supplies no positive uniform probability gap at the threshold. The earlier fixed-leakage tests and the reset-channel counterexample replayed with their stored outcomes. The two-cycle construction from the previous study addresses the stronger task of distinguishing two promised devices. A single late escaping input suffices for the least uniform horizon.

## 3. Exact minimum repair

### The Four-State Switch Monitor Theorem

A deterministic observer receives one bit per comparison of successive move labels, reporting whether they differ. It must decide after each prefix whether the path still fits within one arc. It need not know the starting vertex, the first label or an absolute time origin. The two stored bits say which endpoints of the last edge can still be the center of a covering arc.

| Possible centers | Same label | Changed label | Still covered |
|---|---|---|---|
| Both | Both | Previous | Yes |
| Previous | Current | Neither | Yes |
| Current | Previous | Previous | Yes |
| Neither | Neither | Neither | No |

The initial state is Both. Equality reverses the edge, swapping the two bits. A change keeps only the shared endpoint, which becomes the previous endpoint on the new edge.

[Sensor.lean](Sensor.lean) proves equivalence with the original covered predicate. Four switch prefixes reach all four states. The three tests consisting of stopping, changing once, or repeating then changing give four distinct answer triples. By Obelisk.recovery_iff_constant_on_fibres, a supplementary record can decode these triples exactly when it separates all four states. SwitchRecord.minimum proves that every deterministic finite monitor correct on all switch streams needs at least four states. Obelisk-local independently returns four classes. This counts the memory downstream of a supplied switch sensor. It excludes the cost of forming the comparison and of acquiring quantum histories.

## 4. Next foundational reduction

The 24-hour screen covered 63 local threads in 64 event-bearing segments, including continuations and agents. The inventory included 700 files, of which 330 were compressed. No compressed or archived segment had events in the requested window. The screen used message text, event timestamps, the desktop index and thread history. It did not verify every proof from every session. The [coverage record](survey) gives exact counts and the UTC window.

The release session and the active visibility session were the direct matches. The registered v7 source and the Palomar challenge and solution both contained the upper bound, persistence and a dimension-one model. No matching general lower bound appeared in those targets. A separate session on hidden schedule phase motivated the switch-only test.

The next question is whether a quantum instrument can generate this coarse output internally while preserving the exact escape effects on arbitrary coherent inputs. A concrete test is to compare each proposed coarse effect with the sum of the original fine-history effects in its class, including all later continuations. Adding amplitudes before squaring could reintroduce interference. The deterministic four-state theorem assumes the comparison stream is already available.

## Verification

Run `sh replay` from this folder on the shared machine. The proof uses the read-only Lean cache. The native dynamics replays at ranks 1, 2, 3 and 5 use the permutation in cycle order and check each site record. Their checked SHA-256 receipts are in [native.log](native.log). The [original fixture replay](replayed) contains 12 core and 19 local results. These computations corroborate finite cases. The rank quantifier is proved in Lean.
