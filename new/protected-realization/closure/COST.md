# When a conditional command is expensive

Use the [classified service](ACTION.md) with readouts e, j, f and s, as in the [original width problem](../FRONTIER.md). Costs below concern sharp computational labels with their coherences preserved. No physical observer is assumed to know an unknown state.

## Theorem 2. Exact width including K

The least binary width with affine readouts and invertible affine label updates for **every** command, including K, is **4,440**. Mixed encodings of controller and reference are allowed. The corresponding minimum with only ordinary updates required affine is 74. This is a price of eliminating nonlinear label gates in this model. The four data wires are additional under either rule.

**Lower bound.** Every encoding must contain the span of all future readouts in the affine span of its bits. Count the constant once. From the pullbacks of e, Theorem 1 gives every function of x (120), t times every even mask on A (119), and e (1). There is no further controller term. This already separates the controller.

The reference contributes s and the span of F_x(y) as words vary. These are degree at most two, constant-free, with 36 coefficients per x. For the polar form D of a polynomial define τ(D) as the sum of D(p_i,r_i) on the four hyperbolic pairs HYP. It is invariant under B-isometries because the bivector ∑ p_i ∧ r_i is the inverse pairing. Equivalently, contract the strictly upper coefficients of D with the corresponding entries of the alternating inverse matrix. For a letter the polynomial B(a,y)η(a,y) has τ=q(a)=1 by the dual pairing identity. Composition pulls back polar forms and adds them, so τ is common to all x by the uniform parity rule. There are 119 independent equalities here. The additional evaluation sum in Theorem 1 is independent since it detects a single linear term. Thus the F span has dimension at most 120·36−120=4,200.

To attain it, pure Pauli actions give 959 linear dimensions. At address 1 alone take all products T₁ T_a with a charged perpendicular to 1. The corresponding local polar defects η+M*η span 15 dimensions. Close this span under **even pullbacks** by T₁ T_a. The cocycle identity D(NM)=D(M)+M*D(N) puts every resulting vector in the even defect span. [width.py](width.py) obtains rank 27, filling the trace kernel. All other coordinates can have identity M by Theorem 1. The certificate repeats this calculation at each x with the same even-pullback test. An ordinary letter adds one uniform trace dimension. Hence 959+120·27+1=4,200. Adding s and removing the shared constant gives 239+4,201=4,440.

**Upper bound and executable synthesis.** Pack each local polynomial into eight linear and 28 square-free quadratic bits. At x choose a linear monomial L_x evaluating to one on x and a trace-one quadratic adjusted by L_x to vanish at x. Eliminate those two pivots to get 34 independent local coordinates. Add 119 pairs of L_x and L₁ on addresses x and 1 respectively, and one sum of the adjusted trace-one terms across all addresses. Append s. The controller uses a basis of its own future span modulo one. Global y bits are present since every linear monomial summed across addresses has even evaluation sum (each coordinate has even weight). Thus the chart is injective. Pullbacks preserve its affine span. Invertibility follows also from finiteness and the underlying permutations.

Run width.py for the lower ranks and full compilation. Function full(a,b,c,m) returns 4,440 rows, bit zero denoting the constant. The replay checks the local polynomial expansions at every y, exact membership of every pullback and full rank for all 121 matrices. K compiles to 10,877 CX by the specified row reduction. No claim of minimal CX count.

One direct load from 19 compact labels uses 4,440 zero targets plus 4,594 scratch bits (120 indicators, six reusable prefix products, 28 reference products, 120 masked t and 4,320 masked monomials). For each indicator flip zero literals, compute the eight-way AND with seven CCX, undo six prefixes, restore literals. Compute remaining products. XOR into chart with 20,210 CX, then uncompute scratch. Total 12,056 CCX and 2,048 X. Clear compact inputs by 1,376 CX. Reverse for unloading. This deliberately simple pre-encoding schedule assumes trusted operations. Persistent protected storage with data is 4,444N. Encode each wire as in the [original ledger](../REALIZATION.md).

## Theorem 3. Exact non-Clifford count for the joint data action

Allow arbitrary Clifford gates, clean stabilizer work in the specified zero convention, and count CCX (equivalently CCZ). A unitary circuit with restored work requires **two**. With Pauli measurement, reset and classical feed-forward the minimum is **one**. These counts hold for the conditional data operation with exposed j, and for the full issued K on the 4,440-wire affine chart. The lower bounds permit arbitrary sharp basis encodings with both a hit and a miss. Encoding and decoding are separate.

In the H basis of data wire 0 let d denote that bit. The conditional data operator is Q^(jd) where Q=(XZ)₃ X₂, Q²=−I, by the signed product expansion in the original contract. Compute w=jd by CCX, use CZ(w,3), CX(w,3), CX(w,2). Either uncompute by CCX or measure w in X. Outcome m contributes (−1)^(mjd)/√2. On minus apply CZ(j,d). Both corrected Kraus operators are identical, so coherence even with spectators survives discarding the record. Undo H. Reverse the controlled factors for the inverse, using fresh work. [magic.py](magic.py) checks the two signs, both directions, and a missing-correction witness. For the wide chart j can be exposed by a linear basis change. In the supplied controller basis j is already a wire.

**Unitary lower bound.** Write [A,B]=ABA⁻¹B⁻¹. For a circuit U with at most one CCZ surrounded by Cliffords, any Paulis P,L obey

    [[U P U⁻¹,L],L] = I.

Conjugate into the frame just after CCZ. The inner transformed Pauli is a Pauli times a diagonal ± sign (finite difference of the cubic phase). Commuting with the transformed L gives a constant sign times a diagonal first difference invariant under the same translation. This proves the identity including phases.

Pick one legal input label of each j. P is the X translation by their bitwise difference. On the two output label sectors with clean work, U P U⁻¹ swaps them and applies Q^d in one direction and Q^(−d) in the other. Absorb the two H gates into the free Cliffords. Take L=X on d. The two-sector space with *all* data is invariant under both operators. The second difference of ±d modulo four is 2 at both d values, so the double commutator is **−I** there. Behavior off the promise cannot repair this contradiction. The same proof works for the adjoint.

**Adaptive lower bound.** The equal superposition of two computational labels is a stabilizer state. With d in plus and target bits zero, the output support projects onto (j,d,jd) by selecting an output label bit distinguishing the two branches, possibly complementing it, and the flipped data bit. This four-point graph is not affine. Stabilizer states have affine computational support and affine projections. Every nonzero branch of a stabilizer-only exact deterministic implementation would have to yield that same pure output, impossible even allowing discards.

## Explicit charges for protected execution

Use the parent injection, initialization and ideal-cut model with N=7^ℓ, distance 3^ℓ. Each injected CCX costs one encoded CCZ resource triple, two transversal H, three transversal CX, six padded corrective slots, a recovery cut and 3N Z reads. Each resource triple needs three encoders, three H and a physical CCZ under trusted preparation. One encoder uses (N−1)/6 nodes of six fresh zeros, three H and 30 CX. Each ideal block recovery uses N−1 meter preparations, reads and resets, 6(N−3^ℓ) couplings, one ROM lookup and N Pauli slots. No charge is hidden in a relative-phase quotient.

| One K after loading | 74 labels, restored work | 74 labels, measured work | 4,440 labels, measured work |
|---|---:|---:|---:|
| CCZ triples | 21 | 20 | 1 |
| Gate slots divided by N | 364 | 354 | 10,894 |
| Destructive reads divided by N | 63 | 61 | 4 |
| Peak blocks plus separate meter | 82 | 82 | 4,448 |
| Block recoveries | 1,801 | 1,797 | 13,337 |

The measured schedules allocate a fresh encoded zero per K. For the narrow version the slot breakdown is 190 CX, 42 H, two CZ including padded feed-forward, and 120 injection corrections. Recover all 82 at each injection, 79 before measuring work and 78 at exit. The wide version uses 4,448+4,445+4,444 block recoveries. Work X read is by sitewise X followed by parity. The narrow 19 label products are optimal in the binary product model only. Twenty is a full-circuit upper bound there. Neither a general 20 lower bound nor a global optimum across widths follows.

For the **72-letter** phase at 112, ordinary circuits use 10,372 CX, 152 X, 48 H and 20 Z. Charging one end cut per ordinary letter and the narrow measured schedule for each K gives **19,088N gate slots**, 480 triples, 24 zero blocks, 1,464N destructive reads and 46,872 block recoveries. Start with 78 encoders and the narrow load (55 zeros, 32 CX, 55 CCX). Add 1,440 resource encoders and 24 work encoders. Unload by reversing the clean initial map if requested. These are explicit serial budgets with just-in-time resources, no routing cost inside the declared graph, and trusted classical computation. They exclude any extra optional orbit port, bypass routing or nonorthogonal frame acquisition.
