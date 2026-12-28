# When three complementary pairs are forced

[Interactive test](instrument.html) · [Lean](Probe.lean) · [Exact calculation](derive.py) · [Reproduction](Evidence.md) · [Previous question](../three-01a2913b/Report.md)

**Yes within the braided Ising reading. No from two-setpoint admissibility or fusion multiplicities alone.** The six outcomes need not be postulated. They are the smallest orbit of a local channel test under complementary outcome and the two adjacent crossings on the first repeated Ising fusion channel. Their integer relations are exactly the ones obtained in the previous three-study comparison.

The decisive input is access to a coherent comparison of the two orders of fusion. The proof derives the unordered set of tests. It never picks three spatial axes. It does not single out a particular patch of a larger boundary.

## 1 · What the bare laws leave open

The [invariants](../../obelisk-v7/core/Obelisk/Primitives.lean) specify the two fields, their fusion boundary Γ, the setpoints and the admissibility of an exterior site. None stipulates an operation algebra or a multiplicity space. The same admissible points can be equipped with just an identity operation and a constant answer. This changes no setpoint equation. Such a record has one future class. [OPEN.md](../../obelisk-v7/OPEN.md#L3967) also rules out substituting a cell's two setpoints for its two contact ports.

The [single port sentence](../../obelisk-v7/core/Obelisk/Readings/PortAxiom.lean) gives a subtler obstruction. It holds on a singleton. And when distinct a,b,e do exist, let d=s(a,b,e). The guarded fourth-port theorem forces d distinct from the other three and gives reciprocal exchange at the complementary pair. It also forces

    d ≠ s(a,e,b),       d ≠ s(b,e,a).

The second inequality follows by swapping a,b. Thus one cannot freely reinterpret all three partitions of these four names as the same harmonic completion. [Lean checks](Probe.lean) cover both facts. This is a failure of that proposed derivation, not a prohibition on richer readings.

Even after adding the [Ising fusion ring](../../obelisk-v7/core/ObeliskV6/Fusion/Ising.lean), keeping just the basis coefficients forgets how different channel tests compose. A faithful stochastic realization on four labels uses a permutation G swapping within two blocks and D sending each label uniformly to the opposite block. Then

    G²=I,  GD=DG=D,  D²=(I+G)/2.

The operators I,G,√2 D realize the unnormalized ring over the reals. The normalized composites from I,G,D have only four possible values, and all commute. There is no incompatible joint test in that algebra. This rechecks [the recorded fusion-rule obstruction](../../obelisk-v7/OPEN.md#L3939). The example is a representation of the fusion table, not a braided category with the same coherent structure.

## 2 · Locate the first necessary comparison without naming a frame

Within the Ising rules, N is picked out as the only simple label without a simple inverse. Repeated multiplication from the unit gives

| Word | Multiplicity of 1 | Multiplicity of η | Multiplicity of N |
|---|---:|---:|---:|
| 1 | 1 | 0 | 0 |
| N | 0 | 0 | 1 |
| N² | 1 | 1 | 0 |
| N³ | 0 | 0 | 2 |

The first repeated simple output is N in N³. The minimality refers to products of simple labels. Every two-label product is multiplicity-free. If a vacuum endpoint is required, append the self-dual N, giving the corresponding four-N vacuum space. Word length describes composition, not elapsed time.

Take the coherent two-dimensional multiplicity space. Let P be the test that the left adjacent pair fuses to the unit and Q the corresponding test on the right. Each is rank one because each intermediate label gives exactly one path. These are the two natural unit-channel questions. No third is supplied.

The [positioned cup and cap laws](../../obelisk-v7/core/ObeliskV6/Bridges/PairingTemperleyLieb.lean) give e²=δe and efe=e, with the reversed identity as well. Here δ²=2, the Ising loop value squared. Normalize P=e/δ, Q=f/δ. Then

    P²=P,   Q²=Q,   PQP=P/2,   QPQ=Q/2.

This is stronger than knowing N²=1+η. It is an actual statement about the composition of operations. The [rational reading](../../obelisk-v7/core/Obelisk/Readings/Pairing/PairingIsing.lean) expresses it as T²=2T and TᵢTⱼTᵢ=2Tᵢ for adjacent indices, with P=Tᵢ/2.

## 3 · How the third distinction is forced

Set A=2P−I and B=2Q−I. These are traceless involutions. The sandwich identity gives tr(PQ)=1/2 by cyclicity. For any two traceless 2 by 2 matrices U,V, polarizing the Cayley–Hamilton identity gives UV+VU=tr(UV)I. Here tr(AB)=4 tr(PQ)−2=0. Therefore

    A²=B²=I,        AB=−BA,        (AB)²=−I.

No angle or inner product has been used. The two orders have the same projective class, and differ by a sign as operations. Every word in A,B reduces up to sign to I,A,B,AB. The four classes are distinct, since the commutation responses against A and B are respectively 00, 01, 10 and 11. Thus **three nonidentity questions** are forced by the first incompatible pair. A minimal closed noncommuting family has no other classes. Any two distinct nonidentity classes regenerate the same family.

This statement can be tested over the binary comparison alone. The native [comparison](native/crossing.result.json) builds the four answers from two atoms, a shared comparison and their composites. The Lean proof [Contact.cmp, linear, pair_read, exactPair](Probe.lean) uses the official binary composition, shows closure of the four response classes and proves the decoder using recovery on fibres. [Contact.incident_sign](Probe.lean) derives the negative interchange directly from the registered incident flip law at arbitrary size. A single local pair is used here. If different independent pairs exist, this proves a result for each generated family, not a global count of three.

### Recover the six ordered ports before choosing complex amplitudes

Use the group V of the four projective classes with its commutation bit β. This is a binary plane, intrinsically, since all its elements square to the identity and the two tests separate them. Its three nonzero points form an unordered set S.

For distinct u,v in S, form the maps Dᵤ(w)=β(u,w)u and compose them. Because every two distinct nonzero classes have β=1,

    DᵤDᵥ(w)=β(v,w)u.

This map fixes u and kills v. It is a rank-one idempotent. The reverse map fixes v and kills u. They add to the identity and annihilate each other. Conversely any nontrivial idempotent on V has a one-dimensional image and complementary one-dimensional kernel, and thus occurs uniquely in this list. The six ordered maps are **all** such idempotents. The construction commutes with every relabeling preserving the comparison. [Lean complement check](Probe.lean)

For the integral version take the free abelian group on S modulo the sum of its three tokens. This is the symmetric integral lift chosen here. Every two tokens give a basis, so the six ordered projections exist over the integers too. Choosing a basis for calculation only, the third line is the span of −u−v, the same line as u+v. This recovers exactly the [earlier ordered-port operators](../bsd-reading-01a2913b/Report.md). The integral lift and the ability to act with these endomorphisms are extra interpretations. A binary comparison by itself does not supply a physical device that performs the maps.

## 4 · Why the third pair can actually be read

Over the complex numbers C=iAB is another involution. It anticommutes with A and B. Changing the order or the choice of square root of −1 exchanges the two outcomes of C. Its unordered splitting survives. Over the reals AB has no real eigenline, so a real splitting cannot be presumed on this same carrier.

The [braided reading](../../obelisk-v7/core/ObeliskV6/Bridges/PairingIsingBraid.lean) makes this splitting accessible. One can derive the relative phase without putting in a quarter turn. On N⊗N the two channels are distinct and have multiplicity one. A channel-preserving crossing is scalar on each. The same local crossing rule on either adjacent pair therefore has representatives Rₚ=I+tP and Rᵩ=I+tQ after removing the common scalar. A genuine exchange transports the unit-channel test on the first pair to that on the second by the two-step braid. Equivalently we can require a nonscalar channel crossing. For a natural braiding, transporting the cup-cap endomorphism gives (RₚRᵩ)P=Q(RₚRᵩ), so t=0 would force P=Q, impossible.

Expand the braid relation. The entire difference equals

    RₚRᵩRₚ − RᵩRₚRᵩ = t(1+t+t²/2)(P−Q).

Since t≠0 and P≠Q, the ratio of the two eigenvalues is 1+t=±i. This uses the braid relation and composition, with no assumption of perpendicular axes. For either sign the inverse crossing is well-defined. Conjugation by Rₚ fixes A, takes B to ±iAB and takes that resulting sign to −B. Interchanging P,Q gives the other action. Thus the orbit under the two crossings consists of exactly ±A, ±B, ±C. In fact one seed suffices. The two crossings reach all six, and either handedness gives the same set.

Taking the projectors (I+U)/2 for these six signed observables gives precisely

    P₊+P₋ = Q₊+Q₋ = C₊+C₋ = I.

These are physical channel projectors in the unitary reading. This orbit is smaller than the set of all projectors on a complex two-dimensional space. It is the closure under the specified crossings, not arbitrary changes of basis. Simultaneous similarity transports the whole construction. It never requires fixing an external frame.

The earlier [IsingBraidImage](../../obelisk-v7/core/ObeliskV6/Bridges/IsingBraidImage.lean) calculation explicitly starts from perpendicular coordinate axes. Here the two channel idempotents and their sandwich coefficient replace that input. The induced permutations have order 24 as a group, checked by exact closure.

## 5 · Prove that these are all the relations

The four operators I,A,B,C are independent. For the trace pairing they are mutually orthogonal with squared values 2. This uses only multiplication and trace. Therefore an integer relation among the six projectors forces both coefficients in each opposite pair to agree. The three common coefficients must then sum to zero. This proves that the relation group is freely generated by four elements, with precisely two independent equalities between the three pair totals.

The real affine hull of the six projectors has dimension three and is combinatorially an octahedron. On this realization the centered trace pairing gives a regular one. That pairing is derived from a particular algebra. It does not define a metric on Γ.

The binary ordered projections and the complex channel projectors share this complementary presentation after the indicated lift. They are not the same operators. For example two ordered projections with the same image multiply to the right factor, whereas different noncomplementary Hermitian projectors here have trace overlap 1/2. No canonical assignment of the six named elements of one realization to the other is required or claimed.

## 6 · How sharply does the result depend on the local law?

There is a converse within this two-channel family. Suppose P,Q are rank-one idempotents in dimension two over the complex numbers, 0<λ=tr(PQ)<1, and the same invertible nonscalar local crossing obeys the braid relation. If the conjugation orbit of the complementary tests consists of exactly three pairs with affine dimension three, then λ=1/2.

Indeed put r=1+t. The braid polynomial is now 1+t+λt²=0. Conjugation by Rₚ fixes P and I−P. In a basis diagonalizing P, Q has diagonal λ,1−λ and both off-diagonals nonzero since their product is λ(1−λ). The two off-diagonal entries acquire factors r and 1/r. If Q maps into its own pair, it cannot stay fixed, and mapping to I−Q requires λ=1/2 and r=−1, contradicting the braid polynomial. Hence the crossing interchanges the other two pairs. Its square must send Q to Q or I−Q. The second case forces λ=1/2. In the first r²=1, hence r=−1 and λ=1/4. But this is the planar rival. Both crossing conjugations preserve the span of A and B, since ABA=tr(AB)A−B and the analogous identity holds for BAB. Its orbit has affine dimension at most two. This excludes it.

The [exact control](derive.log) really has six projectors and three complements at λ=1/4, with linear rank three instead of four. Thus counting six is insufficient. The missing test is independence of the three signed comparisons.

## 7 · The decisive collision

The two preparations C₊ and C₋ both give probability 1/2 on P and on Q. No decoder of these two probabilities distinguishes them. A single common P crossing transports them to opposite Q answers. The exact rank-one trace readings become 1 and 0. A single further comparison is necessary and sufficient on this menu. The [native recovery result](native/recover.result.json) gives five current profiles and six reusable states.

The [switch experiment](native/switch.result.json) has 54 distinct integer sums and 64 reusable states. After aligning opposite pairs, every one of the 4,096 comparisons of subset sums agrees with each of the three earlier studies. This tests all 12,288 comparisons in the common diagnostic. The linear proof in §5 explains why the equality extends to arbitrary integer combinations.

**Conclusion.** There is a local derivation without six supplied generators, a chosen triangle of ports or a spatial frame. It starts at a genuinely active Ising fusion comparison. Even before complex amplitudes, the commutation response yields three intrinsic nonzero classes and six ordered projections. The braid gives the operational third channel. The remaining global question is why a particular boundary admits or selects this coherent reading at all. The two-setpoint condition alone cannot answer that.
