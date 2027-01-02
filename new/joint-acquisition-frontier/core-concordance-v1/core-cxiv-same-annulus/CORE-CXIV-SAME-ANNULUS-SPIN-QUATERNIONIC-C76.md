# Core CXIV — The original spin sandwich and C76 quaternionic group fit the same sharp eight-dimensional annulus

The original V6 sandwich has an eight-dimensional annulus, but its earlier two-label X/Z map only specifies the two-dimensional relative quotient. Core CX corrected the spin quotient and proved the two full boundaries cannot be exchanged by an invertible bulk automorphism. Core CXII compiled the higher C76 phase on the actual native quaternionic group. **This pass unifies those pieces on one exact minimal real carrier of dimension eight**, preserving the full 32-label compatible group, their spin signs, the faithful common-boundary group, relative D4 signed words, and the C76 Q8×C2 group. No additional carrier dimension is needed. The semantically distinct two-level relative gate and four-level common spin reference are now one representation, not two juxtaposed analogies.

Sources:
- [Original V6 CodePair](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/core/ObeliskV6/Forms/CodePair.lean), [JunctionPair](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-v6/core/ObeliskV6/Bridges/JunctionPair.lean).
- [Core CX, original spin sandwich quotient](https://github.com/WILLxORxBILLY/obelisk-everything/tree/5864902648f066ac789aeb3f4c5eec7b26de1730/new/joint-acquisition-frontier/core-concordance-v1/core-cx-original-sandwich).
- [Core CXII, native C76 phase compiler](https://github.com/WILLxORxBILLY/obelisk-everything/tree/e76da6c9593dbd30141918ca8a35d957b09b7799/new/joint-acquisition-frontier/core-concordance-v1/core-cxii-native-c76-compiler) and [C76 higher fusion source](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8de022d471f67a481a2bd96e3844c7040e960a61/20261222-repo-obelisk-research-20261220/sources/worktree/c76-fusion-2cat/README.md).
- [Core CXIII](https://github.com/WILLxORxBILLY/obelisk-everything/tree/6d1422c69da5b3612ef67f263d1f76f871b72b1c/new/joint-acquisition-frontier/core-concordance-v1/core-cxiii-resolution-wall) identifies the independent higher coherence debt even after exact pointed resolution transport.

## 1. Full compatible spin data, not only its four cosets

Use exact original generators h=1313, x=0011, z=0202, t=0022=2x. The common subgroup K=<h,t> has order8, type Z4×Z2. The compatible labels S=L+M have unique coordinates ih+jx+kz, i,j mod4, k mod2, so S≅Z4×Z4×Z2. All 32 labels occur. Original q/2 reduces to i+jk mod2 and beta/2 to the symplectic pairing between j mod2 and k. This follows from the original q values q(h)=2,q(x)=q(z)=0, beta(x,z)=2, h commutes with all S; the common label t is the double of x and not an independent freely mutable bit.

We impose the explicit full spin-reference representation contract:
- common h represented by H with H²=-I, hence H has order4 and its spin square is retained; common t represented by a commuting nonscalar involution C.
- A representing x and B representing z commute with H,C; A²=C (the original doubled-label relation 2x=t), B²=I and BA=-AB (the original beta sign).
- all are real orthogonal operators on one carrier. This is a candidate representation contract dictated by the chosen spin square and the exact label multiplication. It does not assert the existing physical annulus already has those operators installed.

## 2. Sharp eight-dimensional representation, unique minimal orthogonal type

Define R=P_+ + H P_-, P_±=(I±C)/2. Because H commutes with C and H²=-I, this is an orthogonal operator satisfying R²=C and commuting with A,B,H,C. Set X=A R^-1 and Z=B. Then X²=Z²=I, XZ=-ZX; both are symmetric because real orthogonal involutions. They commute with H,C.

The algebra on X,Z is M2(R). A real finite-dimensional representation necessarily factors as R²⊗R^r, with X,Z standard on the first factor and H,C in the commutant on the second. Since C is nonscalar, both its ± eigenspaces are nonzero. On each, H²=-I requires even real dimension. So r≥4 and total dimension≥8. This is not a Pauli-only lower bound; it follows from arbitrary real orthogonal operators satisfying the full stated relations.

For equality take r=4 and J2=[[0,-1],[1,0]]. Let

    H = I2⊗diag(J2,J2),
    C = I2⊗diag(I2,-I2),
    R = I2⊗diag(I2,J2),
    A = X2⊗diag(I2,J2),
    B = Z2⊗I4.

These are integral signed permutation matrices. They satisfy all of the contract exactly. At minimal dimension there is no other orthogonal type: both C eigenspaces of the multiplicity space have dimension two; on each their orthogonal complex structure H is conjugate to J2 (choose a real orthonormal basis v,Hv). The relative X,Z representation is also orthogonally conjugate to the standard pair by first diagonalizing Z, then using the isometric X bijection between its two eigenspaces. R is forced from H,C, then A follows. Thus this is the unique minimal type up to simultaneous real orthogonal coordinate change under the stated contract.

Define U_s=H^i A^j B^k for the actual label s=ih+jx+kz. All 32 such matrices are distinct and the multiplication rule is exactly

    U_s U_s' = (-1)^(k j') U_(s+s').

In particular the central extension's commutator is (-1)^beta(s,s')/2, and the square law retaining the original common remnant is

    U_s² = (-1)^(q(s)/2) C^(j mod2).

This is the **full** spin-aware label representation, not only a map on f(S). The q phase and common t are independently visible in the equation; the relative charge alone would omit both. There is a mandatory projective identification H²=-I (the actual common label 2h is scalar on this representation). Therefore if an extra independent sign is appended to each label, the resulting 64-element signed extension cannot be faithfully represented as 64 distinct matrices under this spin condition: (2h,+1) equals (0,-1). The 32 raw labels remain distinct as signed matrices, while only 16 are distinct modulo overall sign. This flags a real distinction that a scalar-blind physical read cannot recover.

## 3. Extract the higher quaternionic group inside that very representation

Now take G=H X, V=H Z and retain C. Directly G²=V²=-I and GV=-VG. The subgroup generated is Q8, and C commutes with it, is involutive and independent of its scalar center. Thus <G,V,C>≅Q8×C2, exactly the C76 group of the native compiler. No additional dimension, extra scalar algebra or auxiliary hidden carrier is being added; G,V,C lie in the algebra generated by the original full sandwich labels, since R is a polynomial expression in H,C.

The native E-chart group from CII/CXII has the same multiplication on labels C^a Z^s G^x H^y (where that native Z is the central element). Mapping those generators to C,-I,G,V respectively is a verified group isomorphism. Exact replay matches all 256 entries of the two native multiplication tables, not just abstract group sizes.

Hence the original spin sandwich can carry the same native quaternionic group required by C76 without underspecifying its common labels. The higher phase compiler operates on that group's characters. In an actual coherent realization with the stated signed products and calibrated references, its computed C76 phase acts on this same carrier. **The common spin label h supplies the complex structure needed to move from the relative D4 to Q8, and the doubled original label 2x=t supplies the independent C2 reference.** This is the missing mathematical composition of the actual original sandwich and the previously separate quaternionic higher-coherence lane.

The representation does not identify an arbitrary trivial or twisted ambient fusion 2-category: the nontrivial C76 associator is still a separate coherent operation to be implemented/evaluated as in CXII, and the physical three-boundary compatibility count must be reproduced on actual port wiring. In particular it would be incorrect to claim that the group matrices alone determine the four-cocycle. The previous impossibility of a whole-boundary invertible exchange remains; the coherent higher junction is a boundary-changing operation, not an automorphism of the original code.

## 4. Composition with geometry and what is left

CXI maps the original real/rational port geometry into an exact Lagrangian assignment, and CXIII constructs the genuine resolution wall plus its marked common-label deficit. This proof gives a sharp realization of the *specific original CodePair spin boundary data* on the very eight-dimensional annulus that the old source preserved. It now carries the native quaternionic group used for the separately compiled C76 phase. These exact constructions are compatible mathematical pieces, not yet an equivalence of the full physically realized cone-SymTFT sandwich. To finish the remaining glue: transport this full spin-marked representation under the actual port resolution wall, preserve the original spin structures and common-label identification (including the one-bit wall deficit), and construct the marked three-boundary action that selects the nontrivial C76 twist rather than simply using it as an installed program. Measure actual binding and occurrence independently. Do not replace those tasks with bare endpoint or group action equality.

Replay independently checks all 32 raw spin label matrices, 1,024 multiplication, square/commutator relations, all 256 native group multiplication pairs, exact signed permutation realizations and restored common-label identities. No fresh native Rust or Lean execution claimed; the mathematical proofs are explicit, and no physical implementation or worldwide priority is inferred.
