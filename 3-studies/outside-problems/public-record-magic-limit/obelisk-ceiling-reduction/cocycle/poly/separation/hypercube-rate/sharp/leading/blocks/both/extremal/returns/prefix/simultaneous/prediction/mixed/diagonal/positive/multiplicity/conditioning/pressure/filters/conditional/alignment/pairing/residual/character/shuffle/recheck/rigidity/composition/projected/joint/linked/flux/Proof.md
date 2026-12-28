# The signed combination and the missing shared-star coordinate

Use the [previous definitions](../Proof.md) throughout. The cube dimension r is odd. There are $2M=2^r$ vertices and $N=rM$ edges. In the direct sum over signings write $D_e=\oplus_\sigma\sigma_eP_e$, $H=\sum D_e$, $T=H/(M\sqrt r)$. The involutions are real symmetric. Two conflict precisely when one cross incidence holds. All correlations use the **one** normalized functional
$$
 \phi(X)=\mathrm{Tr}(H^{2h}X)/\mathrm{Tr}(H^{2h}),\qquad h=N\lceil\log r\rceil.
$$
Set $J=\phi(T^2)$. The [previous concentration argument](../../Proof.md) gives $J=B_r^2+o(1)$ for $B_r=\|T\|$, with $1/e\le\liminf J\le\limsup J\le e$. The broader uniform-edge problem and the optimized shell have the [same asymptotic amplitude](../../../../../../../../../../../../../../../../../../../../../../../../../../../README.md) by the previous comparison. We use only its dimension-independent upper bound and the product lower bound.

## A. Orbit data

Set $p(e,f)=\Re\phi(D_eD_f)$. Conflicts have zero pairing. Averaging signs in every moment kills every odd multiplicity. Each surviving word equals the scalar determined by inversion parity. Thus all graph automorphisms preserving the conflicts preserve the powered pairings, including swapping the two sides of the cube. This argument does not assume a physical implementation of that swap.

Let s denote the common distinct-edge shared-vertex pairing. Use the [inward and outward conventions](../Proof.md#4-stronger-result-on-radius-six) and abbreviate
$$
 p=r p_2^{OO}=r p_4^{II},\quad q=r p_4^{OO}=r p_6^{II},\quad u=r p_4^{OI}.
$$
The equalities follow by reversing endpoints, changing the site distance by two. The old three transfers are exactly $S=rs-p$, $V_0=p-q$, $U_0=p-u$. Their signs come from the same cyclic trace, with $p_{ab}-p_{cb}=-L_{abc}$. Therefore
$$
 (1+2J)^2 Q=J^2 rs+(1+4J+2J^2)p-(1+J)^2q-2J(1+J)u.\tag{1}
$$
The coefficient of the shared-star coordinate is **positive**. We next bound the other three terms jointly.

## B. Copying a conflict graph into paired products

For each fixed even site distance $2\le t\le 6$, every disjoint pair type satisfies $|p(e,f)|=O(r^{-1/2})$. This includes the opposite edges of a square. Here and below disjoint means sharing neither endpoint.

Choose the largest odd m with $2m+7\le r$. Begin with every incidence $e=(x,x+i)$ of an m-cube on base directions, where i is a unit vector and x even. Extra coordinate labels are disjoint from the base. Assign $f(e)=(y,y+v)$ as follows. Addition is binary. Mark a different extra unit $z_i$ per direction. Fixed sets T use spare coordinates outside all markers.

| Type | y | v |
|---|---|---|
| Distinct OO | $x+T$, $|T|=t$ | fixed extra unit outside T and the markers |
| Distinct OI, $t\ge4$ | $x+T$, $|T|=t$ | fixed unit in T |
| Parallel outward | $x+T+z_i$, $|T|=t-1$ | i |
| Parallel inward | $x+i+T+z_i$, $|T|=t-2$ | i |

Distinct II at $t\ge4$ reduces by endpoint reversal to distinct OO at $t-2$. At two, distinct II shares a center and distinct OI conflicts. The table exhausts the other commuting orbits.

All companions commute with one another. In the first two rows the directions are parallel, so the two cross incidences agree. In the last two rows different markers forbid cross incidences between different directions, while equal directions are parallel. All base-companion cross incidences vanish except in the last row at two. In that row, between e and the companion of $e'=(x',x'+i')$ the two incidences are exactly $[x=x']$ and $[x+i=x'+i']$, both symmetric in the base edges. Thus e commutes with its own companion, and mixed conflict bits cancel in pairs. It follows that the Hermitian involutions $D_eD_{f(e)}$ have exactly the m-cube conflict graph.

To transfer the norm bound rigorously, take the normalized even moment of their sum in any finite representation. It is at most $2^{N_m}$ times the average even moment over independent signings, by positivity. The average is representation-independent by the word argument above. It is bounded by the corresponding maximum physical norm to the same power. Take roots and send the power to infinity at fixed m. Thus the mean of the products has norm at most $B_m/\sqrt m$. Each term has the same powered expectation. This proves the claim. [Finite checks](tests.txt) include 2,279,728 ordered comparisons and the [native parity table](Mirror.obl).

Consequently the old $K=\max |p(e,f)|$ over distinct commuting pairs within site distance six obeys
$$
 |s|\le K\le |s|+O(r^{-1/2}),\qquad s\ge-1/(r-1).
$$
The last estimate follows from positivity of one star square.

## C. A simultaneous measurement for exponentially many modes

Here is the step that makes the shared-star separation quantitative. For any state on the direct sum, let $A_e=D_e/\sqrt M$. Use the [weighted rotation estimate](../../../../../../Proof.md) $\sum_e\langle A_e\rangle^2\le e$ with Euler's number on the right. That estimate holds blockwise and extends by convexity. Write $\Delta=2(r-1)(r-2)$ for the conflict degree.

For any orthogonal real coefficient rows of lengths at most one let $X_j=\sum_e u_{je}A_e$ for $1\le j\le l$. Uniformly for $l\le M/r^6$,
$$
 \boxed{\left\|\sum_j X_j^2\right\|\le e+O(r^{-2}).}\tag{2}
$$
The earlier sequential estimate was applied at subexponential rank. We use one common pointer interaction. Start in any purified system vector times l independent real Gaussian pointer states of position variance $a^2=\Delta/M$. Their momenta have variance $1/(4a^2)$ in units with $[q,p]=\mathrm i$. In the momentum representation set $H_p=\sum p_jX_j$, $U_t=\exp(-\mathrm it H_p)$ and $X_j(t)=U_t^*X_jU_t$. These identities hold on the Gaussian domain by differentiating finite matrices, whose derivatives in p are bounded for bounded t.

For any system vector v and fixed p, put $b=u^t p$. Vector-valued Bessel, the triangle inequality and the conflict degree bound give
$$
 \sum_j\|[H_p,X_j]v\|^2
 \le \sum_e\|[H_p,A_e]v\|^2
 \le \frac4{M^2}\sum_e\left(\sum_{f\sim_{\rm conflict}e}|b_f|\right)^2\|v\|^2
 \le \frac{4\Delta^2}{M^2}\|p\|^2\|v\|^2 .
$$
Here the last step uses Cauchy–Schwarz within each row and the column degree bound. This holds even for the p-dependent evolved vector. Integrating the Heisenberg derivative over time and then over the Gaussian gives a direct-sum norm bound $|t-s|d$ on the change of the X-list acting on the initial vector, where $d^2=l\Delta/M$. The initial position list also has norm d.

The final position list in the input picture is $Y=q+\int_0^1 X(t)dt$. It is within $2d$ in this norm of both $X(0)$ and $X(1)$. Denote its norm by P and the initial X-list norm by B. Measure all final positions. At each result y, let m be the posterior X expectations. Then $\|m\|^2\le e$ and $2y\cdot m-\|y\|^2\le e$. Since final positions commute with final system operators, averaging gives
$$
 P^2\le e+\|(Y-X(1))\Psi\|^2\le e+4d^2,\qquad
 B\le P+2d .
$$
This proves (2). The Gaussian device proves a norm inequality. It need not be run to compute any entry of the finite signed table. Its backreaction is the integrated commutator estimate, with the full state retained.

## D. The positive angular measure

For **both** kinds of cube vertex v put $W_v=r^{-1/2}\sum_{e\ni v}D_e$. On all $2M$ vertices let $A$ be normalized cube adjacency. Set
$$
 F_z=\frac1{2M}\sum_v(-1)^{z\cdot v} W_v,\quad
 \lambda_z=1-2|z|/r,\qquad
 \mu=\sum_z \phi(F_z^2)\,\delta_{\lambda_z}.
$$
These are nonnegative weights, with no normalization to a probability distribution. Walsh orthogonality gives three equivalent definitions for $m_j$,
$$
 \int x^j\,d\mu
 =\frac1{2M}\sum_{v,w}(A^j)_{vw}\Re\phi(W_v W_w)
 = \mathbb E_{\rm walk}\Re\phi(W_{v_0}W_{v_j}).
$$
$F_0=T$, the full-mask coefficient vanishes because every edge has one endpoint on each side, and $m_0=1+(r-1)s\le r$. Hence $\mu(1)=J$, $\mu(-1)=0$ (point masses). In the $A_e$ coordinates the rows of $F_z$ are $(\chi_z(v)+\chi_z(w))/(2\sqrt N)$ at edge vw. Their Gram is diagonal with entries $(1+\lambda_z)/2$, by summing the two self and two cross terms.

Take $\eta=\sqrt{18\log r/r}$. The number of modes outside $[-\eta,\eta]$ is at most $4M r^{-9}$ by the independent-sign exponential moment bound. Indeed $\cosh u\le\exp(u^2/2)$, and optimizing at $u=\eta$ bounds each tail. Apply (2) to all these rows **at once**. Thus
$$
 \mu(|x|>\eta)\le e+O(r^{-2}),\quad
 m_2\le e+O(r^{-2})+\eta^2m_0,\quad
 |m_j|\le e+o(1)\quad(j\ge3).
$$
The last error is uniform since $r\eta^3=o(1)$.

## E. The joint conclusion

Let $f_t$ be the pairing of two W's at distance t, averaged over the cube. At two, among the $r^2$ edge choices there are $(r-2)(r-3)$ distinct OO, $r-2$ parallel outward, two shared center, two parallel inward and the remaining choices conflict. Hence $f_2=p+o(1)$ by B. At three, viewed from site to center, two distinct directions outside the three-set give OI at site distance four. At four the generic type is OO. The excluded fraction is $O(1/r)$ and these pairs share no vertex, so B gives $f_3=u+o(1)$ and $f_4=q+o(1)$. At one the count gives $f_1=[1+2(r-1)s+(r-1)p_{\rm square}]/r=O(1)$. The two-step return probability is $1/r$. Three and four steps repeat a direction with probability $O(1/r)$, and a four-step return costs $O(1/r^2)$. Since initially $|f_2|=O(\sqrt r)$, we obtain
$$
 p=m_2-s+o(1),\qquad u=m_3+o(1),\qquad q=m_4+o(1).
$$
In particular $J\le q+o(1)\le e+o(1)$ and $|u|\le e+o(1)$ **even when K stays large**. All quantities are on the original trace. Equations (1) and (2) give
$$
 \boxed{Q=\frac{J^2}{(1+2J)^2}rs+O(1+|s|\log r).}\tag{3}
$$
This proves $Q=O(1)$ iff $s=O(1/r)$ at the requested power, since $J\ge1/e-o(1)$ and $s\ge-1/(r-1)$. If $rs\to+\infty$ the relative error vanishes. On a subsequence with bounded Q we now know $K=o(1)$, so the [old signed estimate](../Proof.md#4-stronger-result-on-radius-six) gives $Q\ge J^2/(1+2J)-o(1)$. On any subsequence violating that estimate Q would be bounded above and (3) bounds it below, a contradiction. Thus
$$
 \boxed{\liminf (Q-J^2/(1+2J))\ge0}
$$
with **no small-K hypothesis**. A possible large star has been isolated, not proved absent. An upper test avoiding it entirely is given in [the radial filter proof](Window.md).

The new [Lean file](Probe.lean) checks the parity, joint scalar pointer budget, projection and scale deductions. The copy construction, continuous pointer argument, combinatorial counts and asymptotics here are written proofs.
