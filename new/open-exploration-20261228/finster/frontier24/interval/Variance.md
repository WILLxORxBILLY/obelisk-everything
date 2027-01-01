# 149B · A variance bill for every lower-multiplier contender

[149](README.md) · [150](../rank/README.md) · [Lean scalar identities](Variance.lean)

First pass to the trace-one population by positive trace-square weighting as in [142](../../closure23/phase/README.md). This can only decrease S and T, separately, for a finite-price law of mean trace one. All quantities here refer to this resulting probability. Use $4x=I+Z$, $\tau=\operatorname{tr}/4$, $a=\tau(Z^2)$, $u=Ea$. By inertia and Cauchy $a\ge1$. In 149 this gives
$$
 w=1/\sqrt a,\quad X=Z/(2\sqrt a),\quad d\nu=4a\,d\mu .
$$
Write
$$
 V=E(1-\sqrt{a/2})^2=\tfrac12\operatorname{Var}(\sqrt a)+(1-E\sqrt a/\sqrt2)^2,
 \qquad D=E[a(4\xi^2+d^2)].
$$
Thus $H=4(V+D)$ exactly. Write $U$ for 149's degree-two feature on the unit traceless sphere.

**Claim.** If $0<q<k=3/25$ and $S+qT\le(1+9q)/80$, then
$$
\begin{aligned}
16(k-q)(T-9/80)\ \ge\ &
 c_0(V+D)^2+\tfrac14c_{15}\|E[\sqrt a Z]\|_{HS}^2\\
& +c_{84}\|E[aU(Z/(2\sqrt a))]\|^2 + 2^{-35}u V .
\end{aligned}
$$
Indeed $0\le \rho\le1$ since $0<w\le1$ and $2\xi=1-(w-d)^2-d^2-4m\le1$. Thus the pair term dominates $2^{-35}(w-1/\sqrt2)^2$ pointwise. Integration pays $16\cdot2^{-35}uV$ since $\nu(1)=4u$. Substitute all features into 149, subtract the assumed price comparison and divide by 16. No radius–orientation factorization occurs.

In particular at $q=7/172$ any strict saving needs **both** this size payment and the two covariance restrictions of 150. The angular term is the image of the same weighted covariance under a fixed linear map. To see this, use real coordinates of $Z/\sqrt a$ in a $\tau$-orthonormal basis. The argument X has the same coordinates in the corresponding Hilbert–Schmidt basis obtained by dividing by two. Each U-coordinate is quadratic in those coordinates by the degree-two Pauli factorization, so its weighted expectation is linear in $uC$. A law need not be a function of C. For example a balanced signed frame with radius squared 2 versus the same frame with radius squared 3 gives identical C, with different V. These costs give necessary restrictions, with slack still possible at the lower crossing.
