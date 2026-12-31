# The price of restoring a correlated input

[Recovery test](Recovery.md) · [Instruments](Access.md) · [Exact controls](reference.py)

## 1. Which old density matrices can actually split?

Fix the density matrix $\sigma$ itself, its measured vector $b$, $s=\|b\|^2<1$ and a desired gain $0<v\le 1-s$. Allow the choice of label probabilities. Equality at the fixed-radius Holevo price is feasible **iff** $\sigma$ commutes with $A(b)$ and the following real subspace has positive dimension.
$$
 M=\sigma(I+A(b))^{-1},\qquad
 U_\sigma=\{u:[M,A(u)]=0\}.
$$
For $b\ne0$ the dimension condition follows from commutation. With commutation, the entire equality geometry consists of probability laws on
$$
        U_\sigma\cap\{a:\|a\|=\sqrt{s+v}\}
        \quad\text{with barycenter } b .
$$
The corresponding states are uniquely $M(I+A(a))$. A **fair** two-child equality split requires a nonzero direction in $U_\sigma\cap b^\perp$. These are exact tests even on a singular input. For $s=1$ no gain is possible.

Indeed [the equality theorem](Recovery.md) forces the commutation, the common $M$ and membership of every vector. Conversely, $M$ is positive of trace one by $(I+A(b))^{-1}=(I-A(b))/(1-s)$. Its own vector is zero. The parallel component vanishes by this same inverse, the perpendicular ones by conjugation with $A(b/\|b\|)$, and at $b=0$ this is the hypothesis on $\sigma$. For $a\in U_\sigma$, cyclicity and the anticommutator give $\operatorname{tr}M A(a)Q_i=a_i$. Thus the stated vectors really are the means. The two ends of a diameter through $b$ suffice, with probabilities $(1\pm\sqrt{s/(s+v)})/2$. For a fair pair the chord must instead have midpoint $b$. If a prescribed feasible gain fails the test there is a strict gap even over arbitrary finite label sets. Take the compact convex hull of the triples (density, squared mean length, entropy) and maximize the last coordinate on the closed slice fixing the first two. Every optimum has a finite decomposition.

For instance take axes $Z,X$ and old state $(I+\beta Z+\delta Y)/2$, $0<\beta^2+\delta^2<1$, with both coefficients nonzero. It has the same measured vector as the canonical state with $\delta=0$. Small displacements along $X$ are feasible, but no positive gain can have the same optimal price. A pure state with both measured means zero cannot split at all.

There is a **single instrument** for all eligible spectators at the specified geometry. With $B_x=I+A(x)$ use
$$
 K_j=\sqrt{p_j}\,B_{a_j}^{1/2} B_b^{-1/2}.
$$
The barycenter gives $\sum K_j^\dagger K_j=I$. Commutation gives $K_j\sigma K_j^\dagger=p_j M B_{a_j}$. No measurement of $M$ or reset of its sector weights is needed. This local split is available even in the four-dimensional example where changing those weights by a common recovery channel is impossible.

## 2. Two sharp prices for disturbing a purification

Suppose the old system is now purified by an inaccessible reference. Apply a system-only instrument with fresh, uncorrelated equipment, producing conditional states with mean vectors $a_j$ and nonselective output $\sigma$. Retain the classical result elsewhere. Measure the return by the squared overlap
$$
 f=\langle\Psi|(\Lambda\otimes{\rm id})(|\Psi\rangle\langle\Psi|)|\Psi\rangle
$$
with the old purification, where $\Lambda$ forgets the outcomes. This is entanglement fidelity. It tests the joint state even though the system alone is exactly restored. Set $\beta=\sqrt s$, $p=(1+\beta)/2$, $q=1-p$ and $r=\sqrt{s+v}$.

**Free geometry.** For arbitrary states and arbitrary instruments,
$$
                  f\le f_\parallel=
        \frac{1+s+\sqrt{(1-s)(1-r^2)}}2 .
$$
Equality is possible at the same time as the minimum Holevo price, using the diameter law of `1 on a canonical parent.

**Prescribed transverse geometry.** Suppose $\sigma$ commutes with the axial question $Z=A(b/\beta)$, and each $a_j=b+\sqrt v\,u_j$ with $u_j$ unit and perpendicular to $b$. Then the sharp upper bound is smaller when $\beta v>0$.
$$
 x_*=\frac{v}{4(1+\sqrt{1-r^2})},\qquad
 f\le f_\perp=\left(\sqrt{p(p-x_*)}+\sqrt{q(q-x_*)}\right)^2 .
$$
Every eligible equality ensemble of this form in `1 attains it with the very same instrument displayed there. At $\beta=0$ the formula agrees with the first bound and works without an axial commutation assumption. The corresponding instrument still attains it for every equality ensemble.

**Proof of the first price.** For each outcome the overlap is at most the squared root fidelity of its system marginal with $\sigma$. This follows by purifying that output, optimizing the environment vector paired with $|\Psi\rangle$, and using the purification characterization of fidelity. The same characterization shows that dropping a spectator cannot reduce root fidelity, and that averaging two pairs cannot reduce the weighted average of their root fidelities, by appending matching orthogonal flags to optimal purifications.

Reduce each pair to its real qubit plane as in [Recovery](Recovery.md), dropping its spectator and then averaging with transpose. Simultaneous transpose preserves fidelity. The resulting squared fidelity is
$$
 \tfrac12(1+b\cdot a_j+\sqrt{(1-s)(1-\|a_j\|^2)})
$$
by the determinant formula. Average and apply concavity of the square root. For the diameter construction all states commute and have the same spectator given the axial sign. The instrument in `1 on a canonical parent gives outcome overlaps $(\operatorname{tr}\sqrt{\sigma}\sqrt{\rho_j})^2$ because its amplitude vectors are the vectorizations of $\sqrt{\rho_j}$. These are exactly the commuting fidelities. All radii are equal. In general the first price requires equal radii and equality in both fidelity comparisons on every attained outcome.

## 3. Proof of the transverse price

Use the canonical purification, the vectorization of $\sqrt\sigma$. Resolve the old reference by the transposed axial sign, and the output system by the axial sign. The initial vector lives only on $++$ and $--$, with lengths $\sqrt p,\sqrt q$ there. Both sign marginals return on average. The joint probabilities in order $++,+-,-+,--$ must therefore be
$$
                          p-x,\quad x,\quad x,\quad q-x .
$$
Cauchy–Schwarz on the two diagonal blocks bounds $f$ by
$(\sqrt{p(p-x)}+\sqrt{q(q-x)})^2$, decreasing in $x$.

The operator $A(u_j)$ swaps the system signs isometrically, leaving the reference sign alone. On the conditional joint state its expectation is $\sqrt v$. Split this expectation over the two reference signs and bound each off-diagonal entry by the product of its block lengths using a purification. Average over $j$ and apply Cauchy–Schwarz again. Thus
$$
           \sqrt v\le 2\sqrt{x}\,(\sqrt{p-x}+\sqrt{q-x}).
$$
The right side increases from zero up to $x=pq$. Differentiation in the interior gives the sign of $\sqrt{(p-x)(q-x)}-x$. Its value at $pq$ is $2\sqrt{pq}$. The first solution of equality is exactly $x_*$ above, as one sees by squaring or by the following attainment calculation. Hence $x\ge x_*$, proving the claim.

On each relevant qubit factor the conditional density is the matrix with diagonal $p,q$ and off-diagonal $\sqrt v/2$. Its positive square root is the matrix plus $\sqrt{1-r^2}\,I/2$, divided by $\sqrt{1+\sqrt{1-r^2}}$, by Cayley–Hamilton. Both off-diagonal entries square to $x_*$. Its diagonal entries square to $p-x_*,q-x_*$. In the two-axis representation the spectator of the child agrees with that of the parent because $M$ commutes with both axes. Consequently the vectorized square roots from `1 attain both Cauchy bounds simultaneously, also when the transverse directions differ by label. For $\beta=0$ the parent commutes with every child and shares $M$, giving the first price directly.

The strict separation for $\beta v>0$ follows because the square-root overlap is strictly less than the root fidelity on the noncommuting qubit pair. Equality of trace and trace norm for this product would make it positive and hence self-adjoint, forcing commutation. At the counted chart $s=36/49,\ v=4/147$, the achievable joint returns are **0.993013287088** on the diameter and **0.990796287923** on a fair transverse chord. Both realize the identical minimum Holevo price. In either case exact return of the untouched joint state would require $v=0$.

The absolute and conditional prices thus have an operational interpretation with a new constraint. A record can be created and the local density restored while a reference detects the disturbance. The result requires the stated system and instrument model. Nothing in a packet lap supplies the reference, the quantum controls or the probabilities.

## 4. Can both prices be optimal across many old records?

Suppose $R$ is known to the controller. Test a separate purification for each old record. Fix the distribution of old squared radii $s_R$, allow canonical parents and free conditional preparations, and prescribe only the total gain $v$. Put $w_R=1-s_R$, $W=Ew_R$ and $G(y)=(1-\sqrt{1-y})/2$. For $W>0$ the two sharp prices obey
$$
 \chi\ \ge\ E[F(s_R+v_R)-F(s_R)],\qquad
 1-Ef_R\ \ge\ E[w_R G(v_R/w_R)]\ \ge\ W G(v/W).
$$
A zero slack term is zero. The first two inequalities are attained simultaneously for **any** feasible gain profile by diameter splits with the instruments of `1. The last follows by strict convexity, with equality exactly at proportional allocation $v_R=w_R v/W$ on flexible records.

The [Holevo optimum](Spin.md) instead fills to a common squared radius $t$, so $v_R=(t-s_R)_+$. At $0<v<W$ there is a joint optimum iff the flexible old radii are constant. Indeed proportional allocation makes every flexible gain positive, and $(t-s)/(1-s)$ is strictly decreasing in $s$ for $s<t<1$. Conversely a common flexible radius makes the prescriptions agree. At either endpoint there is only one gain allocation. With two equally likely old squared radii $0,1/2$ and total gain $1/4$, the Holevo optimum assigns $1/2,0$ and the purification optimum assigns $1/3,1/6$. Both profiles are physically achievable.

The whole lower boundary is attainable. Minimize the first displayed lower bound plus $\lambda\ge0$ times the second over feasible allocations. On a flexible parent with interior gain $x$ the condition is
$$
               F'(s_R+x)+\lambda G'(x/w_R)=\nu .
$$
Take zero if the derivative at zero already exceeds the common level $\nu$. Otherwise take the unique solution. The derivative increases strictly to infinity. Continuity gives the required total for $0<v<W$. The tangent inequality proves optimality and strict convexity gives uniqueness. All efficient cost pairs arise from these scalar objectives or pure fidelity minimization, by the supporting line theorem on the convex upper set of the two costs. This description uses freely adjustable instruments. It gives lower bounds for a fixed physical apparatus.

Finally, if only $W,v$ are prescribed and the old law itself can vary, the [correspondences result](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c99510db/new/correspondences/00/Proofs.md) in bits gives $\chi\ge W F(v/W)$. Indeed $F(s+x)-F(s)\ge(1-s)F(x/(1-s))$ by integrating the increasing derivative at $s+(1-s)y\ge y$, then apply weighted Jensen. Both prices are now attained together by mass $W$ at zero radius with gain $v/W$ and the rest at radius one. For $W=0$ nothing moves. This law is an optimizer under a stated freedom. It cannot determine the original packet frequencies.
