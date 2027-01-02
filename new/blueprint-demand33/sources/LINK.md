# Restoring the generic arcs of the normal link

[The relative computation](ARCHIVE.md#8-positive-rays-the-pin-correction-and-the-order-64-extension) gives the two distinguished axis orbits. The full normal link has another test. Here is the exact change for the linear slice with group E₀, keeping its conjugation local system D_b, D=ℚ/ℤ. All pairs below are Borel pairs. These are local equivariant models. A gluing theorem to the ambient discriminant requires its attaching maps.

Let S be the full positive-ray circle and A the real and imaginary axes in it (four endpoints). Write D² for its cone. On projectivizing, use the projective circle with two distinguished points and its cone. Identifying the projective direction by its doubled angle makes the latter action a linear disk action again. In both cases the determinant character is b. The Thom isomorphism cancels the twist, giving

    H²(D²,S;D_b) = D,      H³(D²,S;D_b) = Hom(E₀,D) = C₂ ⊕ C₄.

The abelianization sends F to order two and C to order four. With an independent circle the degree-three group becomes C₂ ⊕ C₄ ⊕ D by the split cochain complex of the circle. In particular an ambient full-link calculation cannot use the finite order-64 answer without specifying what is being retained or quotiented out.

**Forgetting the arcs.** S minus A consists of one orbit of open arcs with pointwise stabilizer K=⟨F²,C²⟩ ≅ C₂² for positive rays, or K=⟨F,C²⟩ ≅ C₄ × C₂ for projective lines. On the representative arc b vanishes. By excision the arc pair has Hⁱ(S,A;D_b)=Hⁱ⁻¹(BK;D). In the triple A⊂S⊂D², the connecting map
     
    D = H¹(S,A) → H²(D²,S) = D

is multiplication up to overall orientation by four or two respectively. Restrict to an ordinary fiber, which evaluates a Thom class on its disk with degree one. Sum the arc integrals around that boundary. Reversing an arc by a group element reverses the coefficient as well, giving the same contribution from each translate. This map is surjective, so restriction from the full relative disk to the two-axis pair is **zero** in degree two.

In degree three, exactness and the independently computed Smith factors give

| model | H²(D²,A) ↪ Hom(K,D) | kernel of H³(D²,S) → H³(D²,A) | image order | cokernel |
|---|---|---|---:|---|
| rays | C₂² ↪ C₂² | 0 | 8 | C₂ |
| lines | C₄ ↪ C₄ × C₂ | C₂ | 4 | C₂ |

Indeed the kernel is the preceding cokernel in the triple and the final cokernel injects into H²(K,D)≅C₂ by the alternating character pairing. The orders follow using H³(D²,A)=C₄² or C₄ ⊕ C₂. Thus exactly half the axis classes in degree three come from a full link. The missing bit is the alternating test on K. After taking the independent circle, none of the additional H²(D²,A) summand is hit.

**Concrete consequence on rays.** The class ∂(r_H/2,0) is nonzero in degree two. Its arc test is the character nontrivial on F² and trivial on C², by the difference of restrictions at the endpoints of a representative arc. Its product with the circle class cannot extend to the full relative link. If the corresponding binary class extended, taking halves would extend this D-valued class too. In contrast ∂(b r_H/2,0) in degree three is detected by the Klein chains yet passes the arc test, since b vanishes on K. It therefore has a unique relative full-link preimage. This separates the marked transgression from its next obstruction already on the slice. Replacing the link by two isolated strata changes the answer, even if the tangent spin extension is unchanged.
