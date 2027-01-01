# Joint sign decoding on a repaired Pauli menu

This is a written extension of the scalar [Wave8 width theorem, lines 12–225](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d92abba426b55635cc47e15e88d22c280556e9bf/2-core-and-proofs/20261222-repo-obelisk-v7-ship/papers/hc4-walsh-complexity/part-width.tex#L12-L225), applied to [Dec12 F26, §§1–4](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-drive-obelisk/obelisk-v6-wt/theorem-audit-2026-12-12/Composition.md). The extension concerns multiple requested signs exposed to one common decoder. Neither source alone makes that demand. No external priority or new Lean result is asserted here.

## Comparison bank and collision search

Supply a covering family of nonempty masks on t sites, with binary span C of dimension h. Each installed mask p supplies every independent X/Z choice on its support. Use X,Y coordinates for the binary Pauli grades. Ignoring phases, a choice is (p,b) with b supported on p, since XY is proportional to Z. Comparing two choices differing only at one covered site produces (0,eᵢ) by XOR. All-X choices give (p,0). The *completed* label bank is therefore

    W = C × F₂ᵗ,     B((p,b),(p′,b′)) = p·b′ + p′·b.

Closure here describes generated expressions. Testing all those expressions as input cases is a hypothesis. The individual installed list need not contain them. The scalar side of the theorem needs only these binary data, free affine operations including constants, and permission to multiply two earlier available bits with unlimited fanout. It requires no probability law.

Choose the Hermitian representative of each coordinate 00,10,01,11 as I,X,Y,Z. Complex conjugation in the computational basis followed by conjugation by the all-X Pauli flips Z only. Composing with conjugation by X on sites z gives the orientation sign exponent

    q_z(p,b) = p·b + z·b.

This realizes the sign convention mathematically. It does not implement complex conjugation as a physical channel. Every q_z has polar form B. The radical consists of (0,u) with u orthogonal to C. Its dimension is t−h.

Start with the consequence of a missing distinction. For fixed z, the affine record of p and the h pairings of b against a basis of C leaves q_z ambiguous iff z lies outside C. An explicit conflicting pair is (0,0) and (0,u), where u annihilates C and z·u=1. Two cases are minimal. Solve for u by elimination. Thus q_z descends through the polar rows iff z∈C. By the period test below, when this fails *no other affine record of 2h bits works either*. Appending z·b repairs it. Alternatively one product suffices at width 2h, by accumulating one paired term with z·b.

Repeat the collision search, starting with C and appending zᵢ whenever it separates a remaining pair. Fix δ such zᵢ independent modulo C, possibly none. The resulting δ rows are independent on C-perpendicular. All 2^δ sign patterns occur on the old zero row, so δ additional bits are necessary and sufficient there. Continuing with any dependent demands would require accounting for their components in C once nonlinear encoding is permitted. The theorem below demands exactly q₀ and these δ signs. Every request may arrive after encoding, with multiple uses allowed on the same classical record.

## Theorem

Let J(w) count paid two-input AND gates in an acyclic XOR–AND circuit emitting w affine combinations of its inputs and gate results. A free, deterministic decoder may access only those w bits and the question. It must give all demanded answers exactly on W. Then

    J(w) = impossible                              if w < δ+1
           h − floor((w−δ−1)/2)                   if δ+1 ≤ w < 2h+δ
           0                                       if w ≥ 2h+δ.

The terminal zero matters. The scalar case δ=0 is the earlier rank theorem with q₀ vanishing on the radical. For δ>0, freezing the additional answers and applying the scalar theorem to a w-bit panel would undercount the cost.

### Proof

Choose independent basis masks cⱼ of C. Write p in basis coordinates aⱼ and xⱼ=cⱼ·b, yᵢ=zᵢ·b. The map b↦(x,y) is onto and admits a linear section. Restriction to one such section gives a lower bound on the full problem, and ignoring the extra coordinates gives the converse construction. In the reduced bank every triple (a,x,y) occurs independently. The requested vector is equivalent by XOR to

    (f,y),     f = Σⱼ aⱼxⱼ.

Since h≥1, this vector takes 2^(δ+1) values. The force test is equality of the vector on each attained record fibre. It rules out w<δ+1.

For a circuit with s gates let K be the kernel on the 2h data coordinates (a,x) of the input-linear parts of the 2s operands, holding y fixed. Then dim K≥2h−2s. Induction in circuit order gives unchanged gate outputs on every translation by k∈K. Hence the emitted panel Q shifts by a fixed linear function of k, the same for every input. A collision at fixed y propagates under all these translations. Comparing f before and after translation forces the difference of the two data points into K-perpendicular for the nondegenerate polar form of f. Therefore Q uses at least 2^dim K values per y. Distinct y require disjoint sets of values, giving

    w ≥ δ + dim K ≥ δ + 2h − 2s.

If w<δ+2h and w=δ+2h−2s, each coset of K-perpendicular at each y must be a single panel fibre. That would make every element of K-perpendicular a period of f. Its dimension is positive and f has no nonzero period, since its polar form is nondegenerate. Thus the inequality is strict, yielding the claimed lower bound. The same period argument on W proves that every affine record forcing q_z needs at least 2h+[z∉C] bits, since its kernel consists of periods, precisely those radical elements killed by z.

For the upper bound transmit all y and, in the middle range, expose both arguments of j=floor((w−δ−1)/2) pairs. Compute and transmit the XOR of the remaining h−j products. The decoder finishes j products and XORs in the requested yᵢ. In the last range transmit the entire reduced input. All these are common panels and each construction meets its bound. ∎

## What repair changes

The following consequences use the full-state, exact, delayed sharp Pauli contract. Supply one quantum encoder, no free classical flags, and any unknown input, possibly entangled. Read a single chosen observable per preparation. By F26, or by splitting off h hyperbolic pairs and t−h central labels, the generated algebra is a sum of 2^(t−h) copies of M_(2^h). A sharp reader pulled back by a unital CP map attains Schwarz equality, so the algebra of all readers must surject onto this algebra. Each simple summand needs its own defining representation. Dephasing between central sectors attains total dimension 2^t, using h coherent qubits and t−h classical bits at minimal coherent size.

Each added all-X axis (zᵢ,0) pairs with a surviving radical direction. Since (0,b) is already present for every b, the single-axis repair under that transvection increases rank by one and alternating rank by two. After δ repairs the span is (C+span{zᵢ})×F₂ᵗ. The exact carrier still costs 2^t, now with h+δ coherent qubits. The dimension of the lost central space equals the shift δ in the *old bank's* joint decoder curve. In contrast the repaired bank's scalar q₀ needs h+δ ANDs at width one and 2(h+δ) bits at zero gates. The bank changed. This operation cannot restore data discarded by an already applied old encoder.

With uniform counting on the old bank, (a,x,y) is uniform, y is independent of f, and Pr(f=1)=(1−2^(−h))/2 by averaging over x for each a. The target entropy in bits is δ+h₂((1−2^(−h))/2), strictly below fixed width δ+1. The detector differences on the whole bank have 2^(t+h)−1 nonzero possibilities when every linear test is supplied. Restricting to B rows alone leaves only 2^(2h)−1 nonzero reports and loses the radical. No Hilbert dimension follows from those cardinalities without the quantum contract.

The physical model of [Dec12 F27, lines 7–55](https://github.com/WILLxORxBILLY/obelisk-everything/blob/243185caaf5a09a96cb0eba3c5782907bdcf5c40/20261222-drive-obelisk/obelisk-v6-wt/theorem-audit-2026-12-12/Gravity.md#L7-L55) allows auxiliary involutions and fixed data-axis words. A correcting grade (z,0), z≠0, supports a quarter-turn iff z∈C. Necessity follows from the Pauli expansion in the span, and sufficiency by assisted conjugation of successive axes. Its exact cost by that source is 2ℓ−1 pulses for the shortest installed mask XOR of z. After installing z itself this is one pulse. This is a separate synthesis task from evaluating signs.

The vector circuit is uniform given bases by binary elimination. Its optimal paid AND depth is one if J>0 and finite, zero at J=0, with free affine depth and unlimited parallelism. Returning retained inputs and clean work bits is possible by compute, copy the panel and reverse, at most 2J Toffoli operations with free reversible affine operations and fresh targets. The panel alone is generally irreversible, as seen by fixing y and taking a=0 with multiple x at minimum width. No scheduler, latency, hardware or autonomous occurrence follows from these logical costs.

**Small control.** Take t=2, C generated by 11, z=10. At w=2 each of q₀ and y is separately free. Their joint target costs one product by the proof, and three bits give a free panel. Radical witness 11 flips y. The repaired carrier changes from one qubit plus one bit to two qubits at the same total dimension four. This is smallest with h,δ both positive. The companion script checks the full mask enumeration through t=3 and all zero-product panels for this instance, and performs a separate collision check excluding every one-product panel at h=2,δ=1,w=3.
