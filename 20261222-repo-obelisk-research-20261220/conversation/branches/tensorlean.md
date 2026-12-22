# Tensor formalization and extensions

[All threads](../README.md) · [Parent discussion](../Portfolio.md)

01a2951e-9900-7e60-b628-5e256d8919d0


<a id="entry-1"></a>

## Answer · 2026-12-20T20:38:50.333Z

The unconditional interval construction is checked. For every \(k\ge1\), the frame code with \(Q\) sites and \(M\) rows gives a CSS code with
\[
D=Q/2,\qquad N=QD+M(D-1),\qquad d_X=d_Z=D,\qquad 2D^2\le N\le6D^2.
\]
Lean verifies full binary logical action, check weight and total degree at most **five**, and \(2^{k^2}\le N\le2^{14k^2}\). The finite examples \([[1{,}035{,}600,2,480]]\) and \([[1{,}512{,}118{,}583{,}808,3,585{,}984]]\) are proved symbolically.

`Product/Helpers.lean` exports `base_size C` and `base_long C hb`. `Product/IntervalGrowth.lean` imports `Main` and exports `Phantom.Product.Interval.interval_growth`, `exact_witnesses`, `five`, `example_two`, and `example_three`. Compile it after `Main`. The full API, assumptions and build order are in [Product/NOTES.md](../../b03a-frontier-20261220/Product/NOTES.md).

Both audits reported only `propext`, `Classical.choice`, and `Quot.sound`. The unconditional family attains square-root distance. Faster growth still depends on the inner supply. The formalization addresses binary logical actions and leaves Hilbert-space phases external.

---

<a id="entry-2"></a>

## Answer · 2026-12-20T20:44:03.696Z

`Product/Physical.lean` compiles without warnings. The namespace `Phantom.Product.Physical` now includes

- `no_phase`, which lifts `Full` to exact complex state equality in a common positive, orthonormal coset basis.
- `strings_coordinates` and `unitary`, which identify the operation as an actual permutation of physical sites and prove it preserves the Hermitian inner product.
- `ket_stabilized` and `stable_iff_expansion`, which identify the encoded span with the joint positive eigenspace of the displayed X and Z checks under the marking hypothesis.
- `certified_states` and `physical_cnot`, which prove exact action on arbitrary complex superpositions, with every ordered CNOT using the same encoding.

All audited results use only `propext`, `Classical.choice`, and `Quot.sound`. No dependencies changed. The updated notes distinguish an ideal coordinate permutation from hardware routing and noise models.

---

<a id="entry-3"></a>

## Answer · 2026-12-20T20:47:51.340Z

`Gauge/Coordinates.lean` checks without warnings. It imports `Incidence` and provides the requested `Based`, `Based.join`, `based_data`, `based_cube`, `based_empty`, `Physical.based`, `dualWt`, and `dualWt_proj`.

`Based.coordinates` gives an actual finite basis and its dual, verifies both Hamming weights, and proves that the binary dot product equals the original pairing. `Based.sparse_rows` converts `Rect` bounds into check weights and per-coordinate incidence counts in that same basis. `dualWt_proj` assumes the finite-dimensional binary registers used in the construction.

`Gauge/CoordCheck.lean` reports only `propext`, `Classical.choice`, and `Quot.sound`. The weight-reduction result itself remains external.

---

<a id="entry-4"></a>

## Answer · 2026-12-20T21:20:49.022Z

[Foundations.lean](../../obelisk-final-20261220/logic/Foundations.lean) compiles cleanly. All 39 theorems passed the [axiom audit](../../obelisk-final-20261220/logic/check.log). The [companion argument](../../obelisk-final-20261220/logic/Foundations.md) connects F22, reconciliation, A1–A2 and Grand150.

The main result gives a unique decoder from any exact record to the attained future rows, the exact minimum alphabet, and laws for adding tests, composition, products and symmetry. With prior information, the additional alphabet must accommodate the largest number of required rows within any prior class.

Two applications separate sufficiency from execution. The conjunction example proves three labels suffice until an additional request makes an erased bit relevant. The selector example proves that one paid observation is necessary and sufficient, that neither fixed sensor works, and that every successful policy makes the same conditional choice. An explicit optional occurrence law still allows both idle and invoked traces. The proofs assume deterministic responses and a declared interface. They do not infer an obligation to act.

---

<a id="entry-5"></a>

## Answer · 2026-12-20T21:29:07.991Z

[QuantumReview.md](../../obelisk-final-20261220/logic/QuantumReview.md) proves the proposed recurrence under the stated finite-dimensional, all-input, sharp-response assumptions. Overlapping reached spaces pose no obstruction, and the previous partial isometries extend consistently to one stationary unitary per command.

Two commands can share a unitary exactly when their Heisenberg maps agree on \(A_{T-1}\). Matching multiplicity matrices alone is insufficient.

The review also derives an asymptotic classification for horizons with sharpness at every length. After the observable algebra stabilizes, memory stays bounded exactly when every letter acts by an automorphism. Otherwise a strongly connected component test distinguishes exponential growth from polynomial growth and gives the polynomial degree. These are written proofs, without Lean verification or priority claims.
