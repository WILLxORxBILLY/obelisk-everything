---
title: Central anchored strip and quadratic collision transfer
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-four-anchored-boundaries.md
  - theory/acquisition/critical-four-anchored-bernstein.md
  - theory/acquisition/critical-four-saturated-gram.md
  - theory/acquisition/critical-three-budget-closure.md
  - engine/coherent_bridge/verify_critical_anchored_overlap.py
  - engine/coherent_bridge/verify_critical_four_anchored_boundary.py
---

# Central anchored strip and quadratic collision transfer

Use $\eta=2\sqrt2$, the fixed normalized interval $[-1,1]$, the critical gauge, and $1/2\le s\le2/3$. For endpoint-anchored negative support $(-1,a,b,1)$, suppose one interior magnitude is at most $1/6$ and the other is at most $5/6$. If a maximal negative mass occurs at either interior level, the sufficient quartic is nonpositive for all masses, complex coherences, and compatible positive completions in finite dimension. For $\chi\ge1/2$ the certificate gives $F\le\mathcal P\le-(1-\chi)/750$.

To prove this, use the square-product box $[-5/6,5/6]\times[-1/6,1/6]$ and its interior-label permutation. The diagonal tail caps are $1/42000$ and $b^2/10000$ in the unpermuted box. The degree-three phase Gram passed all 841 spectral controls at each of the two interior pivots with one accepted mass box per control and no fallback. The anchored half-budget chord and the low-budget cut give the claimed extension from saturation. Boundary levels and pivot ties are included. This strip adds interior-pivot coverage beyond the previously certified moderate-magnitude boxes.

## Exact overlap restriction

With $Q(y)=9-4y^2+4y^4>0$, the exact weight is
$$
 f(y)=|c(y)|^2=\frac{4+2y^2}{Q(y)},\qquad
 d(y)=\frac23-f(y)=\frac{2(1-y^2)(3-4y^2)}{3Q(y)}.
$$
If $b_a,b_b$ denote the actual negative masses on the interior levels, the upper overlap condition is precisely $b_ad(a)+b_bd(b)\ge0$. In particular two strictly interior levels beyond $\sqrt3/2$ in magnitude are infeasible with positive masses. For a strictly interior edge $|a|>\sqrt3/2$ and positive mass $b_a$, the remaining companion must have $|b|<\sqrt3/2$, and the exact upper-overlap mass cut is
$$
 \frac{b_b}{b_a} \ge \frac{(1-a^2)(4a^2-3)Q(b)}{(1-b^2)(3-4b^2)Q(a)} .
$$
The excluded denominator zeros are handled by the undivided inequality; the endpoints have zero deficit. In a signed mass chart the cutoff is quadratic in the corresponding raw amplitudes.

The lower overlap has an elementary uniform bound when an endpoint is a maximal negative mass. The two interior masses are each bounded by the total endpoint mass; hence the latter is at least $1/3$. The exact identity $f(y)-4/9=2y^2(17-8y^2)/(9Q(y))\ge0$ gives $s\ge14/27$. If the two interior magnitudes are at most $\sqrt3/2$ the upper overlap is also automatic. Thus the overlap cannot discard any mass point on the central endpoint-pivot rectangles. In the failed central Bernstein subbox from the preceding note, the exact Gram evaluated at the interior mass point $(\rho,y,z)=(23/32,1/32,1/32)$ is PSD. An independent compatible complex port there has $s=20847517340/33614381529$, $\mathcal P\approx-0.00788510$, and $F_9=F\approx-0.00801993$, with the signs certified separately. This tests a feasible point inside the mass box of the failed coefficient.

## Quadratic collision transfer

Take two occupied negative axes at levels $y_i,y_j$ separated by $d=|y_i-y_j|\le1/20$. Merge at their negative-mass mean
$$
 y_0=\frac{b_i y_i+b_j y_j}{b_i+b_j}.
$$
The ports are held fixed during motion. Rotation at the merged energy creates the extra spare mass
$$
 R=\frac{|\sqrt{b_j}u_i-\sqrt{b_i}u_j|^2}{b_i+b_j},\qquad r_0=r+R.
$$
Here $r$ is the original spare budget. Assume the original $g\ge37/200$ and the comparison satisfies $1/2\le s_0\le2/3$. In particular this overlap is automatic for merging the two interiors when both magnitudes are at most $\sqrt3/2$ and an endpoint has maximal negative mass. The closed three-negative-level theorem and its additional saturation slack from the previous collision comparison give $-\mathcal P_0\ge\Sigma_0$, with
$$
 \Sigma_0=\frac{r_0}{1000}+
 \begin{cases}
 \dfrac{11}{303750}(1-2r_0)(1-g_0^2/(1-r_0))^3,&r_0\le1/2,\\
 0,&r_0>1/2 .
 \end{cases}
$$
The lower-support reductions continue to apply to a comparison with fewer than three distinct levels. For this comparison the new signed-form transfer is
$$
 \big|\mathcal P-\mathcal P_0\big|\le 140d\sqrt R+51d^2.
$$
It certifies $F\le\mathcal P\le-\Sigma_0/2$ whenever the two charges sum to at most $\Sigma_0/2$. For example $r_0>0$ and $d\le\sqrt{r_0}/300000$ suffice. This radius scales as $\sqrt{r_0}$, compared with the previous $r_0/22000$ radius at comparable margins. At $R=0$ the linear term vanishes and the new bound permits $d\le\min(1/20,\sqrt{\Sigma_0/102})$. It preserves the zero of the margin when $R=\Sigma_0=0$.

To prove the transfer, write $y_k(t)=y_0+t\delta_k$ on the moved pair and hold all other positions fixed for $0\le t\le1$. Here $\delta_k=y_k-y_0$ on the pair and zero elsewhere. The velocities lie in an interval of width $d$ containing zero. Rotate the two-coordinate vector $v$ to the first axis in that pair. The compression of $\operatorname{diag}(\delta_i,\delta_j)$ to the first axis is zero by the mean identity. The off-diagonal entry has modulus $d\sqrt{b_i b_j}/(b_i+b_j)\le d/2$. The second diagonal entry has modulus at most $d$. The second component of the rotated $u$ has norm $\sqrt R$. Therefore the weighted velocity sums at the collision satisfy
$$
 \sum\delta_k|v_k|^2=0,\qquad
 \left|\sum\delta_k\overline u_k v_k\right|\le d\sqrt R/2,\qquad
 \left|\sum\delta_k|u_k|^2\right|\le\sqrt2 d\sqrt R .
$$
For the last bound use $\sqrt{R(1-R)}+R\le\sqrt{2R}$. The phases are unrestricted.

Write $J=i\sqrt2$, $\tau(y)=\prod_j J(y-j)/(1+J(y-j))$ over the nine nodes. The following derivative bounds in normalized coordinates are exact:
$$
 |\tau|\le1/200,\quad |\tau'|\le1/12,\quad |\tau''|\le2,\quad
 |c'|\le1,\quad |c''|\le3,\quad
 |\sigma_0'|\le6/5,\quad |\sigma_0''|\le5,\quad
 |L'|\le1/4,\quad |L''|\le1.
$$
The checker clears the positive denominators, checks each norm-gap polynomial at zero, and verifies zero roots on $[-1,1]$. The filtered resolvent kernel is $K^f_{kl}(t)=[1-\tau_k(t)\overline{\tau_l(t)}]/[1+J(y_k(t)-y_l(t))]$. Its entrywise derivatives are bounded by $(3/2)d$ and $(41/10)d^2$. The same first derivative constant applies to a single independent position in the path formula. Along the path $K^f$ is a positive contraction as a Schur multiplier on Hermitian matrices, so $\|X_9\|\le1$. The Frobenius norm $\sqrt2$ of the signed port matrix gives $\|X'_9\|\le(9/4)d$ and $\|X''_9\|\le6d^2$. For $w=c(G)v$ we have $\|w\|\le1$, $\|w'\|\le d$, $\|w''\|\le3d^2$.

At the coalesced positions expand $w^*X_9^j w$ into port paths for $j=2,3$. In one differentiated level slot the two coalesced axes have the same scalar kernel and overlap weights, so their contribution sums to one of the three velocity moments above or its conjugate. In other slots the sums of absolute port products are at most one. There are $2^j$ port choices and the total single-slot derivative weights along each path are at most $2+3j$, from the two overlaps and the $j$ kernels. Thus $|F_9'(0)|\le[8(2+9)+(4/3)(2+6)]\sqrt2 d\sqrt R$. On the whole path set $p(X)=X^3+X^2/3$. Its first derivative is bounded by $(11/3)\|X'_9\|$ and its second by $(11/3)\|X''_9\|+(20/3)\|X'_9\|^2$. Applying the product rule to $w^*p(X_9)w$ gives $|F_9''|<100d^2$.

For the exact defect use
$$
 m=-\sum y_k(t)\overline u_kv_k,\quad g(t)=|m|,\quad \zeta=\overline m/g(t),\quad
 k_\sigma=\sum\sigma_0(y_k(t))\overline u_kv_k,\qquad
 D=\tfrac43s-\sum|u_k|^2L(y_k(t))-\tfrac89g(t)+\Re(\zeta k_\sigma).
$$
This formula resets the gauge for each $t$ and uses the actual signed $D$. Since $|m'|\le d$, $g(t)\ge37/200-1/20>1/8$. Also $|k_\sigma|\le21/100$ by the centered coherence disk and port orthogonality. At the collision, $s'(0)=0$, $|m'|\le d\sqrt R/2$ and $|k_\sigma'(0)|\le(3/5)d\sqrt R$. The diagonal velocity moment and phase derivative then give
$$
 |D'(0)|\le \left(\tfrac{\sqrt2}{4}+\tfrac49+\tfrac35+4\cdot\tfrac{21}{100}\right)d\sqrt R.
$$
On the whole path, $|g''|\le8d^2$, $|\zeta'|\le8d$, $|\zeta''|\le192d^2$, the latter by differentiating the phase of the affine nonvanishing $m(t)$. Also $|s''|\le8d^2$, $|k_\sigma'|\le(6/5)d$, and $|k_\sigma''|\le5d^2$. Substitution gives $|F_9'(0)+\kappa D'(0)|\le140d\sqrt R$ and $|(F_9+\kappa D)''|<102d^2$. Taylor's formula yields the asserted loss. Neither overlap nor the filter-transfer sign is used along the intermediate path. Only the actual endpoint is used to pass from $\mathcal P$ to $F$.

For an exact example with $R=0$, take levels $(-1,0,10^{-6},1)$ and normalize $v_0=(1,1/2,1/2,1)$ and $u_0=(-1,0,0,1)$. The arithmetic-mean and overlap-preserving comparisons both have $g_0^2=4/5$ and $r_0=0$. The checker verifies $51d^2<\Sigma_0/2<11d$, so the new test applies where the previous linear-collision test does not. It also checks the signs of $\mathcal P,F_9,F$ directly.

## Overlap-preserving edge variant

If the two levels lie in $[19/20,1]$ or its reflection, choose the overlap-preserving location $y_*$ by $f(y_*)=(b_if(y_i)+b_jf(y_j))/(b_i+b_j)$. This comparator always has the original overlap. On $[19/20,1]$ the exact derivative checks give $-f'\ge1/30$ and $|f''|\le5/2$. On $[39/40,1]$ the slope bound improves to $-f'\ge1/12$. Reflection gives the corresponding positive slopes on the reflected intervals. Each inverse is unique, including a collapsed level. If the slope lower bound is $m_*>0$, Taylor expansion about the negative-mass mean cancels the weighted linear term and gives
$$
 |y_*-y_0|\le \frac{5}{4m_*}\frac{b_ib_j}{(b_i+b_j)^2}d^2
 \le \frac{5}{16m_*}d^2 .
$$
To compare the two merged configurations, translate the merged pair from $y_0$ to $y_*$. All its energies remain between $y_i$ and $y_j$, so the gauge is still greater than $1/8$. With velocity interval of width $|y_*-y_0|$, the bounds on $w'$, $X_9'$ and the defect give $|\mathcal P'|\le11|y_*-y_0|$. The explicit derivative cost is $(8/3)+(11/3)(9/4)+\kappa[(8/3)+1/4+8/9+6/5+8(21/100)]<11$. No overlap condition is imposed on the arithmetic-mean comparator. Use only the overlap-preserving comparator for its proved slack $\Sigma_0$, with the same spare mass $r_0$ and with $g_0$ evaluated at $y_*$. Thus
$$
 |\mathcal P-\mathcal P_*|\le 140d\sqrt R+
 \begin{cases}
 93d^2,&y_i,y_j\text{ in the }39/40\text{ bin or its reflection},\\
 155d^2,&y_i,y_j\text{ in the }19/20\text{ bin or its reflection}.
 \end{cases}
$$
As before, the sum of the two charges at most $\Sigma_0/2$ suffices. In either bin $d\le\sqrt{r_0}/300000$ suffices for $r_0>0$. This variant applies to a collision between an interior edge level and the endpoint even at $s=2/3$. The comparator may move the anchored endpoint inward within the fixed spectral interval; the arbitrary-spacing three-level theorem applies.

## Replay and remaining implication

~~~sh
.venv/bin/python engine/coherent_bridge/verify_critical_anchored_overlap.py
for pivot in 1 2; do
  .venv/bin/python engine/coherent_bridge/verify_critical_four_anchored_boundary.py \
    --box=-5/6,5/6,-1/6,1/6 --envelopes=1/42000,center --pivot "$pivot" --depth 9
done
~~~

The base revision is `60077f138e0fb75b26fc4d6f2fd8c9fb764306e5`. The new checker SHA-256 is `16c997efa454196ed0f9af6020c82198811ff3141af2c60ed136782709d518d4`. It binds the exact dependency fingerprints and the separate physical sign test. The replayed boundary checker SHA-256 is `288d39738e7943b87afed249330f787cf09ce1d2baf52e7bf2b5e850ea4fb627`.

The remaining anchored implication is still $\mathcal P(1)\le0$ on the actual saturated ports outside the spacing certificates, the comparison collars and the pointwise cuts. This includes endpoint-maximal masses on the uncaptured central rectangles and edge spacings with the exact overlap restriction above. The central control obstruction persists under overlap filtering. The quadratic collision bound needs either a nonzero comparison margin or a separate control of the second-order signed term at equality. General endpoint-anchored saturation, unanchored four-level support, and unrestricted support remain open. No admissible violating tuple was certified.
