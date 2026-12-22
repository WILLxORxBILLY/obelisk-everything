# A 31-AND counterexample and an exact recognition reduction

## Forced by the target

Write z=1+x. Over GF(2) sum over the accepting points to form the mass, the mean, H=∑zzᵀ and T=∑z⊗³. For odd mass and zero mean these are the top four omission layers, with T(x,x,y)=H(x,y) on covectors, including repeated indices. The [previous exhaustive check](../REPORT.md) supplies the S₄ minimum rank 12 and its complete set M of 28 minimizing directions. The target has invertible H. The product

    H(x*y,z) = T(x,y,z)

is determined uniquely. It is bilinear, commutative and idempotent. No associativity is assumed. A linear isomorphism of tensors transports this product, since it transports H by the repeated-index identity.

Let L=span(M). This 16-space is H-isotropic, and T vanishes on L³. Therefore L*L lies in L. The masks 24,36,6144 generate L. Starting with these three, successively append the products of the entries at the following zero-based indices.

    01  02  23  04  14  34  15  35  16  56  37  09  (3,11)

These 16 words are independent. No two members of M suffice. The 378 unordered pairs generate dimensions 2, 3, 5, 6 or 9. The respective counts are 114, 24, 96, 96 and 48. [algebra.py](algebra.py) computes the closures.

## Supplied choices and a counterexample

A linear change of centered inputs costs zero ANDs. It transports H by congruence, whereas H+I does not transform by congruence in general. Any two nonsingular alternating forms of equal dimension are congruent by successive splitting of symplectic pairs. Thus the proposed kernel constraint can be imposed for free once H is invertible. The only invariant of an alternating H alone under these operations is its rank.

[seed.json](seed.json) is an independently generated 16-input 15-AND factor. [witness.py](witness.py) checks all 65,536 inputs by bit packing, then every nonzero contraction. The rank histogram is 1,379 at 12, 36,635 at 14 and 27,521 at 16. It uses seed 163 and trial 378 under [this generator](search.py). This replaces the screenshot's unspecified generator.

Use two centered copies A and B. On A take the first product wire g₀ and set g=g₀+1+⟨50766,y⟩ so that ∑g=∑yg=0 over A. Feed the second copy the second byte pair shifted by g in its low bit and multiply the two indicators. This uses 31 ANDs. The support is the image of the Cartesian product under (y,z) ↦ (y,z+g(y)v), v the first basis vector. Its H is block diagonal before the free change of inputs. Its cubic is the direct sum plus three placements of N⊗v, with N=∑yyᵀg of rank 14. All terms with two or three g factors vanish by the two moment equations and g²=g.

For contraction (a,b) with b nonzero, the lower-right 16×16 submatrix is T_B(b). For b zero and a nonzero the upper-left submatrix is T_A(a). Hence every nonzero contraction has rank at least 12. Taking a=0 with b minimizing and b·v=0 attains 12 on at least 651 directions. The explicit input transport makes H exactly H₃₀(S₄), so dim ker(H+I)=16. The centroid equations T(Ex,y,z)=T(x,Ey,z) have rank 1,023 on 1,024 unknowns, ruling out even a disguised independent direct sum. An independent split would supply a nonscalar projection.

The witness fails 327 pair-incidence equations and has too many minimizing directions. It falsifies the proposed joint numerical obstruction. It does not compute S₄. [native.json](native.json) contains the literal gates, 256 native replay cases, and the checked SHA-256. Output wires are indexed after inputs 0 through 31.

## Exact recognition and minimum repair

[orbit.py](orbit.py) enumerates 28·27·26=19,656 possible images of the ordered generators. Exactly 384 produce a basis, 192 preserve M, and all 192 preserve the full multiplication table on L. [group.py](group.py) explicitly checks the 384 distinct coordinate permutations from permutations of four variables and independent sign flips (24·16). They realize every passing triple twice. Thus all passing generator choices for an actual match differ by known target automorphisms.

Take the basis P of complementary within-byte pairs and dual partners Q from [lift.py](lift.py), with H(Pᵢ,Qⱼ)=δᵢⱼ. An automorphism fixing L pointwise can only replace Q by Q+PR for a binary 16×16 matrix R. Pairing the partners forces symmetry. The mixed entries T(Pᵢ,Qⱼ,Qₖ) impose linear equations since T(L,L,L)=0. [lift.py](lift.py) and [orbit.log](orbit.log) give rank 255 on 256 variables. The two possibilities are realized by identity and simultaneous sign complementation, which swaps both members of every within-byte pair. Both preserve the complete tensor. This proves that the entire GL stabilizer has order exactly **384**.

In particular the record of the three images loses exactly one bit for recovering an automorphism, even allowing all future evaluations of that automorphism. The bit recording which half of its byte contains the image of coordinate zero distinguishes the two lifts. The Obelisk finite and local recovery checks give minimum one on all 384 rows. For testing equality of tensors both lifts give exactly the same answer.

[recognize.py](recognize.py) takes a centered moment tensor and its supplied complete minimum list after screening minimum rank 12. It rejects incompatible dimensions, restriction, or multiplication, then takes the first passing triple. If any isomorphism exists, composing it with a target symmetry realizes this particular triple. Solve for dual partners and the inhomogeneous mixed equations once. Test the remaining 560 distinct triples of partners. Repeated indices are fixed by H. This procedure is necessary and sufficient for equivalence of the top four layers under free input coordinates. It does not solve for a circuit. The checker recovered a scrambled target and rejected a pure quotient change with the same supplied markings.

For general centered Boolean moment data with the same **marked mixed record**, the remaining 560 bits are independently necessary and sufficient for full tensor recovery. Differences are alternating trilinear forms on the 16-dimensional quotient. Each assignment is realized by toggling the corresponding degree-29 ANF coefficients after expressing the alternating form in the original coordinates. The mass, mean, H and all entries with a slot in L are untouched. The count is 2^560 and reading the 560 triples attains it. This minimum does not assume the extensions are circuits or preserve the complete minimum set.

In fact no nonzero pure quotient change is GL-equivalent to S₄. The original 28 directions still have rank 12. If a lower rank or extra minimizer appears, equivalence already fails. Otherwise the same marked generators work, and both possible lifts preserve the original tensor. The pure quotient difference survives.

## Remaining implication and verification

An unrestricted solution must realize the particular three-generated 16-space and its mixed extension, then the unique target quotient cubic. One can discard the raw input basis in a search, retain a complete minimum list and test a single passing generator choice. The remaining gate-level question is whether the required multiplication and extension can arise from 31 shared products. No lower bound above 31 follows yet.

Run **bash run.sh** here. It verifies the parent receipts before using the frozen target. [Probe.lean](Probe.lean) checks fibre loss and repair for the normalized two-lift record, propagation of product agreement, invariance under the two choices, and the bit-count lower bound given injectivity. Numerical ranks, enumeration, circuit interpretation and the general symmetry proof use exact programs and written deductions. They are outside the Lean proof. No Lake builds.
