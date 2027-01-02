# Fifth-root coordinates, line sections and the triangle differential

[Charts.lean](Charts.lean) works on the uniformizing chart itself. It takes the normal-crossings plumbing description as input. The global curve, stack and variation are discussed in [O](THICKENING.md).

## The independent rotation model

For a finite set E of node names and a finite set F of ordinary coordinates use
$$
 X=\mathbb C^E\times\mathbb C^F,\quad
 q(s,u)=((s_i^5)_i,u),\quad
 m(s,u)=((\omega^{m_i}s_i)_i,u).
$$
Here $\omega$ is primitive of order five. The exponents are residues modulo five. Theorems act_add, coarse_act, onto and orbit identify the quotient fibers with individual orbits, including when some coordinates vanish. Complex logarithms provide pointwise lifts. No continuous choice of lift is used. For normal polyradii $r_i>0$ the coarse radii are $r_i^5$ by disk_iff.

The theorem fixed says that a rotation fixes a point precisely when all supported normal coordinates vanish. The theorem smooth retains a prescribed subset of the zero coordinates, keeps every original nonzero entry and the ordinary parameters, and works in **any** neighborhood. It varies the remaining zeros by a single small nonzero parameter. The construction atlas instantiates the named-chart laws of [Support](Support.lean) on this linear model, including its smoothing and stratum conditions. Its patches only forbid creating new nodes. This does not identify different global charts or replace continuation over a global stratum.

**Check on independence.** Replacing the product of the rotations by the diagonal subgroup would change the quotient. In two variables $s_1s_2^4$ is invariant under the diagonal rotation. Its values at $(a,b)$ and $(\omega a,b)$ differ for $ab\ne0$, although their fifth powers in both coordinates agree. Such a subgroup cannot support the claimed coarse factorization.

## Descent of a line and its section

Use a local frame on a polydisk centered at a stratum point. Allow both marking and fixed-node inertia. A finite group G of exponent dividing five acts through a surjection $\pi$ to the above rotations. A scalar factor $A(g,x)$ describes the action on the frame in the convention
$$
 f(gx)=A(g,x)f(x),\qquad A(gk,x)=A(g,kx)A(k,x).
$$
The formula in Lean uses additive group notation. No constancy in x is required. To change to an invariant coordinate on the fifth power use
$$
 U(x)=\sum_{g\in G} A(g,x)^5 .
$$
At zero every summand is one by the cocycle law. By continuity, U is nonzero on a neighborhood. Reindexing gives $U(kx)A(k,x)^5=U(x)$. Thus $U f^5$ is invariant and its zero set agrees locally with that of f. For the actual holomorphic line U is holomorphic. Shrink to an invariant polydisk if necessary.

For an invariant function H with a convergent expansion on this polydisk, write its coefficients as $c_{p,b}$ with p normal and b ordinary. The theorem onDisk gives the convergent coarse series
$$
 \widetilde H(t,u)=\sum_{a,b} c_{5a,b}\,t^a u^b,
 \qquad \widetilde H(q(x))=H(x).
$$
The Lean argument sums unconditional complex HasSum identities at each point of the orbit and shifts one rotation at a time. Every term with any normal exponent nonzero modulo five cancels. Reindex the surviving multi-indices and divide by the nonzero group size. The statement applies directly to the expansion of $U f^5$ in Line.powerSection. The hypothesis that this product has a convergent multi-index expansion is the ordinary several-variable Taylor theorem applied upstairs. The identification of the resulting series as a holomorphic function uses the ordinary power series theorem.

On overlaps of two averaging frames the nowhere-zero transition multiplier is a product of the ratio of units and the fifth power of the original change of frame. It is invariant by unit_law, on a common refinement if needed. Both that multiplier and its reciprocal have convergent expansions after shrinking around a centered point. The coarse multipliers satisfy the cocycle law because it holds upstairs and q is onto. Gluing over an actual orbifold atlas is a paper argument. The zero-set assertion does not presume a reduced zero scheme or transversality.

## The derivative on the three-root curve

In a centered disk a local period coordinate f is a nonzero analytic germ with $f(0)=0$. Assume the rotation law $f(\omega s)=\omega^\epsilon f(s)$, with $\epsilon=1$ or $4$ supplied by the two ordered channels. The analytic factorization theorem writes f as $s^{k+1}g(s)$ with $g(0)\ne0$. On the punctured disk cancel the power of s and pass to the limit to deduce $\omega^{k+1}=\omega^\epsilon$. The derivative has exact order k because its remaining factor is $(k+1)g(s)+s g'(s)$. These steps are checked by exponent, dropOne and period.

The theorem RootModel.triangle now takes three such analytic germs, positivity of the upper line degree l and the divisor identity for the orders of their derivatives. It concludes that all three derivatives are nonzero at the chart origins, the choices are all 1, the ordinary zero count is zero and $l=1/5$. It invokes the arithmetic implication in [Degree](Degree.lean). The global divisor identity, curvature positivity, nonconstancy of the germs and identification of the channel action on the period coordinate remain geometric inputs.
