# The Eight-Equation Noncentral Gap Theorem

**Disjoint split edges 01 and 23 suffice to defeat dimension-preserving Pauli replacement.** This binary linear constraint system has 18 variables. Its finite-dimensional solution dimensions are exactly 64, 128, 192, … and it admits no tensor Pauli solution at all. With the convention that the infimum over an empty feasible set is infinity,

    d_unitary = 64,    d_Pauli = d_central = ∞.

Here central means that all variable commutators commute with all variable operators. This is an existence separation. It does not give two different finite minima.

[Self-contained proof](Proof.md) · [Interactive atlas](index.html) · [Equations](gap.lcs) · [All operators](data.json) · [Lean](Probe.lean) · [Axiom ledger](Probe.log) · [Checksums](SHA256SUMS)

![Two spectral sectors, each split into eight groups with four signs inside each](overview.png)

## 1. What the record forced

The first five equations force the pentagram totals P = txyz and Q = def to anticommute. The last three equations force (xd)(ye) = zf. Multiplying on the left by x and the right by e gives dy = xzfe. Thus

    L = [y,d] = y d y d = xyz def,
    P L P = −L.

This contradicts centrality in every solution. It also shows exactly where the earlier [sector transfer argument](prior/Proof.md) fails. The commutator changes sign under a generator product within the core itself. No invariant choice of its sign is possible. The earlier independent-splitting theorem requires pairwise incident split sites. Here the disjoint pair gives two local algebras that exchange nontrivially.

The conditions on the three extra products are fully respected. In the six-qubit realization all three are nonscalar. The operator proof counts 16 joint blocks, each carrying at least four dimensions. The construction attains 64 using only real signed permutations. The [sign classification](signs.json) includes all 256 right-hand sides on the same supports. The core parity alone decides whether the minimum is one or 64.

Combined with the earlier [seven-equation theorem](prior/prior/foundations/Seven.md), this would make eight the least possible equation count for this separation. That lower threshold relies on the earlier written proofs and finite checks. The new eight-row construction and its exact minimum are self-contained.

## 2. What it did NOT force

For a separate recovery test consider the joint spectral labels (L,Q,x,y,02,03), represented by six bits with one denoting minus. These are six commuting observables. The record keeps the last five signs and erases the first. The target is the sign of [y,d]. The two labels (+,+,+,+,+,+) and (−,+,+,+,+,+) have the same reading and opposite targets. Both occur, as do all other labels, by the dimension proof. The record does not include the operator matrices or individual signs of all 18 letters. No future operations are included in this diagnostic.

The native engine checks the supplied labels, ranks and the exact finite decoder. It does not derive the operator identities. Rank six refers to the core, rank four to its two remaining anticommuting pairs and rank two to the three-by-three off-diagonal cross pattern on the negative sector. One fixed binary comparison form on the original variables cannot represent the sign-changing commutator.

## 3. Exact minimum repair

By Obelisk.recovery_iff_constant_on_fibres the erased record cannot recover L. One additional commuting sign F = xyz suffices. Multiply the signs F and Q to obtain L. Equivalently XOR their bits. The repaired fibres are constant, proving sufficiency by the same theorem. This costs exactly one binary probe on this domain. The physical minimum of six qubits follows independently from the block argument.

### Replay and scope

* Run `bash replay.sh` in this directory. It uses the read-only Lean cache and the requested single-file invocation. Use `bash replay.sh --finite` for a replay of the finite calculations with the saved Lean axiom ledger. The copied earlier study is preserved under prior. Its relative engine path was adjusted only in the invoking shell during replay. All [235 earlier receipts](prior.checked) match the [input checks](prior.original).
* [gap.lcs](gap.lcs) gives one-based variable indices with a trailing sign bit on each line. The names in order are 02,03,04,12,13,14,24,34,t,x,y,z,d,e,f,u,v,w. The [signed action table](data.json) stores pairs [output ket, sign bit] for each of 64 input kets. Qubit 1 is the least significant bit. The [rational expansion](pauli-expansion.json) lists [X mask, Z mask, rational coefficient] with X before Z.
* [Permutation checks](verify.py) test involutions, all 96 within-row pairs on every ket, row products, all nine cross commutators and the sector maps. [Independent arithmetic](independent.py) starts from an exact rational Pauli expansion and incidence columns. It tests matrix symmetry and all equations, compares all 1,152 columns and computes all 64 projector traces. [Sign checks](signs.py) recover the unique row dependency and all sign corrections. These are local implementations, pending external review.
* [Lean](Probe.lean) checks 22 study declarations plus the guarded recovery theorem. These include the combined obstruction from the normalized group relations, equality of block sizes from the stated transfers, row checks by kernel reduction on signed basis indices, and the exact recovery test. The operator-to-group normalization, the eigenspace dimension argument and the interpretation of the finite actions as Hilbert-space operators are written proofs. There is no claim of an end-to-end Lean formalization.
* [Canon queries](queries) and the earlier odd-star examples were checked. The [native receipt](prior/native/triangle.out) of the earlier study is in the copied study. This study's [checked request](native/gap.checked), [output](native/gap.out) and [local results](native.log) refer to the six-label model.
* The [vector poster](preview.svg) accompanies the interactive diagram. The latter displays the geometry of joint signs, the incidence matrix and all signed paths through the eight rows. The [display tests](atlas.log) check 512 ket paths and all 384 transitions. Coordinates of the cubes are a layout of the three sign bits. They are not inferred physical positions.

## 4. Next foundational reduction

The obstruction here forces a noncentral commutator in every solution. A different question is whether an eight-row system admitting some Pauli solution can still have a strictly smaller unrestricted finite minimum. This construction does not establish a finite-versus-finite separation. It settles the failure of universal Pauli replacement with two disjoint split edges.
