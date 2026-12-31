# 60 · The sharp cost of moving the demicube

[Original sign challenge and coordinates, 53](../../hinge/wide/README.md) · [Boost, 54](../../hinge/orbit/README.md) · [Free masses on fixed directions, 55](../../hinge/capacity/README.md) · [Cloud geometry, 56](../contact/README.md) · [Variational rounding, 59](../force/README.md) · [Earlier local Hessian, 17](../../support/split/README.md)

## 1. Four different variational problems

Work at $\kappa=7/172$ on the trace-normalized shape probability $\mu$ of [15](../../support/mixed/README.md). Let $a=R^2,\ A=E_\mu a,\ d\nu=a\,d\mu/A,\ x=.8-2/a,\ V=E_\nu x^2$, and $e$ be the larger within-group eigenvalue splitting in the notation of 59. The price L uses independent draws and the normalization in 59. All directions below may range over the entire oriented plane space.

| Admissible choices | Sharp leading minimum of $L-47/50$ |
|---|---:|
| Sixteen sign-mark slots of 53, fixed directions, uniform ν | $45\rho/32$ exactly |
| Same slots and marks $x_i=\pm\rho$, eight of each, uniform ν, all directions free | $(125/32)\rho^2+o(\rho^2)$ |
| Same sixteen marks, all directions and all masses free | $(2059/640)\rho^2+o(\rho^2)$ |
| **Any balanced law**, $0<V$, $\|x\|_\infty\to0$, all masses, marks and directions free | $(2027/1920)V+o(V)$ |

The first three rows are balanced and $V=\rho^2$. In the first, freeing the weights alone retains the same linear term by 55. The final row means precisely
$$
 \boxed{\lim_{\epsilon\downarrow0}\inf_{\substack{0<V,\ \|x\|_\infty\le\epsilon\\e=0}}
 \frac{L-47/50}{V}=\frac{2027}{1920}.} \tag{1}
$$
It holds also for the enlarged class $E_\mu e^2\le\epsilon V$. Equivalently the same lower limit applies along every sequence with $\|x\|_\infty\to0$ and $E_\mu e^2=o(V)$. No condition on support cardinality or on the ratio $\|x\|_\infty/\sqrt V$ enters. There is no assigned graph for (1). The coefficient concerns the specified radial scalar, not the Wasserstein distance in 51. This theorem does not cover finite excursions out of the shrinking band. [Report 59](../force/README.md) supplies a separate fixed-width certificate.

## 2. A forced graph at any hypothetical lower coefficient

Suppose a sequence violates the lower limit strictly. In the relaxation of 59 replace $10^6$ by $\tau\to\infty$ so slowly that $\tau E_\mu e^2=o(V)$, taking $\tau\ge10^6$. The transfer in 59 §2 gives $L_*\le L+o(V)$. Write $k=25/9$. There is a fixed $0<c<2027/4320$ such that, after passage to a subsequence,
$$
 k E_{\nu^2}(J_*-G)-cV<0 .
$$
Indeed $L_*-.94=A^2 E(J_*-G)$ and $A\to5/2$. At each stage minimize this last functional on **all** laws of marked planes with the same upper bound on $|x|$. Keep that stage's fixed $\tau$. Compactness and continuity give a negative minimum. From here on use the variables of these new minimizers, in particular $V>0$ by 59 (2) at zero marks. No ratio of the new V to the original one is needed.

The angular table of 59 §3 remains valid since increasing $\tau$ only increases the kernel. As in 59 §4,
$$
 EK+EW\le(.66+c)V,\qquad
 k E_i(J_*-G)\le c(V+x_i^2)/2
$$
on every support row. Thus $E_i W=o(1)$ uniformly by copositivity, and the first two unmarked harmonic means are $O(\sqrt V)$. These estimates suffice for [59 §§5–6](../force/README.md#5-recovering-sixteen-labels-from-the-measure). Explicitly the A, B and C restricted distance errors tend uniformly to zero, so the A,C masses tend uniformly to $1/16,5/16$. For B one may use 59's bounds with the additive errors replaced by $.09^2/(4\tau)$ and $1.1^2/(4\tau)$ by the same square completion. The common-leaf argument then separates every pair into shrinking neighborhoods of the three cosines. The A classes are therefore sixteen in number and each has five C neighbors. The same representative argument determines the demicube graph. In particular both the scaled hinge error r and the actual scaled wedge b on edges tend uniformly to zero, since B also controls the wedge. The $\mu$ masses $p_i$ of the classes tend uniformly to $1/16$.

## 3. A sharp calculation on independent clouds

Use the notation in [56 §§4–6](../contact/README.md#4-a-quadratic-bound-on-the-mean-displacement) on an independent transversal, one draw per label under conditional $\mu$. Bars are uniform label averages. Write
$$
 h=3/2,\quad z_i=\sqrt{a_i-1},\quad g_i=z_i^2,\quad
 \Delta_i=g_i-h,\quad w_i=16p_i-1,\quad \sigma^2=\operatorname{Var}_{16} z.
$$
Let $t=\sum r/80$, $S_2=\sum(r^2+b^2)$, summed over unordered edges. Use $B\in[0,b]$ for the scaled minimizing wedge in $J_*$.

**Small squared errors.** The upper price is $.94+O(V)$. By 59 §7 the loss in the diagonal replacement is at most $4.5 E S_2$. In the final absorption there keep $.0002(|r|+B)+.001\tau(b-B)^2$ on each edge. Indeed after the signed linear payment we have $.0014(|r|+B)+2(.059)^2\tau(b-B)^2$ before paying $10(r^2+b^2)$, with $|r|,B\le10^{-4}$. Hence
$$
 E\sum(|r|+B)+\tau E\sum(b-B)^2=O(V),\qquad E S_2=o(V). \tag{2}
$$
Here use uniform convergence of r and B and $\tau\to\infty$. The same statements apply to actual balanced tuples with small edge defects, price $.94+O(V)$ and masses tending to uniform, taking $B=b$ and dropping all penalty terms. This observation will be used in §5.

**Diagonal and determinant.** For one transversal their contribution is exactly
$$
 .14(\bar g+\overline{w\Delta})^2+\tfrac14\overline{a(1+w)^2}.
$$
We have $E\overline{\Delta^2}=(625/64+o(1))V$ by $dg/dx=25/8$ at zero, $p_i\to1/16$ and $d\nu/d\mu\to1$ uniformly. The identity in 56 §4 gives
$$
 \bar\Delta=\sigma^2+|\bar v|^2-1.25t-\operatorname{tr}(P G_{\rm aux})/32, \tag{3}
$$
where $v_i=\sqrt{a_i}X_i$ and $G_{\rm aux}=vv^\top-zz^\top$. Its last term has magnitude at most $163 S_2/32$ by the same Schur estimate in 56 (use the absolute trace bound on the projected Gram and add the positive transverse trace). Thus $E(\bar\Delta)_-=O(V)$. Expand the square at h and keep its tangent. Completing the weight square, or keeping half its positive quadratic term, bounds the display below by
$$
 .94+.67\bar\Delta+.3\overline{w^2}-O(\overline{\Delta^2}).
$$
The price upper bound and (2) now give $E|\bar\Delta|=O(V),\ \overline{w^2}=O(V)$. Consequently $E(\bar\Delta)^2=o(V)$ by the shrinking support bound. In the following $E(\bar\Delta)^2$ denotes the expectation of the square. With full quadratic precision the expected diagonal and determinant contribution is
$$
 .94+.67 E\bar\Delta+
 E\overline{.625w^2+.92w\Delta}+o(V). \tag{4}
$$
The omitted determinant square beyond its tangent is $o(V)$ by the preceding estimates.

**The mean spatial vector.** Center the row averages of $G_{\rm aux}-G_0$ as in 56. The centered scalar products $\bar v\cdot(v_i-\bar v)$ then equal $\bar z(z_i-\bar z)$ plus an error vector with uniform mean square at most $(4.6/16)^2 S_2$. The covariance of v has largest eigenvalue at most $.5+o(1)$ uniformly by centering the full Gram and using 56 (6). Taking squared norms, averaging and using Cauchy with (2) gives
$$
 (.5+o(1))E|\bar v|^2\ge1.5 E\sigma^2-o(V).
$$
Also $E\sigma^2=E\overline{\Delta^2}/6+o(V)$ by $g=z^2$ and the bound on $E(\bar\Delta)^2$. Therefore
$$
 E\bar\Delta\ge\tfrac23 E\overline{\Delta^2}-1.25 E t-o(V). \tag{5}
$$

**The hinge.** Each unordered edge contributes at least $4p_i p_j z_i z_j r_+$ above its determinant term, including both orders. Thus the contribution totals at least $1.875 E t_+-o(V)$ by (2) and convexity. This pays the $.8375 E t$ from (4)–(5) regardless of sign. The remaining weight square gives
$$
 L_*-.94\ge
 \left(\frac{.67\cdot2}{3}-\frac{.92^2}{2.5}\right)E\overline{\Delta^2}-o(V)
 =\frac{2027}{1920}V-o(V).
$$
This contradicts $L_*-.94<A^2 c V/k$. All little-oh estimates refer to the chosen sequence. In particular no differentiation of a minimizing measure or of product roots was used.

## 4. Attainment of the leading coefficient

Use the closed family in [54 §1](../../hinge/orbit/README.md#1-what-the-hinge-can-miss). In a fixed Clifford star boost the first spatial coordinate and z by the matrix with diagonal $\sqrt{1+s^2}$ and off-diagonal s, starting from $(\sigma/\sqrt2,\sqrt{3/2})$. Then
$$
 \Delta_i=2s^2+\sqrt3\,s\sqrt{1+s^2}\,\sigma_1,\qquad
 w_i=-\frac{92}{125}(\Delta_i-\bar\Delta).
$$
These give positive probabilities $(1+w_i)/16$ for small s. All contacts stay exactly closed, all opposite pairs stay inside clipping, and the diagonal and determinant price is exact. We have $\bar\Delta=2s^2,\ \overline{\Delta^2}=3s^2+O(s^4)$, hence (5) is sharp and the weight square vanishes to leading order. Thus (1) is attained in the limit. The exact coefficient $2027/18750$ on $\overline{\Delta^2}$ also recovers the translation coefficient $2027/9375$ of [17](../../support/split/README.md) after matching the spatial translation norm squared $3s^2/2$. The new lower bound permits arbitrary measures and controls all potentially better excursions as the radial band shrinks.

## 5. Moving the directions of the original sign-mark example

Keep eight marks of each sign $x_i=\pm\rho$. Consider a sequence of balanced tuples with arbitrary directions and either set of masses from the table and $L\le.94+O(\rho^2)$. The construction below supplies such sequences. By compactness and the [single-shell equality theorem](../../support/triples/README.md), every limit, after relabeling, is a uniform D. In particular all sixteen masses tend to $1/16$ and all required graph errors vanish after passing to a subsequence. Apply §3 to these deterministic transversals, with $V=\rho^2$. Now
$$
 \bar\Delta=(125/32)\rho^2+O(\rho^4),\qquad
 \overline{\Delta^2}=(625/64)\rho^2+O(\rho^4).
$$
Consequently (5) forces $t\ge(25/12)\rho^2-o(\rho^2)$. The edge cost alone is at least $(125/32)\rho^2-o(\rho^2)$. Uniform ν means $w_i=-5x_i/4$ and the diagonal and determinant sum to .94 exactly. With free weights, completing the square in (4) allows at most a further saving
$$
 .625\left(\tfrac{92}{125}-\tfrac25\right)^2(625/64)\rho^2+o(\rho^2)
 =(441/640)\rho^2+o(\rho^2),
$$
since $-5x_i/4=-(2/5)\Delta_i+O(\rho^2)$. This gives the third row of the table.

For sharpness start with the native sign directions $n_i=\sigma/\sqrt5$ and signs $s_i=\sigma_1$. In the star take the unit vectors
$$
 X_i=(n_i+\lambda e_1)/\|n_i+\lambda e_1\|,\qquad \lambda=5\sqrt5\,\rho/8 .
$$
On the 48 unordered same-sign edges the new cosine is $1-.8/(1+2s_i\lambda/\sqrt5+\lambda^2)$. On the 32 opposite-sign edges it is $(.2+\lambda^2)/\sqrt{1+1.2\lambda^2+\lambda^4}$. Subtracting the hinge location l of 59 gives respectively
$$
 m-l=(5/16)\rho^2+O(\rho^3),\qquad
 m-l=(155/96)\rho^2+O(\rho^4).
$$
Both are positive. All wedges vanish, the other 40 pairs remain strictly inactive and the scaled mean displacement is $(25/12)\rho^2+o(\rho^2)$. The exact hinge surplus is $2z_i z_j r+r^2$ on each edge. It gives precisely the claimed leading charge with either uniform ν or the optimized leading weights of §4. Thus even arbitrary reorientation cannot remove the quadratic cost at the specified two radii. The sign of the cubic diagnostic was never assumed.

[Exact series and identities](check.py) · [Independent rational enclosures](replay.py) · [Lean controls](Sharp.lean). The lower-limit argument is analytic. The replay bounds the exhibited laws by rational square-root enclosures at positive radii. It serves as a separate check of normalizations, counts and units.
