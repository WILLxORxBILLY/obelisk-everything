# The signed completion theorem

The question is whether a law on active encounters alone must extend to one associative algebra. This theorem removes the local quaternion multiplication assumption of [the four-line lemma](Gluing.md). It also removes the assumption that a sign made in one encounter is used in the next. Both the test and the reconstruction use the admissibility of specific repeat encounters.

## What is given

The nonzero labels of a nondegenerate alternating binary space V of dimension d=2m≥2 are all available. There are two forms of each label. Write −A for the other form, with no prescribed positive representative. Exactly when B(a,b)=1, an ordered pair A,B has one deterministic output of label a+b. Swapping the order changes that output. Nothing has been said about changing an input sign, repeated uses, products of silent partners, scalars or matrices.

Require **only the following consistency of active encounters**. If both bracketings of a three-letter input are legal, they give the same signed answer. This includes repeated outer letters. Legality here means that the first and second comparisons in that bracketing are both positive. The domain where both work is precisely B(a,b)=B(b,c)=1, B(a,c)=0.

## What follows

1. Reversing either input sign reverses every permitted output. The other form made by reversing order can always affect another encounter.
2. Twice using the same outer actor gives a sign depending only on that actor's charge. Write A(AB)=(−1)^q(a) B. The sign is independent of the choice of partner, its orientation and the orientation of A.
3. Exactly two branches are possible for d≥4. Either q=1+ℓ on every nonzero label for a binary linear form ℓ, or q is a quadratic refinement, meaning q(0)=0 and q(x+y)=q(x)+q(y)+B(x,y). Every branch occurs. For d=2 the two descriptions give the same four possibilities.
4. The double-use signs determine the entire active table up to a fixed change of convention at each charge. There is an associative signed Pauli realization. In the refinement branch exactly 2^(d+1) distinct products are necessary and sufficient. In the one-plus-linear branch d≥4 exactly 2^(d+2) are necessary and sufficient. This minimum counts the generated group with a faithful common central sign.

Thus comparing two bracketings on short legal histories determines whether **any length** of history can be multiplied consistently. Silent products are consequences of the completion requirement, not observable outputs of a silent encounter.

## Proof

**Sign transmission.** Use the same outer letter twice. Write R=AB. Order reversal and reassociation give

    RA = (AB)A = A(BA) = A(−R) = −((−R)A).

For each fixed A and each charge eligible against A there exists such an R of that charge, by choosing the third charge as partner. Both orientations are now covered. Swap arguments to obtain the other input law. This proof uses exactly two forms and the ability to use a parent again. If repeated contacts are denied, the deduction is absent. The [unmatched-mark rule without reversal](../Signed-Encounter-01a28995/Proof.md) supplies the rival when the equality test is dropped.

**Partner independence.** For fixed A, define the sign of A(AB) relative to B. Sign transmission makes it independent of both orientations. Suppose b and b′ are active against a and B(b,b′)=1. Take c=b+b′, silent to a. Then

    A(A(BC)) = A((AB)C) = (A(AB))C.

All inner comparisons are active and the outer pair for each reassociation is silent. Therefore the signs measured on b′ and b agree. If two distinct partners are silent to one another, replace the second by b′+a. This is active against both b and b′. Hence a single q(a) works throughout.

**Local square constraint.** On an active triple a,b,c choose representatives and write α,β,γ for the binary signs of AB relative to C, BC relative to A and CA relative to B. Then

    q(a)=1+α+γ,   q(b)=1+β+α,   q(c)=1+γ+β.

In particular q(a)+q(b)+q(c)=1. Thus f=q+1 on nonzero labels, extended by f(0)=0, adds on all positive pairs.

**What silence can hide.** For d≥4 the repo lemma [singleDefect](../Otherness-Actuality/TriangleParity.lean) applies exactly here. Its mechanism is short enough to reproduce. Write Δ(x,y)=f(x)+f(y)+f(x+y). For independent silent x,y and t silent to x but positive against y, adding t to y leaves Δ unchanged because both y and x+y are positive against t. Two allowed partners y,z of x admit a common such t positive against both. In x-perp modulo x their images are nonzero and either equal or independent, so the two pairing equations are compatible. Moving y to t uses the increment y+t, and likewise for z. Thus the defect depends only on x. Symmetry makes it constant along silent edges. Positive x,z share a nonzero perpendicular outside their plane when d≥4, so it is constant everywhere. If the defect is zero, f is linear and q equals one plus a linear form off zero. If it is one, q itself is a quadratic refinement.

**Realization and uniqueness.** Put q₀(x,z)=x·z. Choose the lift

    L(v) = i^{q(v)+q₀(v)} Xˣ Zᶻ,

where the exponent is the binary sum represented by 0 or 1. Its square has sign q(v). Two lifts anticommute on active pairs, and their product agrees up to an ordinary sign with the lift of their sum there, since q+q₀ adds on positive pairs. This supplies an associative model for every listed choice.

Compare any candidate to that model. The three differences in α,β,γ on an active line must be equal by the three square equations. So one bit per line measures all discrepancies even when neither table is quaternionic. Associativity says that those bits sum to zero on the four-line tests in [Gluing](Gluing.md). The proof there uses only that homogeneous equation to remove all line differences by a single change of signs at the points. The candidate therefore has the asserted realization. Different q are genuinely distinct because the repeated-use experiment is unchanged by point conventions.

**Exact group size.** Suppose a group realizes the table and a common central involution −1 acts by sign reversal. Cancellation of A(AB)=±B gives A²=(−1)^q(a). For independent silent a,b choose t pairing to one with both. The two actors of labels t and a+t multiply to ±A. Each anticommutes with B, so A commutes with B. Thus all commutation rows are forced, including on pairs for which the original table said nothing. Distinct aggregate labels are separated by some such row and each has at least two signs. In the refinement branch q+q₀ is linear, so the displayed lifts with signs already close, giving the minimum.

In the one-plus-linear branch take a silent triple a,b,a+b with a,b independent. The product J of its three representatives commutes with every generator, by the vanishing aggregate. Its square has sign q(a)+q(b)+q(a+b)=1. It is neither central sign. Each aggregate therefore has at least four distinct representatives by multiplication by the powers of J. The displayed Pauli construction has at most four per aggregate, attaining equality. This derives the extra central phase from the measured active law. It does not presume that a device can read it.

**Inventory of actual freedoms.** For d≥4 there are 2^(d+1) possible q tables. A linear form is fixed by its d basis values. One silent triple with distinct nonzero members determines the branch bit by summing its three q values. This gives d+1 independent binary answers and is optimal by counting. A physical test of one q value requires comparison with the initial partner or a reference that keeps its orientation. The kernel of point reorientation on lines consists of exactly the 2^(d+1) functions f additive on positive pairs, by the defect argument. Consequently on n=2^d−1 named charges each q admits 2^(n−d−1) tables before changing point conventions. Exactly 2^n tables on fixed signed names pass all tests. For d=2 one line has three free signs, hence eight tables and four square patterns.

No complex probability law has been used. The matrices exhibit consistency. A scalar square root of minus identity can be implemented as a real two-coordinate rotation. Inferring a unique physical Hilbert space or a Born rule from its existence would require extra premises.
