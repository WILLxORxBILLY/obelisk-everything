# One signed response test for all three problems

[Six-reading relation](Report.md) · [Test code](pencil.py) · [Exterior position recovery](exterior.py) · [Independent checks](audit.log)

The six-reading theorem uses the rank manuscript's port example. The following argument goes directly to the **central order of vanishing** in BSD. Its conclusions are independent of the manuscript's claimed equality with algebraic rank. No arithmetic rank theorem is obtained here.

## Start with a reading on a pair of operations

Let K(p,q) be real, symmetric and experimentally or mathematically specified. On formal finite real sums of tokens, extend K bilinearly. Two sums are indistinguishable against every token precisely when their difference belongs to the radical, the space of vectors pairing to zero with everything. Quotienting by it gives the unique minimal nondegenerate realization up to an isometry of forms. Indeed any linear relation in the quotient is exactly a relation among the response rows. A nondegenerate spanning realization must satisfy exactly those relations.

No metric has been stipulated. The number of independent negative directions is an observable of this quotient, computed as the supremum of the negative eigenvalue counts of its finite Gram matrices. Only if positivity holds does the form yield a squared norm after quotienting. Supplying real linear combinations is necessary for this question. It does not follow from bare equality.

### Extracting one weight

Suppose a representation of K consists of a dense family of test vectors in an orthogonal sum of a background and one marked real coordinate v(p). On that sum the form is a bounded symmetric form on the background, plus w times the product of the marked coordinates. The density must hold jointly, including the marked coordinate even when w=0. Use a reference Hilbert topology for this proof. Let the negative index of the background be κ. Then

    N(t) = sup over finite panels of n₋(K − t vvᵀ) = κ + 1{t > w}.

The upper bound follows by restriction. For the lower bound approximate any finite negative subspace basis by common finite combinations of the test vectors. Strict negative definiteness is open for a fixed finite matrix. The conclusion follows even for infinite κ, although ∞+1=∞ erases the jump. When κ is finite the transition determines w exactly. At equality the direction is null.

The density assumption matters. If the marked and background coordinates always agree, only the sum of their weights is visible. No single coefficient can then be inferred from these tests.

## BSD and Riemann in the same formula

Take a real entire centered function F of order at most one, even or odd, with zeros in |Re z|≤b, central order r and Σₐ≠₀ mₐ/|a|² finite. Write g=F′/F. For distinct exterior samples x>b, put

    K(x,y) = (g(x)+g(y))/(x+y),          v(x)=1/x.

The paired canonical product after removing zʳ gives

    K(x,y) = r/(xy) + Σₐ≠₀ mₐ / ((x−a)(y+a)).

The even remaining factor removes any linear exponential. The involution a ↦ −conj(a) pairs the noncentral coordinates √mₐ/(x−a). Every fixed coordinate contributes a positive direction. Every two-cycle contributes one positive and one negative direction, independently of multiplicity. Work over the complex space with its Hermitian form. Inertia of the real sample matrices is unchanged by complexification.

If xⱼ→∞ with Σ1/xⱼ divergent, the coordinate vectors including 1/xⱼ span densely. To check the added coordinate, take an orthogonal vector and form its Cauchy series H(z) with that vector's coefficients and an extra term c/z. On Re z>b+1 the ratio |a|/|z−a|≤1+|z| bounds H by a linear function via Cauchy–Schwarz. Divide by (1+z)². A bounded holomorphic function in this half-plane vanishing on the indicated tail is zero by the disk zero condition, since the disk images of the samples have divergent sum of distances to the unit circle. The series is meromorphic by local uniform convergence away from the poles. Taking residues, including at zero, forces every coefficient to vanish. See the [earlier density proof](../riemann-flow-01a2913b/Riemann.md).

Consequently, with κ the number of **distinct** zeros in Re z>0,

    N(t) = κ + 1{t>r}.

* For F(z)=ξ(1/2+z), N(0)=0 is exactly the Riemann hypothesis. The [official formulation](https://www.claymath.org/wp-content/uploads/2022/05/riemann.pdf) fixes the centering. The finite positive prefixes are insufficient to prove it.
* For an elliptic-curve completed L-function centered at s=1, take F(z)=Λ(E,1+z) under the displayed analytic hypotheses. The completion factors are nonzero and regular at the center, so r is the analytic rank. For finite κ it is precisely the transition of the same signed test. Identifying r with the rank of rational points is the arithmetic claim in the [stored manuscript, Theorem 1.1](../bsd-reading-01a2913b/source/p001.txt) and the [BSD rank question](https://www.claymath.org/wp-content/uploads/2022/05/birchswin.pdf). We do not assume the answer. Finite κ is not proved here. In particular using κ=0 would impose a critical-line hypothesis on this completed function.

If a finite K is strictly positive definite, its first transition is at τ=1/(vᵀK⁻¹v). This follows by minimizing cᵀKc subject to cᵀv=1. For nested positive panels the minimum cannot rise. Under the all-on-line hypothesis the infimum equals r by the infinite formula. A candidate value is already known to be zero for the actual centered ξ. This makes ξ a calibration of the method, not a measurement of an unknown BSD rank.

At 2,048-bit working precision the actual 48-reading ξ panels give τ approximately 3.44949·10⁻⁵⁵ on integer offsets and 4.48126·10⁻²¹ on prime offsets. Ten direct interval solves cross-check the incremental calculation. The [exact controls](pencil.log) use zʳ(z²+4)(z²+9), optionally multiplied by ((z−1/4)²+16)((z+1/4)²+16). For r=0,…,4 and κ=0,2, all 110 rational inertia tests on nine samples agree. With the baseline given, four fixed binary comparisons are necessary and sufficient for these five candidate orders in the supplied threshold menu. [Native decoder](native/mass.result.json)

## Navier–Stokes in the same formula

Let f(h) be the instantaneous stretching response to binary changes of the seven mode signs. Use the continuation comparison K(p,q)=f(p XOR q). The six nonzero Walsh characters give

    K(p,q)= Σₐ wₐ χₐ(p)χₐ(q),         w=(12,14,−8,10,18,4).

The six character columns are orthogonal, each with squared length 128. Their row vectors span all six coordinates. The matrix therefore has five positive and one negative direction. Marking a given column and subtracting t times its outer product yields the same index transition at that column's signed coefficient, including the negative one. [Exact checks](pencil.py) verify the full 128 by 128 factorization and all six transitions on an independent spanning panel. This is a vortex-stretching coefficient. A negative direction here has no implication of fluid blow-up or of a zeta zero.

In all three settings the reduction extracts the weight or counts the negative directions of a specified continuation form. The marked coordinate and the permitted comparison have to be supplied. The analytic cases require convergence and density. The fluid case has a finite character basis.

## Can the sample locations themselves be inferred?

In a separate test discard the sample coordinates xᵢ and the individual readings gᵢ. Keep only named off-diagonal entries Kᵢⱼ and the promise of the displayed ratio law. Each edge imposes the homogeneous equation

    gᵢ + gⱼ − Kᵢⱼ(xᵢ + xⱼ) = 0.

There are 2n unknowns with unavoidable common scale. Rank 2n−1 determines both lists up to that scale. Positivity of x selects the ray. Fewer than 2n−1 equations cannot suffice in the unconstrained pair model because the nullity is at least two, and small perturbations of a positive solution remain positive. Even all six edges of four sites leave an extra degree of freedom. This lower bound does not apply if the evaluator is given g as a fixed function of x.

Use any nine edges of the first five sites when the normalized determinant is nonzero. Every new site needs only two further comparisons with anchors having unequal edge readings to it. Subtract their equations to recover its position directly, then recover its individual reading. This reaches the lower bound. The diagonal then follows as gᵢ/xᵢ. Degenerate records exist. For gᵢ=cxᵢ every edge reads c, and arbitrary positions remain possible.

The test permuted the five seed labels and separately permuted the other 43. For both actual ξ panels, all ten ways of deleting one seed edge gave certified invertible systems. Using just 95 of the 1,176 entries per panel, interval arithmetic verified every one of the 1,081 withheld entries including the diagonal, with error bounded by 10⁻¹⁷⁰. The [code](exterior.py) uses the hidden labels only for data generation and validation. The five-element seed set and anchor identities are supplied. The inferred x's are ratios to the first location. That is enough for the completed K and its inertia. It is insufficient to determine absolute central weight without calibration, since x ↦ cx and g ↦ cg leave K fixed and multiply τ by c².

This last result separates the coordinate information recoverable from actual pair readings from the purely incidence-based octahedron. It also identifies the missing unit of scale.
