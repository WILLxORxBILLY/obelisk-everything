---
title: Signed inward comparison for the critical saturated quartic
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-anchored-gauge.md
  - theory/acquisition/critical-equality-scale.md
  - engine/coherent_bridge/verify_critical_inward_loss.py
---

# Signed inward comparison for the critical saturated quartic

At $\eta=2\sqrt2$, the zero-spare, three-negative-level sufficient margin is nonnegative on the **entire** high-gauge interval $1-g^2\le10^{-6}$ in the critical gauge with $1/2\le s\le2/3$. The normalized levels are arbitrary in the fixed interval $[-1,1]$. There is no restriction on the relative rates at which the endpoint ingress, middle mass and phase tend to equality. This extends the earlier arbitrary-spacing saturated interval $1-g^2\le10^{-13}$. The anchored and midpoint certificates and the anchored collar retain their original scopes.

## The same-port comparison

At saturation the positive port lies in the span of the three axes along the occupied negative projections. Work on these axes and take $v_i=\sqrt{b_i}\ge0$. Let $d_-=1+y_1$, $d_+=1-y_3$, and $d=d_-+d_+$. The anchor has levels $(-1,y_2,1)$ with exactly the same ports before the gauge reset. Define $\kappa=11/2700$ and
$$
\mathcal A=-F-2\kappa D,\qquad C(1)=\mathcal A+\kappa D-(F_9-F)\ge\mathcal A.
$$
The last inequality is the established two-sided transfer at the actual symbol. The physical $F$ is invariant under the global positive-port phase. The defect $D$ is always evaluated **after** resetting that phase at the levels where it is used. All derivatives below are of $\mathcal A$ using that convention. A path comparison only needs overlap for the terminal filtered transfer and for applying the anchored theorem at the anchor.

Let $H=1-g^2\le10^{-6}$ and $\alpha=\sqrt H$. The variance bound gives $2g\le y_3-y_1$, so $d\le2(1-g)\le2H$. Both original extreme levels are outside $[-\sqrt3/2,\sqrt3/2]$, so the overlap identity forces $|y_2|\le\sqrt3/2$. The anchor has $s_0\le2/3$ by the same identity. The physical certificate there applies even when $s_0<1/2$. Denote its gauge and deficit by $g_0$ and $H_0=1-g_0^2$.

At all points of the rectangle between the anchor and the actual levels, differentiate in either normalized inward coordinate. The following comparison holds throughout that rectangle:
$$
 \partial_i \mathcal A\ge \frac8{81}(\tfrac19-2\kappa)-(7+68\kappa)\alpha>\frac1{400}.
$$
It follows, retaining the vanishing scale, that
$$
 \boxed{\quad C(1)\ge \frac{2\kappa}{225}H_0^3+\frac{d_-+d_+}{400}.\quad}
$$
The anchor approximation is used for $\mathcal A$ only. The final transfer uses the actual filtered form and the actual $D$. At $H=0$ the established balanced two-level equality symbol is recovered. Zero negative masses and coincident negative levels use the established lower-support results at their original scope. In the stated high-gauge domain with all three masses positive, the overlap and separation estimates above keep the anchor ordered. The pointwise comparison below requires its own distinct-level hypotheses.

## Exact derivative and a uniform remainder

Use the reference ports $u_*=(1,0,-1)/\sqrt2$, $v_*=(1,0,1)/\sqrt2$, keeping the middle level fixed. At the anchor of these reference ports $X_*w_*=-w_*/3$. Hence the first derivative of $F=\phi^*(X+I/3)\phi$ is $\phi_*^*X'_*\phi_*$ there. For each inward coordinate, direct differentiation gives $F'_*=-8/729$, $D'_*=8/81$. The latter follows from the corresponding zero-polarization diagonal of $W$ at the endpoint. The reference gauge derivative is zero. The checker computes both identities independently in exact arithmetic.

Here are quantitative bounds comparing a point in the rectangle to that reference. In this calculation $u$ initially has the original critical phase, before any phase reset on the rectangle. Since $V\ge g^2$, the negative mean has $|\overline y|\le\alpha$ and $\sum b_i(1-y_i^2)\le H$. Thus $b_2\le4H$, $|b_3-b_1|\le\alpha+6H$, and $|b_i-1/2|\le\alpha/2+5H$ on the outer axes. Taking square roots gives $|v_i-v_{*,i}|\le0.37\alpha$ there and $\|v-v_*\|\le2.1\alpha$. At the original levels $\|u+Yv\|^2\le2(1-g)$ for $Y=\operatorname{diag}y$. This and the outer displacement bound give $\|u-u_*\|\le3.2\alpha$.

For the physical kernel $K(x,z)=(1+i\sqrt2(x-z))^{-1}$, the modulus and the first and second gap derivatives are bounded by $1,\sqrt2,4$. The corresponding bounds on $c$ are $1,2,5$, by its rational formula for the modulus and by differentiation under its defining integral for the derivatives. The latter use $|g(t)|\le\sqrt{3/2}$ in the time integral. At the endpoints $|c'(\pm1)|^2=22/27$. For unit ports, the Frobenius change of each projector is bounded by $\sqrt2$ times the port change. Therefore $\|T-T_*\|_{\rm F}\le7.5\alpha$. Only the endpoint gap matters for the reference $T_*$, and its change is at most $2H$. Entrywise multiplication and the Frobenius bound give
$$
 \|X-X_*\|\le8\alpha,\qquad \|X_i-X_{*,i}\|\le11\alpha,
 \quad \|w-w_*\|\le2.2\alpha,\quad \|w_i-w_{*,i}\|\le0.75\alpha.
$$
For example, the second bound uses $\sqrt2(7.5\alpha+8H)$, and the fourth uses the moved coordinate alone. Since $\|X_{*,i}\|=\sqrt2/9$ and $\|w_{*,i}\|=\sqrt{11/27}$, these bounds give $\|X\|<0.342$, $\|w\|<0.82$, and $\|\phi_i\|<0.37$. They also give $\|\phi-\phi_*\|\le7.3\alpha$, $\|\phi\|<0.28$, and $\|(X+I/3)\phi\|\le7.2\alpha$. In
$$
 F_i=2\Re\bigl(\phi_i^*(X+I/3)\phi\bigr)+\phi^*X_i\phi
$$
subtract the reference value in the second term and use $\|X_{*,i}\|=\sqrt2/9$. The result is $|F_i-F_{*,i}|\le7\alpha$.

For the defect write $m=-u^*Yv$ along the rectangle, $q=m/|m|$, and replace $u$ by $qu$ only in the defect. Then $|m|>99/100$ and $|q-1|\le5H$, since $|m-g|\le2H$. The derivative $m_i$ differs from the real reference derivative by at most $0.71(3.2+0.37)\alpha$. This uses the bound $|v_i|\le0.71$ on the moved outer axis. Since $|m_{*,i}|=1/2$, the polar derivative gives $|q_i|\le3\alpha$. For $p=(L,R)$ after the phase reset, $\|p-p_*\|_{\ell^2}<4\alpha$ and $\|p_i\|_{\ell^2}\le3\alpha$. The defect matrix satisfies $\|W\|\le9/10$, $\|W'\|\le2$, and $\|W''\|\le6$. For the derivative bounds write each diagonal as the real part of a single resolvent minus $1/9$, and write the cross entry as
$$
 (1+2i\sqrt2)/(3(1-e+2i\sqrt2))-1/3,\qquad e=2-2y^2.
$$
The denominator modulus is at least $\sqrt8$, giving $\sqrt2+1/2$ and $4+1/2+32/(8\sqrt8)$ as bounds on $W'$ and $W''$. The displacement term in $D_i$ has error at most $16\sqrt2\alpha+12H$. The differentiated gauge contributes at most $2\sqrt2(9/10)3\alpha$. Thus $|D_i-D_{*,i}|\le34\alpha$, proving the signed derivative estimate. The checker verifies the final constants as exact radical inequalities.

## A pointwise comparison that retains a negative slope

For arbitrary gauge, take the anchor with $|y_2|\le\sqrt3/2$, $g_0\ge37/200$, and ordered original levels with $d\le3/50$. For $d>0$ use the unit total-ingress velocity $Y'=\operatorname{diag}(d_-/d,0,-d_+/d)$ and let $\mathcal A'_0$ be its signed derivative at the anchor. Then
$$
 \boxed{\quad C(1)\ge \mathcal A_0+d\mathcal A'_0-69d^2.\quad}
$$
At $d=0$ use the anchored theorem directly. In the straight segment $|m|\ge g_0-d\ge1/8$ and no gap has speed greater than one. The physical $X$ has norm at most one by its integral formula, and the bounds above give $\|X'\|\le2$, $\|X''\|\le6$, $\|w'\|\le2$, $\|w''\|\le5$. Thus $\|\phi'\|\le4$ and $\|\phi''\|\le19$. Twice differentiating the physical form gives $|F''|\le394/3$. Also $|m'|\le1$, $m''=0$, and the polar derivatives satisfy $|q'|\le8$, $|q''|\le192$. Differentiating $p^*Wp$ twice with the same reset gives $|D''|<800$, including both the port derivative and the mixed port/level derivative. Therefore $|\mathcal A''|<138$ and Taylor's integral remainder gives the bound above. All these estimates include both phase signs. They never divide by a mass, a gap, or a coherence amplitude.

On the saved inward-loss example the exact-input Arb replay encloses the actual $C(1)$ slope near $-0.01408194993$, and the physical-transfer slope near $-0.01345218815$. The signed comparison nevertheless gives $C(1)>1/100$ along the same admissible inward ray for every total ingress $0\le d\le1/50$, since the lower envelope decreases on this interval and its endpoint exceeds $1/100$. In particular it certifies the original $d=1/1000$ example directly, where the physical and filtered forms are both negative. This uses the negative slope rather than discarding it.

There is a larger exact obstruction to a fixed relative comparison. Take $y=(-0.999999,0.60398,0.60400)$, masses $(0.53615,0.41385,0.05)$, $g/\sqrt V=0.95302$ and circle phase $2.21363$ radians, all specified as exact decimals. Compare to the anchor at the same ports, regauging there. The checker encloses $0.819<\mathcal A/\mathcal A_0<0.820$. Thus the signed loss can exceed $18\%$ of the full anchor margin on a strictly ordered admissible triple. Here $\mathcal P\approx-0.01125552316$, $F_9\approx-0.01160610061$ and $F\approx-0.01160612558$. This is an obstruction to $\mathcal A\ge(41/50)\mathcal A_0$.

## A direct Gram selector for the remaining spacings

The same second-order gauge cap from the anchored proof can be built from the general level-dependent kernels. Use the anchored project's raw orthogonal coordinates $v_0=(1,b,k)$ and $u_0=(k-bZ,(1+k^2)Z,-1-bkZ)$, now at arbitrary levels $y_1,y_2,y_3$. Write $n_u=\|u_0\|^2$, $n_v=\|v_0\|^2$, $J=i\sqrt2$, and $M=n_un_v$. The independent variables are $Z,\bar Z$. Set
$$
 \widetilde X_{ij}=\frac{(u_0)_i\overline{(u_0)_j}n_v-v_{0,i}v_{0,j}n_u}{1+J(y_i-y_j)},\quad
 \widetilde w_i=v_{0,i}c(y_i),\quad
 \widetilde\phi=\widetilde X\widetilde w.
$$
The exact coefficient array of
$$
 (1+n_v|Z|^2)\left[-\widetilde\phi^*(\widetilde X+M I/3)\widetilde\phi
             -2\kappa n_v M^3\widehat D_3\right]
$$
is a $5\times5$ Hermitian matrix in the ascending phase basis. The expression is $n_u^3n_v^4(1+n_v|Z|^2)(-F-2\kappa\widehat D_3)$. In this formula $\widehat D_3$ uses the same signed $A$ and critical-gauge $g=|u^*Yv|$ as the anchored proof, with the actual $y_i$ substituted into $L,\sigma_0,c$. In particular $M^3\widehat D_3$ is a polynomial in $Z,\bar Z$. Its cap inequality from the centered disk proof is spacing-independent and holds for $g\ge37/200$. The checker constructs the matrix from pairs over $\mathbb Q(J)$ at rational levels, then compares its contraction with independent physical evaluation.

Both faces with a critical endpoint collision have an exact diagonal certificate for this selector. Rotate the coincident two-dimensional eigenspace to put the full negative projection onto one of its axes. After permutation the ports then use $v_0=(1,0,k)$, $u_0=(k,(1+k^2)Z,-1)$ at $(-1,\pm1,1)$ with $k>0$. The Hamiltonian commutes with a phase on the unoccupied middle negative axis, so the polynomial has only powers of $|Z|^2$. The checker proves that all four higher coefficients are positive, and the constant has exactly the nonnegative factor $(k^2-1)^2$ times a positive polynomial. These statements follow from exact positive sample signs and zero Sturm root counts on $[0,\infty)$. This PSD result is independent of the projective coordinates. Indeed the normalization prefactor is proportional to $n_u^4$ for fixed $v_0$. A projective chart change therefore acts by congruence on the homogeneous monomials of degree four in the two coordinates of the positive port. The zero at $k=1,Z=0$ remains in the certificate.

The general selector remains unproved between the certified faces. Floating minimizations of its normalized least eigenvalue over spectrum and mass coordinates found positive values, with the smallest values tending toward singular boundary Grams. Those calculations were used to locate possible obstructions to this specific selector. The executable coefficient formula and exact boundary checks are the saved inputs for a uniform proof. No conclusion on uniform interior PSD follows from the floating tests.

## Search and scope

Six differential-evolution runs targeted the actual margin and the physical-transfer margin, in arbitrary-spacing, logarithmic endpoint, and equality-scaled coordinates. The checker replays their exact decimal inputs at 192 bits. All six have $\mathcal P$, $F_9$, and $F$ separately negative. The smallest recorded $C(1)$ is greater than $1.93\cdot10^{-12}$. This is finite evidence. The surviving saturated branch still has positive masses, ordered normalized levels, critical gauge $0\le g\le\sqrt V$, and $1/2\le s\le2/3$. Remove $g\le37/200$, $1-g^2\le10^{-6}$, $V\le107/1000$, $\mu_2\ge15/32$, and the set $g\ge3/4,\ \mu_2\ge23/50$. Also remove the established pointwise, midpoint, anchored and collar regions and the new nonnegative signed Taylor envelope where it applies. The pointwise Taylor comparison applies only on its stated anchor hypotheses and for total ingress at most $3/50$. The missing uniform step on the complement is to control the integrated signed loss by the actual anchor margin when an anchor can be used, or to prove the exact phase margin directly. The positive-budget and unrestricted-support quartics are outside this result.

Run `.venv/bin/python engine/coherent_bridge/verify_critical_inward_loss.py` from the repository root. It binds the anchored, equality-scale and point-replay sources by SHA-256 and checks the exact constants, physical evaluations and collision Grams. The checker replay passed. Its SHA-256 is `376830174e588c1118b3eb488bbdd11b383412b89bf3977ffa6a146d52680d48`. This pass makes no commit or tag.
