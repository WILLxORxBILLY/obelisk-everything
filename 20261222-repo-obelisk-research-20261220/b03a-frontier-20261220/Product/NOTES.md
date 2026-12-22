# Finite CSS transfer

All declarations here live in `Phantom.Product`. Run the following from this directory using the parent study's read-only Mathlib path. The parent module `Sparse.olean` is needed before `Rows` and depends on `Tensor`.

```sh
../lean.sh -o Tensor.olean Tensor.lean
../lean.sh -o Quotient.olean Quotient.lean
../lean.sh -o Marked.olean Marked.lean
# Ensure the parent study has compiled ../Sparse.lean to ../Sparse.olean.
../lean.sh -o Rows.olean Rows.lean
../lean.sh -o RowSpan.olean RowSpan.lean
../lean.sh -o Normalize.olean Normalize.lean
../lean.sh Audit.lean
```

## Hypotheses and conclusions

`Base S R T` supplies binary matrices A and E, the relation EA = 0, independent columns of A, and words u and v. Every E-cycle must be a scalar multiple of u modulo the columns of A. The word v annihilates A and pairs to one with u. These explicit hypotheses describe one logical qubit. Neither a rank calculation nor a choice of independent columns is hidden in the transfer theorem.

`chain` proves commutation. For every binary B, including a matrix with repeated rows, `quotientEquiv` identifies the X cycles modulo the displayed boundaries with the kernel of B. `quotientEquiv_mk` computes this linear equivalence by pairing each block with v. `zero_class` uses injectivity of A to force the residual M-indexed blocks to vanish. `d₂_permute`, `d₃_permute`, `project_permute`, and `lift_permute` use pullback on indices.

`x_lower` and `z_lower` prove the sector lower bounds D a and b from the corresponding input lower bounds. `x_upper` and `z_upper` give witnesses of weights wt(c) wt(u) and wt(v) for any nonzero c in the kernel of B. Thus both values are exact if c, u and v attain their respective minima. Z nontriviality means a nonzero pairing with a cycle. `zlogical_iff_rows` proves equivalence to exclusion from the row span of the full syndrome matrix. No full-rank hypothesis on this matrix is needed.

`detect_cycle` permits checking E only at marked sites when restriction to those sites is injective on the kernel of B. The mixed equations force each component of the omitted syndrome to be a classical codeword, so vanishing at those sites suffices.

`marked_rows` upgrades detection to equality of the two syndrome row spaces. `xrow_boundary` and `zrow_syndrome` identify the rows in the parent sparsity count with the actual check maps. `xlogical_rows` and `zlogical_rows` give both logical tests in terms of orthogonality to the opposite checks and exclusion from all binary sums of their own checks. `pack_weight` preserves Hamming weight. `product_bound` gives |Q| d ≤ |Q| |S| + |M| |R| for every lower bound d on Z distance with nonzero classical kernel. Its proof uses the single-block Z witness and wt(v) ≤ |S|.

## Removing X-only sites

`normalize_exact` takes an input with X distance at least two, both check types of weight at most five, and total degree at most six. A site with six incident X checks is absent from all Z checks. Its singleton X is a cycle, so the distance hypothesis forces that singleton to be a stabilizer. The proof removes all such sites, restricts both logical representatives, and selects independent columns of the restricted X matrix. Every lower bound on either sector distance holds for the new input exactly when it holds for the old input. Both site and column counts weakly decrease, and the new input satisfies `Light`. This column selection need not respect a symmetry of the quantum factor. All required permutations here act on the classical factor alone.

`Audit.lean` checks the exported results' axiom lists. The observed list was `propext`, `Classical.choice`, and `Quot.sound`.

These files do not establish existence, asymptotic growth, or sparsity of the input families. The preceding permutation results describe binary checks and quotient coordinates. The complex state proof below resolves the phase question.

## Unconditional interval family

`Helpers.lean` derives the input size and distance caps from injectivity and the Z witness. `Interval.lean` supplies a one-qubit input on m = n + 1 sites. The columns of A are adjacent pairs, E has no rows, and the two logical representatives are the first site and the all-ones word. Appending the first site as another column gives an invertible square matrix because its transpose reads the first bit and successive differences. Thus the adjacent pairs are independent and span the kernel of parity. Both input distances (1, m) are exact.

`IntervalGrowth.lean` imports the parent `Main` and specializes the transfer to its frame construction, with no supply hypothesis. For k ≥ 1 let Q and M be the frame site and row counts. The balanced choice D = Q/2, N = QD + M(D−1) yields the following results.

* `interval_growth` proves `Realized k N D`, 2^(k²) ≤ N ≤ 2^(14 k²), 2^(k²) ≤ 2D and 2D² ≤ N ≤ 6D².
* `exact_witnesses` and `interval_certified` give both exact distances D. `five` independently bounds every displayed check weight and total qubit degree by five.
* `count_frames` evaluates the finite general linear group order. `example_two` proves `Realized 2 1035600 480`. `example_three` proves `Realized 3 1512118583808 585984`. These are symbolic proofs about the actual matrices. They require no allocation of matrices at those sizes.

The interval family has square-root distance. It supplies no near-linear asymptotic input and uses no conditional input theorem. After compiling the parent `Main` module, run the following from this directory.

```sh
../lean.sh -o Helpers.olean Helpers.lean
../lean.sh -o Interval.olean Interval.lean
../lean.sh -o IntervalGrowth.olean IntervalGrowth.lean
../lean.sh IntervalAudit.lean
```

## Complex state action

With the parent `Main` and `Product.RowSpan` built, run `../lean.sh -o Physical.olean Physical.lean`. In `Phantom.Product.Physical`, the Hilbert space is the space of complex functions on bit strings with the finite Hermitian sum. `strings_coordinates` identifies the bit transformation with an explicit permutation of the physical sites. `unitary` shows that reindexing amplitudes is unitary. Every logical basis state has coefficient 1/√|F₂^(Q×R)| on its coset and zero elsewhere. `orthonormal` and `ket_stabilized` check the normalization and both Pauli conditions. `stable_iff_expansion` identifies their joint positive eigenspace with the encoded span under the marking hypothesis. `no_phase` lifts `Full` to exact equality of the complex basis vectors. `certified_states` and `physical_cnot` give the resulting action on arbitrary complex superpositions for certified codes. This models an ideal coordinate permutation. It gives no hardware routing or noise model.
