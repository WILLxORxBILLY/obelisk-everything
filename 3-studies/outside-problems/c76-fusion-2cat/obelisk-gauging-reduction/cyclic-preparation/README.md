# Can the boundary prepare the cyclic sum?

**No in the shared-wiring calculus.** The boundary can turn the nested cup N into the disjoint cup D. It can randomize the turn and forget the outcome. It cannot prepare the pure ray N+D at any finite depth, even probabilistically with nonzero success. The obstruction concerns the preparation itself. It does not require a cap, a known bulk bit or a working detector.

[Lean proof](Cyclic.lean#L4762) · [Kernel output](cyclic.txt) · [Guarded bridge](Probe.lean) · [Exact enumeration](verify.py) · [Native checks](verify.txt) · [Audit](audit.log) · [Manifest](SHA256SUMS)

![Classical rotation and coherent cyclic projection both restore symmetry](rotation.png)

## The question and the operational boundary

Keep the two-site quaternion boundary from the [moving-cut experiment](../moving-cuts/README.md). We use eight wires grouped as four blocks U = R R*. A block u = (a,b,m) has quaternion tags a,b and middle site m. Its source and destination are Y(a),Y(b), where a quaternion is written (−1)^z i^X j^Y. Its dual u* = (b,a,m) has the same type. In each of the following two sums every composable assignment has amplitude one.

| Diagram | Four blocks in order | Site condition |
|---|---|---|
| N | u, v, v*, u* | Y(v.a) = Y(u.b) |
| D | u, u*, v, v* | Y(v.a) = Y(u.a) |

A one-block cyclic turn ρ sends N to D and D to N. The prior construction uses (N+D)/√16640 and its matching cap. The basis counts give squared norms 8192 for each diagram, overlap 128, and 16256 distinct output words in their union. In particular N,D are linearly independent and nonorthogonal. The 128 common terms in the sum have amplitude two.

The question strips coherent addition of different wirings. The modeled paths retain quantum sums of hidden labels and ordinary classical alternatives. Each interfering ket and bra pair follows the same wire connections. Moving.Shared permits paired wire permutations, matched cup insertion, cap removal, composition, adjoint, spectators, and translations of any paired closed interval. Cuts can overlap and change size. Cyclic.Route includes all of Shared. It additionally allows different translations in ket and bra on a common closed interval, and changes of a path whose X labels are constant on each copy to another such path with the same two endpoints and the same constants. Central shifts do not affect either coordinate. The obstruction holds even in this enlargement.

An output matrix entry needs at least one path pair consistent with the output words and the same traced environment. Cyclic.reachable relaxes that trace condition to equal exchange bits on discarded wires. Cyclic.Supported requires this for nonzero entries only. This is a necessary support test. It does not assume arbitrary supported kernels are implementable. The physical interpretation assumes this expansion of the allowed instruments, as in the prior signed-path calculus. No claim is made about all morphisms of the linear category, all possible boundary Hamiltonians or a device supplied with a coherent routing ancilla.

## Direct kernel obstruction

On each strand let x and y denote the two copies' X labels. Let e and f be the two exchange bits. Introduce the pair of parities

    C₁ = XOR over wires of x AND (e XOR f)
    C₂ = XOR over wires of y AND (e XOR f).

Both vanish at the empty input. A cup adds every contribution twice, once on the strand and once on its dual. A common permutation preserves each XOR. A translation by a fixed group element adds the same X bit to every label on an interval. The extra contribution is that bit times the XOR of the exchange differences on the interval, which is zero because both paths close. This also works when the two translations differ. For constant X labels the sum depends only on the endpoint sites. Tracing equal exchange bits adds zero.

Thus a nonzero output matrix entry must have **both parities zero**. A classically selected branch cannot evade the test, because it holds on each branch. Summing outcomes, conditioning on any event of nonzero probability and normalizing all preserve a forced zero. The argument tolerates arbitrary phase weights on the permitted path pairs.

![Explicit exclusive words and the first nonzero parity](parity.png)

Use the actual output words n = N((1,0,0),(0,0,0)) and d = D((0,0,1),(0,0,0)), with quaternion indices in the order 1,i,j,k,−1,−i,−j,−k. Both are composable. Only the nested cup contains n and only the disjoint cup contains d. Their first parity is odd and the second is even. The target density matrix has entry 1/16640 there. Every allowed preparation has entry zero. The same reasoning works after swapping n and d. [Raw wire values](witness.json) use columns tag, exchange bit, reverse flag and X bit.

Cyclic.shared and conserved prove the induction. Cyclic.trace and zero handle discarded wires. Cyclic.obstruction and other exclude the two entries. Cyclic.classical gives the zero-preserving processing rule. Cyclic.noPrep and noScale rule out the target and every nonzero multiple, with generic coefficient type in noScale.

## Classification in the span of N and D

Write a kernel in this span as a NN† + b ND† + c DN† + d DD†. Evaluating at (n,d) reads b and at (d,n) reads c, independent of the 128 common terms. Hence b = c = 0. Conversely, the two diagonal summands use allowed cups. Rotation exchanges them, so rotation invariance requires equal diagonal coefficients. Positivity and trace one then leave exactly

    σ = (NN† + DD†) / 16384.

This is the equal classical mixture. Both σ and the pure target are invariant under conjugation by the same turn. They even have the same set of occupied basis words. Their diagonals need not agree. Cyclic.minimum invokes Obelisk.recovery_iff_constant_on_fibres on the invariant record and gives the off-diagonal coordinate that separates the two as mathematical matrices. It does not grant a measurement of that coordinate. The general-coefficient necessity follows from noCross. The explicit two-sided kernel equivalence and fixed-point calculation use integers in exactOrbit and fixedOrbit. The density-matrix normalization is the written argument above.

## A quantitative obstruction to approximation

Use squared fidelity F = ⟨ψ|σ|ψ⟩ for the normalized target ψ and any admissible density matrix σ. This section combines an exact finite certificate with a written positive-semidefinite matrix argument.

![Forbidden cross entries and the fifteen-group matching](bound.png)

Each matching has 256 distinct profiles of the eight X bits and eight exchange bits, with 32 basis words per profile. Number positions 0 through 7. For a nested word, take the two XORs (0,3) and (1,2) of its X bits, and the same two XORs of its exchange bits. For a disjoint word use (0,7) and (1,6). Encode each four-bit result by the X mask plus four times the exchange mask. Each of the resulting sixteen groups has 512 words. All common words belong to group zero on both sides.

Across N and D, C₁ is the binary dot product of the nested X mask with the disjoint exchange mask. C₂ is the dot product with the roles of the masks exchanged. The raw enumeration checks this reduction on every profile pair. In the [16 by 16 array](cross.json), 156 cells are forbidden, representing 40,894,464 ordered N-by-D entries. A matching of 15 forbidden cells pairs every nonzero row with a distinct nonzero column. Lean checks this permutation and the forbidden tests in Cyclic.certificate. Pair each of the 512 nested words in a matched row with one distinct disjoint word from its matched column. Those give 7,680 disjoint pairs of basis words, each with target amplitude one before normalization.

Factor a density matrix as a Gram matrix of vectors vᵢ with total squared norm one. For a paired i,j the matrix entry vanishes, so vᵢ and vⱼ are orthogonal. In the weighted sum defining target fidelity replace vᵢ + vⱼ by one vector of the same combined squared norm. This lowers the squared norm of the list of weights by one per pair. Cauchy–Schwarz gives

    F ≤ (16640 − 7680) / 16640 = 7/13.

The bound is attained under the parity constraints alone. Restrict the target amplitudes to all N words and just the group-zero D words, preserving multiplicity on the overlap, then normalize. The enumerator checks all remaining profile pairs and squared mass 8960. This does not show that the boundary can generate that optimizer. The available nested cup already attains 65/128, since its unnormalized overlap with N+D is 8320. Thus the actual supremum in the stated model lies between 65/128 and 7/13. The Hilbert-space inequality is a written deduction, separate from the Lean matching certificate and the exact Python profile counts.

## Detector controls

The [two-sample C76 detector](../moving-cuts/README.md) uses a coherent sum at both endpoints. We recomputed the following probabilities from its frozen 32 draw tables. Here a classical endpoint chooses N or D uniformly. At the output that means randomly selecting which normalized cap to test.

| Preparation | Readout | Untwisted | C76 |
|---|---|---:|---:|
| Classical | Classical | 129/16384 | 129/16384 |
| Classical | Coherent | 549/66560 | 549/66560 |
| Coherent | Classical | 1097/133120 | 1097/133120 |
| Coherent | Coherent | 237/27040 | 1181/135200 |

[Exact rows](controls.json) · [Native probe families](cases.json) · [Checked response](checked.json)

These are controls for that circuit. The preparation obstruction does not imply that every possible other detector is blind.

## Verification

The standalone [Cyclic.lean](Cyclic.lean) carries forward the preceding proof so that the new commands use the actual Shared, Moving, Cups and recovery definitions. The new namespace starts at line 4762. Lean 4.36.0 checked 510 main theorems including 39 new ones and the 22-theorem [guarded file](Probe.lean), one file at a time with -j1 -DwarningAsError=true. The audit accepts only propext, Classical.choice and Quot.sound. No builds or native decision shortcuts were used.

Both pinned Obelisk engines agreed on nine finite probe menus. The [expected core digest](expected.json) is 1153a296af2a3ec48f65206cef2df14abfea43c970c939add4961470f7adebc4. The finite tests use exact record equalities. They do not stand in for the all-depth proof. The [132 prior fixtures](fixtures.log) were replayed. Run `bash audit.sh` for the recorded checks or `bash replay.sh` to rerun the single-file checks, prior fixtures, native probes, exact enumeration and macOS figures. All generated files stay here. [guard.sh](guard.sh) checks the frozen inputs and preceding manifests.

## What the record forced

All nonzero entries of an allowed output density matrix pass both cross-parity tests, for either bulk bit. The target fails. Within the two-cup span, rotation invariance plus this support restriction fixes the equal classical mixture. The fidelity bound prevents convergence to the desired pure state even along a sequence of increasingly long admissible protocols.

## What it did NOT force

The equal mixture and normalized pure sum both pass cyclic invariance and have the same occupied basis words. Their entries at (n,d) are respectively zero and 1/16640. A rotation is available. A measurement of its eigenvalue with a coherent postmeasurement state is a stronger supplied instrument. The proof covers shared wiring and the listed extensions, with all discarded registers traced in the stated way. It does not forbid coherent sums in the mathematical linear span or prove that the larger physical theory has only these operations.

## Exact minimum repair

With only the retained operations no finite depth suffices. If the price is the number of uses of a coherent projector onto the invariant subspace of the four-block turn, zero is impossible and one suffices. On this orbit the projector (I+ρ+ρ²+ρ³)/4 sends N to (N+D)/2. The normalized input succeeds with probability 16640/(4 × 8192) = 65/128. This is a conditional construction that explicitly supplies the missing operation. Equivalently, the exact number of coherently added orbit alternatives needed is two. An arbitrary coherent gate or a nonzero off-diagonal entry alone need not give the correct amplitudes.

## Next foundational reduction

A proposed physical mechanism must violate at least one cross parity on an untraced pair of routes. The next question is whether a specified local boundary interaction can do that and generate a cyclic projection with no record of the route left in its environment. The witness (n,d) rules out any proposal that preserves both parities, without rerunning the C76 detector.
