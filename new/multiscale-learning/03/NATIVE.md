# I · A writable relationship register from F18

**Contract.** In the archived profile model, + is profile otherness (binary sum), B is the given alternating binary comparison and T(a,b)=b+B(a,b)a is the directed turn. Circuits are fixed straight-line expressions on profiles with reuse. Only the final question needs a scalar comparison. The right endpoint R of a cell is fixed and outside the radical. Its left endpoint P is an arbitrary grade. This part needs no geometry, clock, analog field or sampling law.

## Exact two-turn transport

For d=B(P,R) and **any fixed destination direction** U, produce the profile dU without reading d. Choose the program once from the fixed wiring.

* If B(U,R)=1, put A=T(R,P)+P and take T(U,A)+A. The intermediate A is dR, so the result is dU.
* If B(U,R)=0, take T(P,R)+T(P+U,R). Both controls have the same hit d. The R and dP terms cancel, leaving dU. This works even between mutually orthogonal planes. It costs the ability to combine profiles across the planes.

In particular the distinction at a relationship can itself become the actor at a different relationship. No scalar-to-profile command is needed. The construction is insensitive to every other detail of P.

**Sharp cost.** Count only turns and allow free fixed profiles, copying and profile sums. Suppose dim V≥2 and U≠0. Zero turns only give a constant or P plus a constant. Neither has the desired rank-one linear part except in dimension one, excluded here. One turn suffices iff B(U,·)=B(R,·). In that case return T(U,P)+P.

For necessity the actor and recipient must each be a constant or a constant plus P. The hit is affine since B(P,P)=0. A variable actor with nonconstant hit contributes a nonzero second difference. In directions X,Y this is ℓ(X)Y+ℓ(Y)X for the nonzero linear part ℓ of the hit. Take ℓ(X)=1 and Y≠0 in its kernel. Further sums cannot remove this difference without cancelling the turn. A constant hit leaves only a constant or the identity linear part. A constant actor A leaves the linear part A B(A,·), possibly plus identity. That last option is invertible since the rank-one term squares to zero. The rank-one equality forces A=U and equal functionals. Thus two turns are optimal in all remaining cases. This lower bound concerns the stated profile grammar, not arbitrary imperative circuitry or a restricted promise on P.

## Reversible overwrite, no blank register

Choose a crossing U with B(U,R)=1. Such a crossing exists exactly off the radical. The internal coordinate K=P+dU lies in the kernel of B(·,R). Thus P ↔ (K,d) bijectively. For a second cell Q,S with crossing V and e=B(Q,S), compute

    P′ = P + dU + eU,       Q′ = Q + eV + dV.

Use the transport expressions above for every term. The new contacts are e,d. Both internal coordinates and both right endpoints are unchanged. The same word in the new endpoints is its exact inverse. An unknown stale bit has been replaced, the incoming slot now holds the old answer, and both cells can be used again. The two cells can have unrelated hidden coordinates. A probe is a native compare. It leaves the stored profile unchanged in this expression model.

If R is radical its relationship is identically zero. Otherwise a single physical distinction in the binary sense is necessary and sufficient for this observable. A reversible overwrite that also fixes the internal coordinate and leaves the source intact needs at least two residual states somewhere, since the two prior answers would collide. Exchange uses the source for precisely this purpose. A zero-space erasure claim would silently discard one answer. Reversibility refers to the map on the named registers. The interpreter uses temporary expressions. Physical scratch erasure, occurrence and scheduling are separate.

## Computation and reduction

For m such cells hold the K coordinates fixed. Every binary map F on the m contacts lifts to a profile circuit by adding (dᵢ+Fᵢ(d))Uᵢ to each left endpoint. To see realizability choose two crossing directions X,Y with B(X,Y)=1. Transport each contact onto both rails. XOR is profile addition. T(aX,bY)+bY gives abX. A second projection transfers between rails as needed. Constants and any Boolean formula follow. A result on X can be transferred by the same two-turn lemma using its partner Y. This construction can be exponential in the truth table and charges all temporary wires. The lift is bijective exactly when F is bijective. More generally the minimum residual alphabet for injectivity with K preserved is max_y |F⁻¹(y)|. Enumerate each fibre for sufficiency and use the formula construction on the index bits.

For any grouping retain the parity of each group of contacts, or the lifted joint tests of the preceding report when those are the allowed questions. Exact reduction for a contact map holds precisely when equal records still agree after it. In particular exchanging two entire equal-shaped groups pointwise exchanges their parity summaries and preserves every private K. Exchanging only one child across groups can change both parent parities on equal records. For example 00|00 and 11|00 agree until their first children exchange. Keeping all contacts suffices at any later refinement. Keeping the carrier itself is necessary for questions about K outside the contract.

## Native evidence

Transfer.obl executes a pair swap on the 0/1 and 6/7 planes of E with arbitrary extra grade components in the test family. It verifies both answers and full grade reversal, plus a nonlinear three-cell toggle. transfer.py checks the full E transport identity on 16,711,680 triples (nonzero R), and separately enumerates every one-turn program normal form in a four-dimensional symplectic example. The 225 nonzero direction pairs split 15 versus 210. Exchange.lean checks both local Boolean identities, the abstract slot swap and reversal, stream transport and the counter splitter. The lower bound and compiler are written proofs.

These operations already give an exact mathematical writable read–return interface. They say nothing by themselves about a noisy apparatus. A system interpreting the same grade operations with a permanently silent external port satisfies the grade identities. Hence a signal, an enacted clock and a measurement interface cannot be inferred from them. Parts II and III test a specified archived realization separately.
