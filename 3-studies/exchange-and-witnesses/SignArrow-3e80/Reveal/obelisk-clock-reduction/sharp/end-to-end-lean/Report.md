# The Two-Port Visibility Theorem

**The directed inclusion is discharged.** For the alternating six-site device, every complex fibre rank d ≥ 1 and every m ≥ 2d+1,

    ker (M.effect m covered) = M.total.

The least uniform settling horizon H(d) therefore satisfies H(d) ≤ 2d+1. See [the standalone Lean file](Standalone.lean), [kernel output](Standalone.log) and [native receipts](receipts). In the source the theorem names below are in ConfinementClock.Device unless otherwise indicated.

## 1. What the record forced

The record consists of all monitored move effects for words of a fixed length. A word contributes to the escape effect when its path cannot fit in three consecutive vertices. The product for each word is formed before taking the squared norm. Interference within a history is preserved.

The input model at line 125 supplies six orthogonal rank-d projections summing to identity, a unitary split into two maps routed by the alternating matchings, and fairness. Fairness excludes a nonzero invariant subspace supported on one edge. The space M.total is the sum of the permanent arc spaces. The implementation of each arc space uses a finite safety test with stability proved in the file.

| Standalone source | Result | Role |
|---|---|---|
| 2271 | directedCriterion | Reduces the kernel identity at any positive length to a condition on a single directed first branch. |
| 2518 | fourSite | Constructs the two center spaces from the first branch, with crossing and return laws. |
| 2592–2635 | Pair.budget and Pair.noLoop | Counts independent return slots and excludes lossless single-edge feedback. |
| 2776 | Pair.saturate | Removes the cap on repeated excursions by strict dimension descent. |
| 3189 | Motion.best | Obtains both commutator conditions at one choice of phases. |
| 3346 | Pair.mixed | Transports the physical length bound to all short mixed words. |
| 3507 | Pair.divide | Applies TP.Uni.splitPorts and Sharp.bondSeparation to these constructed data. |
| 3540–3618 | Pair.confined and Pair.discharge | Returns the two separated vectors to their physical arc spaces. |
| 3626–3656 | directedSharp and twoPortVisibility | Proves the requested inclusion and kernel identity. |
| 3694–3710 | visibilityAfter and twoPortHorizon | Extends to every later test and proves the uniform bound. |

### The Return-Space Descent Lemma

After the first selected crossing, let r be the dimension of the incoming internal space at the arrival center. At either end the possible returns from the outer site span a space of dimension at most d−r. Orthogonality gives this count at one end. An injective lossless transfer gives the comparison needed at the other.

The main counting step is Pair.drop in Budget.lean. The test with indices n,k prohibits crossing to the opposite outer site within n internal rounds with fewer than k local bounces. At k=0 the test is vacuous. If a vector passes at k and fails at k+1, then

    dim(return space ∩ test(n,k)) + k ≤ dim(return space).

An internal return shortens the round count. An outer return produces a strict inclusion of surviving subspaces. When k reaches the return-space dimension, a failing vector already in that space would have to be zero. Thus an arbitrary number of bounces is covered. This is the kernel proof of the time budget 1 + 2r + 2(d−r).

### The Feedback and Reconstruction Lemma

At a center let R cross the internal edge and let B perform one complete outer bounce. The feedback passage is R(I−zB)⁻¹. The proof establishes invertibility on the constructed space for every unit phase z. It proves the two-phase inner-product identity there, constructs actual nearby phases and derives scaled difference limits by continuity of the inverse.

Maximizing commutator rank over both phases supplies the hypotheses of the earlier spectral argument even with repeated eigenvalues. The marked letters carry a subspace-preservation condition. It holds for the scaled limits, each positive-bounce physical passage, and the difference between the feedback passage and the bare crossing. This last difference recovers the unmarked physical crossing. The two separated components therefore stay in their prescribed arcs under actual routing.

## 2. What it did NOT force

The theorem concerns the kernel of an effect. It gives no positive device-independent probability gap, no claim for general irreversible channels, and no claim that an arbitrary observation protocol has this horizon. The fixed-leakage and irreversible fixtures were retained. The formal result here is the all-rank upper bound. The general lower-bound family in the earlier written proof has not been formalized here as an all-rank Device construction.

## 3. Exact minimum repair

For the frozen d=2 pair, Small.minimum applies Obelisk.recovery_iff_constant_on_fibres directly. The first four moves coincide and the confinement targets differ. An extra readout admits a decoder exactly when its two values differ. Two auxiliary symbols are necessary and sufficient. Small.attained supplies the fifth move as an attaining readout. This minimum is scoped to those two promised rows. The native finite and local recovery fixtures independently replay the collision and its repair.

## 4. Next foundational reduction

The spectral hypotheses have all been constructed. For any future extension to a different dynamical class, the first dependence to check is the use of unitarity in orthogonality of the returning and crossing spaces. That orthogonality enters both the dimension budget and the phase identity. The present theorem assumes the original Device exactly.

### Replay

Run `sh standalone` in this directory, then `python3 audit.py`. The single-file run reads Obelisk.Recovery and Mathlib from the shared Lean 4.36.0 cache. It uses no earlier study object files. The modular files are included for navigation. The bundle script combines their declarations with unchanged mathematical source from the earlier studies and inserts the axiom reports. Run `PYTHONDONTWRITEBYTECODE=1 python3 replay.py` to check the supplied fixture copies against the two native launchers. The recorded receipts and checksums are separate from the kernel proof.
