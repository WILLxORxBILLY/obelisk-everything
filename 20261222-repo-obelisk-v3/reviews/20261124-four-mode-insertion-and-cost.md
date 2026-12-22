---
title: Four-mode insertion neighborhood and auxiliary Riccati cost
status: pass
target: Von eta3 four-mode insertion and cost merge
---

# Four-mode insertion neighborhood and auxiliary cost

**Verdict: PASS** on the claims as qualified below. The three-mode bracket, the threshold, and the onset stay as already accepted. Dimension four at diameter three stays open in this stage review (subsequently closed with exact equality $F_4(3) = F_3(3) = Q^*$ in [`eta3-four-mode-equality.md`](../theory/acquisition/eta3-four-mode-equality.md) under `[R-048]`).

## Neighborhood of the removable set

The argument in `lab/eta3-finite-challenge/all-insertions.md` shows there is an open neighborhood of the removable four-dimensional set on which the full-pair score is at most `F3`. **It supplies no radius and no explicit region that can be cut out of a global search.**

Checked pieces:

- Non-occupied fourth energies. `all_insertions.py` reran: the negative trace and the determinant divided by `x²(9/4−x²)` each have one positive Bernstein leaf on `0 ≤ x² ≤ 9/4`. Both complex directions in the port plane lose at second order off the three occupied energies. At those three energies the factor forces a zero eigenvalue; the trace sign leaves the other eigenvalue negative. That zero direction is the unitary rotation of an occupied eigenvector into the unused coordinate, which preserves the objective.
- Collisions. The lower endpoint is the duplicate-endpoint jet; reflection covers the upper endpoint. The middle collision is `interior_jet.py`, reran on the certified stationary box: the profiled complex variance lies strictly between `-0.008107301019300` and `-0.008107301019299`, and the pure port coefficient is about `-41.95`.
- Unequal rates. At a duplicate level, `|χ|² ≤ hμ` and the bright shift costs a negative multiple of `μ`, while the transverse form stays negative after optimizing a complex dark amplitude of any size relative to `χ`. Off the occupied energies the second-order form is negative definite, so the ratio of port amplitude to energy displacement does not create a first-order win.
- Every three-mode maximizer. `stationary-proof.md` isolates one reduced `(r,y)`. Saturation `K = f wwᵀ` with both entries of `w` nonzero forces the canonical zero-diagonal generator: the norm identity on `(w₁,0,w₂)` kills the outer diagonal, and `G²v = h²v` kills `G22`. Unitary, scalar-shift, and sign copies are the same symbol.

A positive-excess sequence cannot converge to the removable set. The argument does not exclude a winner at finite distance from that set.

## Auxiliary cost, separate from the readout

`eta3_dual_tail_compression.py` reran. For ambient dimension four the positive spectrum of the Riccati solution is at most three simple eigenvalues. Merging the two smaller ones produces a three-mode zero-diagonal generator whose squared norm does not exceed the original diameter, for arbitrary phases in the real-skew gauge (the diagonal is dropped by the contraction `(G−conj G)/2`). Thus the four-mode cost supremum equals the three-mode cost supremum, and both are strictly below `3163881/1000000`. Since `R ≤ Rq ≤ C²`,

```
F4(3) < 10.010142982161.
```

This is only the consequence `R ≤ C²`. It is not a reduction of the full-pair objective to a three-mode symbol. The necessary conditions for beating the three-mode lower endpoint (`k > 0.97555`, tail response entries and `|c|/s` below `0.02995`, anchor coupling above `1.456`, and `sin∠(u,j) < 0.023`) keep common power and use magnitudes, so they survive complex phases and the diameter constraint. They do not empty the remaining region. `10.010142982161` sits strictly above the accepted three-mode bracket and does not identify `F4(3)` with `F3(3)`.
