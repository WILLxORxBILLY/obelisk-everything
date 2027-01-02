# Full signed covariance forces a moving associator

**No global scalar crossed associator works with the common translation rule.** This obstruction persists with arbitrary U(1) junctions, after restoring the central sign of the actual rotations, and for a reversal of coefficients on the change of frame. Just one quaternionic plane, its return characters, and one axis exchange suffice. Dropping the exchange gives an explicit solution on the kernel. Allowing mixed phases to depend on the reference gives a coherent solution for the full action. On the [common controller](COMMON.md), every deterministic equivariant register tracking those phases through arbitrary future tests must retain all **61,440** frames.

These are statements about one specified scalar coherence problem. They do not assume all possible defect categories are pointed. They do not supply an experimental phase reference.

## 1. Precisely which diagrams

Use the group G of signed labels with multiplication built from η in [bank.py](bank.py), E of signed automorphisms from [signed descent](SIGNED-DESCENT.md), K of all 256 inner characters, and χ_g ∈ K for conjugation by g. Thus χ_g=χ_{πg} where π is grade. Let X be a nonempty left E-set. Use the **same** translation for a label g and its signed return χ_g, as in [COMMON](COMMON.md). For the semidirect product Γ=G ⋊ E put

    (g,e)(h,f)=(g e(h), ef),     p(g,e)=χ_g e,     x·A=p(A)⁻¹ x.

The right action fixes our bar convention. A scalar associator Ω on Γ compares the two products of three labels. Its pentagon is δΩ=0. On pure G demand the published class β, represented by F(a,b,c)/2 with F(a,b,c)=η(c,a AND b). On pure E demand **zero class**. This allows arbitrary coherent intertwiners and their rephasings within this crossed model, including mixed phases depending on the entire signed history element e. A nontrivial anomaly intrinsic to E would be an additional resource.

For a boundary, require junction phases J with

    J(x·A;B,C) − J(x;AB,C) + J(x;A,BC) − J(x;A,B) = Ω(A,B,C).

In particular Ω restricts trivially in cohomology on the stabilizer of every frame, by substituting loops in this equation. We also allow more general Ω(y;A,B,C) descending to an E-equivariant label y in a quotient Y of X, with δ taken on the right action groupoid. This replaces a constant bulk phase by a controlled one. On this quotient the pure-G comparison is still a fixed group representative of β at every object, up to object-independent pair gauge. Pure-E phases have zero class on the quotient action groupoid. For Y a point it is the first problem. A fixed scalar group cocycle cannot be shown to exist by writing down only frame-dependent transition rules.

For example, the usual tensorator of e on two G-labels and a scalar intertwiner for composing e,f acting on one label appear as the mixed terms in

    Ω((g,e),(h,f),(k,d)) = β(g,e(h),ef(k)) + λ_e(h,f(k)) + τ_{e,f}(k).

Here β on group elements denotes the representative and group actions on arguments are written explicitly. Expanding δ gives the monoidal comparison, consistency of the two lifts, and triple composition equations. The obstruction below allows *every* Ω obeying the stated restrictions, even without assuming this form.

## 2. The local three-restriction identity

Let P be the quaternion subgroup over any charged plane. Choose a lift e exchanging two of its nonzero grades i,j. It may send the actual generators to either sign of each other. For example T₃ exchanges 1 and 2, and T₁₆₇ exchanges 53 and 146. The characters of both axes lie in the full signed group, since the canonical lift of an actor a squared is χₐ. We need only these inner characters and the exchange. Define

    D : P × P → Γ,       D(u,v) = (u v⁻¹, χ_v).

It is a homomorphism since χ_v acts by conjugation by v. Its first axis is the ordinary P. Its second axis is fixed on every common frame because pD(1,v)=1. Its diagonal is pure E. Conjugation by (1,e) acts by e on both arguments of D. In particular the class of D*Ω must be invariant under this simultaneous exchange for a global Ω.

**Lemma.** For any such invariant class C in H³(P × P,U(1)), its restrictions C₁,C₂ to the axes and CΔ to the diagonal satisfy

    CΔ = C₁ + C₂     in H³(P,U(1)).

To prove it, use the natural connecting isomorphism to integral degree four. On P=Q₈, H¹(ℤ)=0, H²(ℤ) is the group of the two independent sign characters x,y under the connecting map, and H³(ℤ)=0. For the last equality, P acts freely and orientation-preservingly on S³ by unit quaternions. The quotient has H₂=H¹=0 by duality and finite fundamental group. Its π₂ vanishes, so H₂(P,ℤ)=0 by the Hopf exact sequence. The universal coefficient theorem and finiteness give the claim. Thus integral Künneth in degree four has the two axes and the external H² ⊗ H² summand, with no Tor contribution. This is an internal direct sum, natural for the simultaneous exchange. The mixed component is a binary 2-by-2 matrix. Exchanging x,y in both factors requires the two off-diagonal coefficients to agree. Pulling to the diagonal, those terms cancel because integral degree two classes commute.

The square of either connecting class is zero on P. Indeed in binary cohomology x²+xy+y²=0 by the central-coordinate coboundary. Multiplying by x and taking halves makes x³/2 zero since the half sum of x²y and xy² is the coboundary of x(g)y(h)/4. The connecting image of x³/2 is exactly the square in question, since x² is reduction of the integral connecting class. The same holds for y. Thus the entire mixed component has zero diagonal. This proves the lemma. As a finite check the normalized [nine-bar cycle](CYCLE.md) gives the matrix of doubled evaluations for the mixed terms xᵢ²xⱼ/2 with integer numerators

    0  −3
    1   0 .

Hence the same cancellation holds directly on the detector, including the two distinct off-diagonal integer orientations.

**Contradiction.** C₁=β|P is nonzero, C₂=0 by the common-frame stabilizer, and CΔ=0 by the pure-E condition. These violate the identity. If an external anomaly is offered as a repair, its restriction to the pure-return characters must pull back to β on every such P. This is a necessary condition only.

This proof still works for a scalar local system with a sign character on E and ordinary coefficients on G. Such a character vanishes on K, since its restriction is invariant under all charged transvections, hence zero on every charged direction. The simultaneous exchange can now negate the pulled-back class. Negation fixes its order-two mixed component, so the cancellation is unchanged. This is a separate argument from twisting coefficients on G itself.

## 3. Why spin and endpoint adjustments do not evade the test

Take the actual orthogonal operators Rₐ=(1+Jₐ)/√2, acting on the real representation. They generate a lift of E and contain every Jₐ=Rₐ² and −I=Rₐ⁴. With that lift in place of E, let it act on the same reference through the projection. Replace χ_v in D by the actual operator J for the signed element v, i.e. its image under the representation of P. The same proof applies, now with a faithful diagonal P instead of its quotient. Its only ingredients are the conjugation law, cancellation of the two shifts on X, and the exchange. The scalar spin sign becoming available on amplitudes cannot by itself repair this coherence equation. If instead that sign moves a separate physical frame, the pointwise-stabilizer premise must be checked again.

The two axes and diagonal give a relative defect test. Pairing the three restrictions with the common nine-bar cycle yields unit product under the lemma. A β reading on the first axis forces a compensating minus on the second or the diagonal. A change of section at the endpoints adds coboundaries, which vanish on this cycle. Geometrically the spin lift e₃e₄,e₂e₄ in [ARCHIVE §8](ARCHIVE.md#8-positive-rays-the-pin-correction-and-the-order-64-extension) supplies a P. An independent nappe or a relative marking pulled from another factor cannot solve the problem if the enlarged diagram retains the tested subgroup and acts trivially there on those extra data. A relative modification that changes a loop's stabilizer or contributes a nonzero diagonal class is genuinely different. The full normal-link calculation in [LINK](LINK.md) explains why changing which paths are permitted can matter. No identification of the abstract sign with physical parity is used.

## 4. Sharp positive controls

All formulas here take binary values, interpreted as half phases. Write a,b,c for the grades of g,h,k. Let r(x) be the coordinate of x relative to any chosen origin of its K-orbit, so r(χ_d x)=r(x)+d for a K-free reference.

**Inner characters alone.** For A=(g,χ_u), B=(h,χ_v), C=(k,χ_w) the maps A ↦ a and A ↦ u are additive. Use the frame-independent cocycle and junction

    Ω(A,B,C) = F(a,b,c) + F(u,v,c),
    J(x;A,B) = F(r(x),a+u,b) + F(a,u,b).

Expansion gives δJ=Ω since r advances by a+u and F is symmetric in its first two slots. The second summand of Ω supplies a composition intertwiner. It is zero on pure E here. Thus adding the single exchanging lift to the inner kernel already changes feasibility.

**Every signed word, with controlled comparisons.** For unrestricted E take

    J(x;A,B) = F(r(x), a, e b),
    λ_e(x;b,c) = F(r(e⁻¹x), b,c) + F(r(x), e b,e c),
    Ω(x;A,B,C) = F(a,e b,ef c) + λ_e(χ_g x;b,f c).

Actions on grades denote the projections. Expansion gives δJ=Ω for arbitrary inputs. Consequently δΩ=0, including every mixed pentagon. The intertwiners satisfy λ_{ef}(x;b,c)=λ_f(e⁻¹x;b,c)+λ_e(x;f b,f c) by cancellation, so their composition needs no further phase. Pure E has zero phase and pure G realizes exactly the pinned F, with the original junction of [FRAMES](FRAMES.md). This is a groupoid realization with mixed phases controlled by the moving reference. It evades the contradiction precisely because conjugating a restricted cocycle also changes the point of evaluation.

## 5. How much reference dependence is necessary?

For the specific 61,440 labels in [COMMON](COMMON.md), **no proper equivariant quotient Y of X suffices** for the mixed phase. This holds even when J retains the full X and only Ω must descend to Y.

The stabilizer of the seed contains the signed H₁ in COMMON. Its projected action on V is irreducible since it has orbits of lengths 135 and 120 on nonzero singular and charged masks, respectively, and both sets span. Moreover it realizes the exchange of 1 and 2. In the spin-matrix generators of [subgroup.py](subgroup.py), apply 27,29,252 in that order. These are indices for the matrices of H₁, not an assertion that the three bare F18 turns spell the same word.

At the projected seed y, the K-stabilizer is H₁-invariant. If it is K, the subgroup generated by K and the exchange in H₁ fixes y. Thus evaluating Ω there gives an ordinary cocycle on G semidirect this subgroup. The second axis still fixes the actual seed in X, so its junction still trivializes the restriction. Section 2 gives the same contradiction. Otherwise the K-stabilizer is trivial. Transitivity and normality make Y K-free. The minimum in COMMON, using its stated maximal-subgroup classification, forces |Y|≥61,440, so the quotient is bijective. Section 4 attains equality.

Equivalently, suppose a deterministic monitor must track all future **mixed scalar values in a fixed convention**. Identify launches giving identical responses after every possible future word and choice of triple. The equivalence is preserved by each letter, hence by the finite group they generate. It therefore yields exactly the sort of quotient just excluded. This prices a fixed scalar service, not gauge-invariant holonomy alone. Perfect quantum records for all those deterministic future responses also require mutually orthogonal supports. No such perfect monitor follows from a single nonorthogonal reference state. Binary sign evaluation from a known frame is reversible using the common transition table and temporary accumulators, with subtraction uncomputing each lookup. The reference must still be transported back and any uncontrolled path record removed.

## 6. Exact threshold on independent canonical menus

Restrict the reference action on X to E_A generated by canonical signed turns sₐ in an independent list A of charged grades. Allow ordinary U(1) cochains and retain all G labels. Then **a frame-independent Ω and compatible J exist exactly when the actors are pairwise silent**. In particular every singleton works and the 3,360 unordered hot pairs are already minimal failing menus, including 23 pairs from the ten settings. This concerns canonical signed automorphisms, whose squares are the inner returns, without imposing involutivity. It does not decide dependent silent lists such as the Master III quartet.

**Necessity.** Two hot canonical turns supply both independent characters on their plane by squaring. One turn interchanges the other axis and the third. Section 2 applies in this subgroup with no assumption of a full kernel K.

**Reduction for sufficiency.** Extend any nonempty independent silent list to four mutually silent independent charged vectors aᵢ. Indeed extend its span to a Lagrangian and add the first actor to any singular added basis member. The empty list is immediate. Choose symplectic partners uᵢ with B(aᵢ,uⱼ)=δᵢⱼ, B(uᵢ,uⱼ)=0. They can all be made singular. The Arf invariant is zero, so an even number of partners is charged. In a charged pair uᵢ,uⱼ replace them by uᵢ+aⱼ,uⱼ+aᵢ. This preserves all symplectic pairings and toggles exactly these two charges. Put vᵢ=uᵢ+aᵢ. Each (uᵢ,vᵢ) is a hyperbolic pair and T_{aᵢ} swaps exactly its two coefficients. Hence q=Σ xᵢ yᵢ in coordinates xᵢuᵢ+yᵢvᵢ. E_A is C₄⁴ for this extended list because the commuting lifts have independent grades as swaps and independent squares as translations.

**Build the cocycle.** In each coordinate plane map (g,e) to the signed permutation matrix

    D = diag((−1)^x,(−1)^y) S^s

where S swaps the basis, x,y are the grade coordinates of g and s is the swap bit of e. This is a homomorphism by the semidirect product law. Write D=Rⁿ Sᵒ where R is the positive quarter rotation, n takes values 0,1,3,2 respectively on (0,0),(1,0),(0,1),(1,1), and o=x+y+s mod 2. With σ=(−1)ᵒ define

    C(D,D') = [n(D) + σ(D)n(D') − n(DD')]/4,
    W(D,D',D'') = [n(D)/4] σ(D) C(D',D'') mod 1.

C is an integral twisted carry since it is the differential of n/4 with sign action σ. W is an ordinary 3-cocycle because the two signs cancel in the cup product and the differential C ⌣ C is integral. Use Ω=Σ Wᵢ. This is zero on pure E_A. On the translations of one plane its repeated-element value is xy/2. The three cyclic restrictions detect H³(C₂²,U(1)) by Künneth, with basis represented by x³, x²y and y³ divided by two. Thus W restricts to x²y/2. On all grades the resulting cubic has Boolean function q and hence represents the pinned unitary class by the [quarter-cochain identity](../joint-acquisition-frontier/QUATERNIONIC-GLOBAL-ANOMALY-20270102.md). The quarter formula is a representative of that class. Making the G representative literally equal to F/2 can require further phase gauges.

**Stabilizers on the actual 61,440 frames.** The 240 K-orbits have the following property checked directly from the signed update table. From each orbit the 120 individual charged turns go to 120 distinct other orbits. Since they are involutions on this quotient, no two different ones compose to a fixed point. Odd products cannot fix a K-orbit, since they exchange the two singular-space families, whereas the projected seed stabilizer lies in the family-preserving subgroup. Hence in a Γ-frame stabilizer H the possible swap patterns are zero and all four.

For zero pattern the stabilizer H₀ is generated by kᵢ=(J_{aᵢ},sᵢ²), since cancellation of the total translation fixes the G grade uniquely. These commute and square to (z,1). For h=(g,e) of full pattern in H, squaring p(h) gives translation by

    Σ (1+B(πg,aᵢ)) aᵢ.

It must vanish by freeness of K, so each B(πg,aᵢ)=1. Then h² lies in H₀ with grade Σaᵢ, nonzero and singular, so h has order four. Each kᵢ commutes with h because e fixes J_{aᵢ} and the conjugation by sᵢ² on g cancels the reordering sign. Thus H is abelian of exponent four.

On H all four orientation bits vanish. Each nᵢ/4 is a character and gives a degree-two integral class cᵢ by the connecting map. The restriction of Ω corresponds to Σ cᵢ² by the carry formula. Each character takes value δᵢⱼ/2 on kⱼ. All take odd quarter values on the other coset, if present. Thus every difference cᵢ−cⱼ is killed by two. In particular Σ cᵢ² = (Σ cᵢ)², since the six cross products after doubling are each 2c₁² and 12c₁²=0. The sum character is zero on every element of order two. Such elements are in H₀ and have an even number of kᵢ factors, since kᵢ²=(z,1). By decomposing H into cyclic groups of order two and four, this implies Σ cᵢ is twice another class of order dividing four. Its square therefore vanishes. This proves the required triviality on every stabilizer. The case with the full pattern occurs in practice. For the independent roster 1,7,8,97 the replay finds 16 fixed K-orbits under the four-turn product, so omitting this case would leave a gap.

**From restrictions to junctions.** For each orbit choose arrows tₓ from an origin to x. Let A:x→y and B:y→w, and put A'=tₓ A tᵧ⁻¹ and B'=tᵧ B t_w⁻¹. Choose a local primitive L on the stabilizer, as just proved possible. Then

    J(x;A,B) = L(A',B') + Ω(tₓ,A,B) − Ω(A',tᵧ,B) + Ω(A',B',t_w).

Expansion uses the pentagon to give δJ=Ω. To fix conventions, first extend a normalized G pair gauge by zero off G pairs to put Ω|G literally in the pinned representative. This preserves triviality on every stabilizer and Ω|E_A=0. The resulting J|G differs from the desired κ by a closed 2-cochain on X acted on by G. Its stabilizers are ⟨z⟩ by K-freeness. H²(C₂,U(1))=0 because every phase has a square root. The same orbit-transversal reduction, or equivalence of a transitive action groupoid with its stabilizer, makes the difference a coboundary. Extend that 1-cochain to the full groupoid to set J|G=κ. No uniqueness or finite-denominator optimum is asserted. Restrict to any original sublist to finish.

## 7. Verification, inputs and limits

Run from this directory with the same interpreter built by [native-build.sh](native-build.sh).

```sh
lean higher.lean
python3 -B higher.py "$OBELISK_LANG"
```

* [higher.lean](higher.lean) verifies the exact mixed matrix and the parity contradiction for arbitrary integer representatives satisfying the exchange and axis conditions. It checks the moving coboundary pentagon for an arbitrary associative product and right action. Lean 4.36.0 reports only propext and Quot.sound. The integral Künneth decomposition, stabilizer arguments and cohomology existence proofs are written mathematics.
* [higher.obl](higher.obl) is a direct native witness on (1,2) and (53,146). [higher.py](higher.py) reproduces its bytes and extends the program across all 6,720 ordered generators in batches. The native engine computes the two characters on each embedded plane via the original comparison rows, then pairs all four mixed terms and F with the normalized bars. It checks the zero mixed exchange signal against the odd β signal. Interpreter omission skips these batch checks. The numerical test presumes the character form of the mixed basis, justified by the integral proof. A finite check of binary signs alone could not exclude general U(1) phases.
* The Python replay separately tests every quaternion embedding and axis exchange, the kernel-only formula on 16,384 local inputs, the full single-plane D₈ cocycle pentagon and all 30,720 turn/input Boolean values. It samples mixed pentagons and tensorator compositions at each of 28,800 orbit/actor transitions with a fixed seed. The universal identities follow by expansion. It reuses the exact H₁ lifts from [subgroup.py](subgroup.py), verifies their signed seed invariance, both transitive mask orbits, the exchange word and the quotient transition tests. Equality of native judgments with laboratory occurrence is outside this model.
* [v6 OmegaExtension](../../2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/OmegaExtension.lean) gives a positive extension over a specified Q₈ swap. That example does not impose the independent inner actions and pointwise second-axis cancellation of §2. [v6 QuaternionClass](../../2-core-and-proofs/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/QuaternionClass.lean), [CYCLE](CYCLE.md) and [ARCHIVE §6](ARCHIVE.md#6-a-relative-attachment-and-its-higher-obstruction) supply the bar, gauge and relative precedents. [HANDOFF](HANDOFF.md) identifies the unproved covariance assumption in the earlier controller. For the general categorical context see [Ostrik on module categories](https://arxiv.org/abs/math/0111139) and [Etingof–Nikshych–Ostrik on extensions](https://arxiv.org/abs/0909.3140). The result here is about the specified semidirect product and scalar data. No completeness for non-pointed spin or antiunitary categories, physical trigger or general priority claim follows.
