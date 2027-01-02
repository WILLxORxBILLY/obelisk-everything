# Three full sites spanning three directions

[Coincident planes and divided powers](README.md) · [Four-site graded lemma](../cap/Overlap.md) · [Optimal coarsening](../../force29/DEFECT.md)

**Theorem.** At an unambiguous singleton anchor, three full sites whose planes span three dimensions already exclude seven products. This uses only the opposite-sign collision implication. More generally with any multiplicities among at most three different planes spanning three dimensions, that collision would require exact recovery of a four-site sign by the cubic odd-presentation polynomial below.

## 1. Two uses of actual support

As in the [coincident-plane reduction](README.md) remove the nonfull sites by their independent affine sections and suppress the one outside direction by one switch. Thus on four independent opposite sites the odd sign sum H vanishes whenever their free readings Y, consisting of m two-bit pairs and a three-bit residual h, are attained. All readings and signs start at zero. Write bᵢ for the indicator that pair i is at its triple, and aᵢ(h) for the nonzero linear functional whose kernel is its plane Pᵢ.

The parity of presentations on these full sites is

    C(Y) = [h=0] + Σ bᵢ(1+aᵢ(h)).

In binary convolution notation an active site contributes the delta at zero plus the indicator of its plane. Any two plane indicators convolve to zero since the planes meet in a nonzero subspace. This proves the formula. Since C=1 implies attainment, the [graded lemma](../cap/Overlap.md) gives

    C(Y) = (1+H)g

for a free affine g on the four opposite sites. At the anchor g=1.

Here are stronger constraints using attainment even with zero presentation parity. For H=1, if two distinct sites i,j are active and Pᵢ=Pⱼ, then h lies outside their plane unless a different plane is also active, which is impossible. Indeed two copies cover the plane and one different nonzero set then covers the three-space. For two different planes their nonzero sets sum to every point except the unique nonzero intersection vector dᵢⱼ. Adding any third active site covers the whole space. In particular for H=1 with those two active h=dᵢⱼ.

For any i,j put εᵢⱼₖ=det(aᵢ,aⱼ,aₖ). We have the identity

    H bᵢ(1+aᵢ(h)) aⱼ(h) = H Σₖ εᵢⱼₖ bᵢ bₖ.

With just i active the only possible h in its plane is zero. With i and k active in different planes the statement uses aⱼ(dᵢₖ)=εᵢⱼₖ, immediate in a basis beginning with aᵢ,aₖ. All other cases give zero on both sides.

## 2. A changing affine factor forces a divided cube

Use the graded ring of the four-site filtration in the [graded lemma](../cap/Overlap.md). Degree-one readings have square zero and commute, so exterior products of them map into this ring. Write ω for the degree-two part of H, ηᵢ for the degree-two part of bᵢ (a product of two linear forms), aᵢ for the pulled back degree-one form, V for the exterior product of the three h forms. Denote the linear part of g by g₁. Taking top degrees gives

    ω g₁ = V + Σ ηᵢ aᵢ,
    ω ηᵢ aᵢ aⱼ = ω Σₖ εᵢⱼₖ ηᵢ ηₖ,
    ω ηᵢ ηⱼ aᵢ = 0      for i≠j.

The last equality uses the two-active constraints of Section 1, including the case of equal planes. Multiplication of the first equation by ωηᵢ gives ωηᵢV=0 since ω²=0, ηᵢ²=0 and the last equation also holds with i,j exchanged.

Suppose g is nonconstant. Choose a site s and a direction d in its local four-space on which g₁ evaluates to one. For a graded expression use the following two operations. Drop every term involving site s, denoting the result by the same letter on the other three sites. Alternatively take just terms linear at s and evaluate that linear part on d, writing D for this operation. On products the latter satisfies the product rule with the other factor restricted by dropping s. This follows by taking the degree-one component at s. In particular Dω=0. Put

    Θ = DV,   wᵢ = Dηᵢ,   λᵢ = Daᵢ,   Wᵢ = λᵢ ηᵢ + aᵢ wᵢ.

Then on the three remaining sites

    ω = Θ + Σ Wᵢ.

Each Wᵢ lifts to a decomposable alternating two-form in the raw remaining coordinates, as does Θ. Indeed it is the contraction of a decomposable three-form, followed by restriction. In a basis adapted to the contracting functional at most one factor has a nonzero value on it.

Write E(X) for the coefficient of the three local signs in ωX on these sites. By the divided-power proof in [Section 2](README.md), applied to the lifted forms, we must have

    E(Σ Θ Wᵢ + Σ_{i<j} Wᵢ Wⱼ) = 1.

Indeed the graded equality to ω gives zero mixed blocks and local entry sums one, precisely the hypotheses used for the Pfaffian calculation. Multiplying the elementary pair sum by ω counts each triple three times and repeated factors vanish. Hence this coefficient is exactly the divided cube.

## 3. The mixed terms cancel

First E(Θ Wᵢ)=0 by taking D of ωηᵢV=0, then multiplying by λᵢ and using Θaᵢ=λᵢV. The latter follows by taking D of Vaᵢ=0.

For i≠j the last graded equation gives

    E(λᵢ ηᵢ ηⱼ + aᵢ(wᵢ ηⱼ + ηᵢ wⱼ)) = 0.

Expanding E(Wᵢ Wⱼ) and applying this equality times λⱼ leaves exactly

    E(wⱼ(ηᵢ(λᵢ aⱼ + λⱼ aᵢ) + wᵢ aᵢ aⱼ))
      = Σₖ εᵢⱼₖ E(wⱼ(wᵢ ηₖ + ηᵢ wₖ)),

where the final step takes D of the second graded equation. In particular the expression vanishes for equal planes and also when all normal triples are dependent.

If there are exactly three distinct independent normals A,B,C, collect every η and every w by summing inside each normal group, with group letters as subscripts. The sum over pairs in A,B is

    E(w_B(w_A η_C + η_A w_C)).

It also equals the expression with A,B exchanged by symmetry of Wᵢ Wⱼ. Adding the two expressions gives E(w_C(w_A η_B + η_A w_B))=0. This is exactly the sum for A,C. Cycling the letters kills all three group sums. This contradicts the divided cube and proves g=1 whenever there are at most three distinct planes. The argument for cancellation uses that restriction on the number of groups.

## 4. The cubic cannot recover four sites in nine readings

For m=3 the ambient reading space has dimension nine. From g=1 we now have C(Y)=1+H on all four opposite sites. The probe bound requires rank at least eight. In the ambient coordinates, with uᵢ,vᵢ the ith pair forms before pullback, the top alternating three-form of C is

    T = h₁ h₂ h₃ + Σ aᵢ uᵢ vᵢ.

It has zero radical and has no linear factor. For the radical, contracting by a direction first forces its three h components zero by the pure h pairs, then all other components zero by the terms with one pair coordinate. For divisibility, a linear factor L would have LT=0. Comparing the terms with three h components removes all pair coordinates of L. The remainder must be proportional to every aᵢ and hence zero because the planes span three dimensions. Thus **on every affine hyperplane C has degree exactly three** by taking the normal as the first coordinate.

At rank eight the occupied support is the whole hyperplane by [optimal equality](../../price25/derivative/EQUALITY.md). The answer there is a sum of singleton quadratic signs and coupled signs up to affine terms. The latter have degree four on their independent four-bit words, being indicators of a five-set. Neither a sum with any such block nor a pure quadratic can equal a cubic.

At rank nine [one excess direction](../../force29/DEFECT.md) gives eight optimal coordinates and one additional bit z. The correction to the optimal answer is affine on these nine readings since every raw difference is realizable. If all optimal blocks are singletons, z has an affine section over the entire eight-bit cube by interpolating each triple as before. This contradicts the hyperplane result.

Otherwise no block except a chosen coupled block can vary z while holding its own optimal word fixed. Such a variation would let us hold z constant and vary that chosen four-bit coupled word arbitrarily, requiring a cubic to express its degree-four sign. Since z has independent rank it must vary on some block. Hence there is exactly one coupled block and two singletons. After subtracting an affine form the extra bit is ℓ(x) on the coupled six-label pair with word Z=x+y, ℓ nonzero. The support of (Z,z) contains both z values at each of the eight Z with ℓ(Z)=1 and also at zero, and at least one everywhere. This gives at least 25 out of 32. Together with the independent four singleton bits more than three quarters of the nine-space is occupied.

For a nonzero singleton direction the Boolean difference of C must therefore agree with an affine function on more than three quarters of the whole space. Both endpoints are occupied because the singleton bits vary independently. A degree-at-most-two difference agreeing there agrees everywhere, since a nonzero degree-at-most-two function has weight at least one quarter by fixing the variables outside a top monomial. The direction is therefore in the radical of T. This is impossible, finishing the proof.

The last argument also shows that with arbitrary m and at most three distinct planes, recovery requires a four-site rank of at least eight. It does not classify the restriction of T to subspaces of codimension two or more.

[three.py](three.py) checks the support and parity constraints for every multiset of up to five active planes in three-space and every h. For every three-site multiset spanning three dimensions it checks all nonzero contractions and all possible linear factors of T. It also tests all coupled extra bits, and the eight scalar assignments in the three-group cancellation. [Exact log](three.log). Run `python3 -IB three.py | diff -u three.log -`. The general graded and exterior arguments are written mathematics.
