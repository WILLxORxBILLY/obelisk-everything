# The terminal loss is isolated and first order

**Theorem.** For each certified counterexample x* in ring-ratio coordinates, some punctured open ball consists entirely of fully observable systems attaining the complete staircase. There are constants 0<c<C on a sufficiently small ball with

    c ‖x−x*‖ ≤ σ_min O_{n+2}(x) ≤ C ‖x−x*‖,

where O is the raw stacked observation matrix. The same two-sided order holds for the continuous trace on every fixed finite horizon T>0, with horizon-dependent constants. This is local in the free positive ratios with the mean faces and g=0. It does not describe the exceptional set globally.

**Proof.** Remove the final sensor bin from each positive order. Let A be this reduced stack through n+1. Its N−1 rows remain independent nearby by the certified minor. Fix the smooth unit null vector u with the certified sign by solving the minor and normalizing. Put B=R[0:n−1]L^{n+2}, and b(x)=B u. This is a square map of n−1 variables to n−1 scalars with b(x*)=0. Its derivative is invertible.

Indeed take any velocity ξ in its derivative kernel. Along the corresponding straight perturbation of size t, b=O(t²). Then A L u=O(t²), because all earlier readings vanish and the omitted bin follows from conservation. As A is uniformly invertible on the orthogonal complement of u, we have

    L u − λ(x)u = O(t²),      λ(x)=uᵀL u.

Take y_i=1/x_i exactly. Differentiating all components of F in the [root proof](COUNTEREXAMPLE.md) produces zero. But its full Jacobian at the root is nonsingular by the contraction estimate. Hence ξ=0. This uses the coupled equations, including normalization, and needs no eigenvalue branch selection. The inverse function theorem gives local isolation and ‖b‖ comparable to ‖x−x*‖. On the decomposition into u and its complement, bounded row operations using the inverse of A on that complement eliminate B's complementary columns. The remaining column is b. This proves the matrix bound, since restoring the redundant bins changes norms by bounded factors.

For continuous time, each output coordinate satisfies the order-N scalar differential equation with monic characteristic polynomial of L by Cayley–Hamilton. Its first N Taylor derivatives are the initial data of a companion system. The finite-time map from these initial data to the scalar output is continuous and injective for every x. On a small closed ball its least gain is positive by compactness of the unit sphere, and its top gain is bounded. Thus the trace controls all derivatives up to n+2≤N−1. For the upper bound use the *fixed* blind unit vector at x*. Smooth dependence on x gives an O(‖x−x*‖) trace on [0,T]. Smooth positive volume weighting preserves these local orders. This proves the claim.

## An exact rational near miss

[Rational check](rational.py) rounds the two certified centre ratios at n=3 upward on the 10⁻²⁴ lattice. Both differ from the true ratios by strictly less than 10⁻²⁴, checked with the full box radii. With r_last=1 both N=12 and the full staircase are verified by rational arithmetic. Its full inverse noise gain on [0,1] exceeds **10²³** in the [declared norms](STABILITY.md).

Indeed, for ΔL between the two generators, each individual radial departure rate changes by at most 10⁻²⁴ since reciprocal is 1-Lipschitz above one. There are at most two radial departures per site and the diagonal loss term, giving ‖ΔL‖₁≤4·10⁻²⁴. Apply the new semigroup to the old unit Euclidean blind vector. Duhamel against exp(λt)u, contraction of the new semigroup and R in 1-norm, and λ<−3 bound every output 2-norm by 4√12·10⁻²⁴/3. Its L² time norm on this unit interval obeys the same bound. The input state norm is at least one since max V≤1. Thus algebraic recovery on rational data has no uniform noise floor even at this fixed size. This uses exact injectivity of the rounded system, not the rounded eigenvector as an exact null vector.
