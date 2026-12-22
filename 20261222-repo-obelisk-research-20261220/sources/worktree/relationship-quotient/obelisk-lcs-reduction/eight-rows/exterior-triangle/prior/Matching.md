# The Three Matching Theorem

Consider binary letters on a common nonzero finite-dimensional complex space, represented by Hermitian involutions. All exchanges are prescribed scalar signs except for the following allowed positions.

* The letters other than three distinguished letters b,c,t are called leaves. Each distinguished letter may have any subset of its exchanges with the leaves unspecified.
* b and c have a prescribed exchange. Both t–b and t–c are unspecified.

Then the prescribed entries have an alternating binary completion K with

    2^(rank K / 2) ≤ dimension.

In particular signed tensor Pauli words attain the minimum for this partial exchange problem. The unspecified positions need not be scalar in the input. A missing t can be padded with identity and removed after completion. If a distinguished letter is absent it too can be padded. The theorem does not allow any extra prescriptions on the t–b and t–c entries.

## The leaf algebra

On the leaf span take a symplectic basis for its signed form modulo the radical R, and a basis of R. Rephase products to be involutions. Write the leaf rank as 2p. The leaf space decomposes the representation into blocks indexed by radical characters χ in R*, each a standard p-qubit space with multiplicity nχ. To see this, simultaneously diagonalize R and the commuting Z half of the symplectic pairs. The X half translates the Z eigenvalues freely and transitively within one radical character. This gives the stated tensor factorization, including the same Pauli basis in each block after identification by the X translations. Write N=Σ nχ, so the original dimension is 2^p N.

For i=b,c,t let Eᵢ be the affine space of all binary functionals on the leaf span agreeing with the prescribed entries of column i. Its restriction Dᵢ to R is an affine set of possible character shifts. These are independent choices between columns. Every nonzero block of operator i from χ to ψ has ψ+χ in Dᵢ. More precisely expand that block in the Pauli basis of the p-qubit factor with rectangular multiplicity coefficients. Each nonzero coefficient yields a functional in Eᵢ by combining its symplectic exchange bits with ψ+χ. This follows by testing the prescribed original leaves one at a time. Left and right radical characters multiply, and conjugation by a symplectic Pauli is diagonal on the Pauli basis. No specification is imposed on an arbitrary product of untested leaves.

Put

    s = min dim span{d_b,d_c,d_t},     dᵢ ∈ Dᵢ.

## The matching bound

We claim N ≥ 2^s. A required nonzero shift, meaning 0 ∉ Dᵢ, has a binary separator taking value one on all of Dᵢ, by elementary affine separation. Split the N copies of the block labels by this separator. Operator i carries the two halves unitarily onto each other. On the copies themselves the allowed edges between the halves admit a perfect matching. Indeed a subset of copies spans 2^p times its size in dimensions, and its image fits into its neighboring copies, giving Hall's condition. Multiplicities are counted. A perfect matching here is unweighted.

If s>0 some shift is required and N is even. If N=2, every required shift can be chosen equal to the same difference of labels, and the other shifts zero. This handles s≤2.

If s=3 then every choice of three shifts is independent. All three are required. Choose one perfect matching per letter. They are pairwise edge-disjoint, since a shared edge gives equal shifts. On four vertices the union is the complete graph and a triangle uses all three colors. Summing its differences yields a forbidden zero sum. On six vertices the first two matchings form a single alternating six-cycle, since their simple cycles have even length at least four. The three differences of each color sum to another member of its affine shift set. The cycle forces these two sums equal, again impossible. Equivalently each matching sum equals the XOR of all six labels irrespective of how they were paired. This proves the claim.

## Finishing the rank bound

Choose shifts attaining s and extend independently to Eᵢ. Eliminate the symplectic leaf block by adding leaf words to the three distinguished letters. This leaves the radical paired with the three letters by the chosen shifts and an alternating form on those three letters. Its b,c entry is the prescribed bit plus the pairing of the two chosen symplectic components. Its t,b and t,c entries are still free. If Z is the kernel of the shift map from the three-letter space to R*, the total rank is

    2p + 2s + rank of the remaining alternating form restricted to Z.

This follows by splitting off s radical vectors paired with a complement of Z. For s≥2 the last rank vanishes. For s=0 or 1 it is at most two. So only N<2 for s=0 or N<4 for s=1 needs attention.

* For s=0 and N=1, b and c are two unitary operators on one leaf block. Some pair of nonzero Pauli coefficients has exactly their prescribed exchange. Otherwise every term across the two expansions would exchange by the opposite sign and so would the operators, impossible for invertible matrices. Use these two components and any extension for t with zero shift. Set both remaining free entries after elimination to zero.
* For s=1 and N=2, let δ be the difference of the two character labels. At least one shift is required so δ≠0. Every required letter permits δ. Choose only 0 or δ. If either b or c permits δ, choose it there. Then t as a coordinate functional is nonzero on Z, and the restrictions of t∧b and t∧c span the alternating forms on this two-plane. Cancel its one entry. Otherwise b and c both preserve each block individually, as δ is excluded. They are unitary on either block with multiplicity one. Use the same Pauli coefficient argument on one block and choose the required shift δ for t. Here Z is the b,c plane.

The desired bound follows. Conversely every completion is realized by quotienting its radical and assigning symplectic Pauli pairs.

## The Subspace Transfer Theorem

Let Q be the binary space of such a graph. Let G be generated by its involutions with **commutation** imposed at the prescribed positions, so its abelianization is Q. Let T≤Q and write G_T for its preimage. Suppose on U we have a projective representation of G_T whose multiplier is inflated from a scalar cocycle on T with alternating commutator B. Then there is a sum C of allowed edge forms on Q such that

    rank(B + C restricted to T) ≤ 2 log₂ dim U.

Here is the detail needed to apply a full-graph result to an arbitrary stabilizer. Choose a linear retraction Q→T and pull the actual cocycle back by it, giving a multiplier on G extending the specified one. Induce the projective representation to G with this multiplier. Concretely take the group extension by the circle using the pulled-back cocycle, represent the central circle by its scalar action, and take one copy of U per coset of G_T. Ordinary left translation with the subgroup action at each coset change gives a representation, since successive changes multiply in the subgroup. The central circle acts by the same scalars throughout. Thus the resulting projective dimension is 2^k dim U for k=codim T. Rephase each generator to square to I. At commuting positions it has precisely the pulled-back commutator form.

Adjoin k commuting diagonal sign operators, one per dual coordinate of Q/T, acting by the character on each coset. They have prescribed exchanges with every generator given by that generator's coset. These are additional fully specified leaves. The Three Matching Theorem therefore applies. Each completion has rank exactly 2k plus the rank of its restriction on T, by splitting off the k dual pairs. Subtracting 2k proves the assertion. No additional qubit overhead remains in the inequality.
