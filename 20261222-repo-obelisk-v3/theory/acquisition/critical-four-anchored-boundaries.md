---
title: Moderate four-level anchored spacings and the grouped collision margin
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-four-anchored-bernstein.md
  - theory/acquisition/critical-four-saturated-gram.md
  - theory/acquisition/critical-quartic-joint.md
  - engine/coherent_bridge/verify_critical_four_anchored_bernstein.py
  - engine/coherent_bridge/verify_critical_four_collision_face.py
  - engine/coherent_bridge/verify_critical_four_anchored_boundary.py
---

# Moderate four-level anchored spacings and the grouped collision margin

Use the critical diameter $\eta=2\sqrt2$, the normalized spectral interval $[-1,1]$, the critical gauge, and the overlap $1/2\le s\le2/3$. On endpoint-anchored negative spectra $(-1,a,b,1)$ with
$$
 \frac16\le |a|,|b|\le\frac56 ,
$$
the sufficient quartic is nonpositive for all negative masses, all complex coherences, and every compatible positive completion in finite dimension. For core budget $\chi\ge1/2$ the stronger conclusion is $F\le\mathcal P\le-(1-\chi)/750$.

The prior straddling rectangle covers opposite signs. For two levels on the same negative side, the capped-tail saturation test covers the full square $[-5/6,-1/6]^2$. The three distinct pivots $0,1,3$ passed all 841 spectral controls with 3251, 841, and 6963 accepted mass boxes, respectively. Swapping the interior labels covers pivot 2 because both intervals are identical. Reflection with conjugation covers the positive square. This uses the unchanged diagonal caps $1/42000$ for both levels and the unchanged margin $m/100000$, where $m$ is the total normalized port mass on the two interior levels. The established anchored half-budget chord transfers each saturation certificate and the low-budget theorem covers $\chi\le1/2$. The established lower-support and prior spacing certificates continue to apply.

## Grouped endpoint face

Set $\kappa=11/2700$ and $S=-F_9-\kappa\widehat D_3$, where $\widehat D_3$ is the polynomial gauge majorant. If the negative port is supported on the two endpoints, let $r$ be the squared positive norm perpendicular to the occupied negative axes and let $\delta$ be the difference of the two negative endpoint masses. Then for every finite compatible positive completion,
$$
 S\ge\frac{r+(1-r)^3\delta^2}{100}.
$$
This auxiliary inequality holds at every gauge, including $g=0$. Its use as a majorant for $-\mathcal P$ requires $g\ge37/200$. The low-gauge theorem gives the quartic sign separately.

To compute the margin, group the coincident negative axes at each endpoint and rotate the resulting occupied axes to nonnegative negative amplitude. Reflect and conjugate so the squared negative mass ratio is $N\in[0,1]$. In the weighted coordinates with levels $(1,-1,\mathrm{side},Y)$, squared weights $(1,N,E,G)$, and $Y\in[-1,1]$, use the raw ports $(1,1,0,0)$ and $(-N,1,1,1)$. Their squared norms are $n=1+N$ and $p=N^2+N+E+G$. This represents every core direction up to scale and phase when its amplitude is nonzero. Here $E,G$ are nonnegative raw spare weights, $r=(E+G)/p$, $\delta=(1-N)/(1+N)$, and $g^2=4N^2/(np)$. The filter tail between the first three axes and any axis vanishes, since those levels are filter nodes. The fourth diagonal uses $1-|\tau(Y)|^2$. Also $s=2/3$, $A=-8g^2/9$ and $D_d=8/9-G L(Y)/p$ in the gauge majorant. Zero core and vanishing negative endpoint mass follow by continuity or by retaining $p>0$ at the corresponding boundary.

The checker constructs the exact cleared numerator of $S-[r+(1-r)^3\delta^2]/100$ with positive multiplier $C^2L_K^3 n^4p^3$. Here $C=9(9-4Y^2+4Y^4)$ and $L_K$ is the product of $9[1+2(Y-1)^2][1+2(Y+1)^2]$ and the nine tail denominator factors. For each of the ten coefficients of $E^eG^f$, $e+f\le3$, it divides exactly by $N^{3-e-f}$. The coefficient of $E^0G^0$ also divides exactly by $(1-N)^2$. The 17,400 rational tensor Bernstein coefficients of the resulting blocks are strictly positive across both spare placements and both $Y$ half intervals with $0\le N\le1$. The extracted nonnegative factors are restored at their zeros. The code binds the numerator to an independent complex physical evaluation.

For arbitrary multiplicities, fix the endpoint masses, coherence and spare mass. $F_9$ is convex in the positive marginal by the filtered joint quartic identity. In $\widehat D_3$ only $D_d$ depends on the spare allocation and it is affine in that allocation. The claimed margin is constant over this allocation. The one-axis special case $E=0$ thus implies the all-completion bound. Coincident energies use a spare axis perpendicular to the occupied negative axis in that eigenspace. The comparison keeps the balanced zero $r=\delta=0$.

## Two comparison collars

For any admissible endpoint-anchored symbol, including spacings outside the moderate range, with $g\ge37/200$, put $B=|v_b|^2\le1/16$. Move the $a$ axis to $-1$ and then delete the negative component on the $b$ axis. Normalize the negative port, project the positive port perpendicular to the new negative port, and normalize it. Let $r_0,\delta_0$ be the grouped endpoint comparison's spare mass and imbalance. Put $\Sigma=[r_0+(1-r_0)^3\delta_0^2]/100$. With $m_a=|u_a|^2+|v_a|^2$ it follows that
$$
 \mathcal P\le-\Sigma+118m_a(1+a)+21\sqrt B.
$$
In particular the right side is at most $-\Sigma/2$ when the two losses sum to at most $\Sigma/2$. Reflect or interchange the inner labels for the corresponding collars. The same bound with spacing term zero holds upon deleting both interior negative components, using their total mass $B\le1/16$ and the comparison obtained by the same projection and normalization at the original levels.

The preceding weighted level estimate gives the spacing term for $S$. For the deletion step $\|v-v'\|\le\sqrt{2B}$ and $\|u-u'\|\le\sqrt{32B/15}$, since $|\langle v',u\rangle|\le\sqrt{B/(1-B)}$. Their sum is below $3\sqrt B$ for $B>0$. The filtered Schur map contracts the operator norm on Hermitian matrices and $\|X_9\|,\|X'_9\|\le1$. Using the projector Frobenius differences gives $\|X_9-X'_9\|\le3\sqrt{2B}$. Also $\|w\|,\|w'\|\le1$ and $\|w-w'\|\le\sqrt{2B}$ since $|c|\le1$. Telescoping the cubic and quadratic in $F_9$ bounds its change by $(11+8/3)\sqrt{2B}$. Deletion changes $s$ by at most $B$ because $s$ is the mass-weighted mean of a function in $[0,1]$. In $D_d$ the positive diagonal term has change at most $2\|L\|_\infty\|u-u'\|$, with $\|L\|_\infty\le1/6$. Together these give $|\Delta D_d|\le(9/2)\sqrt B$. The gauge moment changes by at most $3\sqrt B$, so $|\Delta q|\le6\sqrt B$. The centered coherence sum in $A$ is bounded by $21/100$ and changes by at most $(63/100)\sqrt B$. Hence $|\Delta A|\le7\sqrt B$. With $|A|<11/10$, and with the factor $(15-10q+3q^2)/8$ and its derivative bounded by $15/8$ and $5/4$, the resulting majorant change is less than $30\sqrt B$ for $B>0$. The checker verifies the resulting constant $21$ exactly. At $B=0$ the deletion difference vanishes. No intermediate port requires a gauge or overlap cut for this comparison of $S$. Convert to $-\mathcal P$ only at the actual symbol.

## Obstruction to a fixed collision chart

For the existing affine phase Gram at levels $(1,-1,2/5,-1)$ take raw negative ratios $(B,C,K)=(3/5,0,4/5)$ and phase coordinates $(Z,T)=(3/4,0)$. Then $B^2+K^2=1$, the positive port is coherently aligned with the merged endpoint, and $F_9=F=\widehat D_3=\mathcal P=0$. Keeping $B,C,Z,T$ fixed and moving $K$ to $5/6$ makes $S$ strictly positive and $\mathcal P,F_9,F$ separately strictly negative. Both statements are replayed exactly or with outward rounding.

Any Bernstein box in this fixed chart that contains the balanced mass point in the relative interior of its $C=0$ face cannot have every Gram control PSD. Contract with the fixed monomial vector at $(Z,T)$. Every active Bernstein weight is strictly positive at the balanced point and their weighted contraction is zero, so each active control contraction must be zero. This would force the same quadratic form to vanish on the whole mass face. Its strictly positive value at the perturbed $K$, together with the polynomial identity principle, contradicts that conclusion even if $5/6$ lies outside the box. The same argument applies in the radial sector with $\rho=B$, because the congruence is constant in that perturbation. On the collision face a moving coordinate for the merged coherence is $N=B^2+K^2$, with positive coordinates $(u_1,u_3)=(B+KZ',K-BZ')$ and pivot $u_0=-N$. This separates the coherent part from the $N|Z'|^2$ endpoint spare weight. A uniform estimate for the terms created by opening the collision with two independent negative masses remains necessary.

The boundary checker also verifies the exact tail envelopes $|\tau(Y)|^2\le Y^2/10000$ and $|\tau(Y)|^2\le(1-Y^2)^2/600$ by Sturm count after restoring each canceled zero. Its exact PSD fallback checks a zero pivot by requiring its row and column to vanish. These envelopes alone did not give a full boundary certificate. For example, the center-capped straddling box $[-1/6,0]\times[0,1/6]$, pivot 0, has an indefinite exact Bernstein control in radial sector 1 at spectral index $(0,0)$ and mass index $(1,0,1)$ in the subbox $[11/16,3/4]\times[0,1/16]^2$. An indefinite control leaves the box unresolved. Reproduce it with the boundary checker using `--box=-1/6,0,0,1/6 --envelopes=center,center --pivot 0 --depth 12 --stop 1`. This diagnostic is expected to exit unsuccessfully after printing the exact failed control.

## Replay and remaining scope

~~~sh
for pivot in 0 1 3; do
  .venv/bin/python engine/coherent_bridge/verify_critical_four_anchored_bernstein.py \
    --mode saturated-tail --box=-5/6,-1/6,-5/6,-1/6 --pivot "$pivot" --depth 10
done
.venv/bin/python engine/coherent_bridge/verify_critical_four_collision_face.py
.venv/bin/python engine/coherent_bridge/verify_critical_four_anchored_boundary.py --identities-only
~~~

The worktree base revision is `60077f138e0fb75b26fc4d6f2fd8c9fb764306e5`. The checker digests identify the exact local files independently of the base revision. The unchanged rectangle checker SHA-256 is `20d5671628957680ecb3be5f60f50a9f5cff55c6cb09e6c5e93a699d373470d0`. The grouped collision and boundary checkers have SHA-256 values `bae1992f14359b5421d1f74132ff4323b7d63cf06ad3ec15e13ca598eee13265` and `288d39738e7943b87afed249330f787cf09ce1d2baf52e7bf2b5e850ea4fb627`, respectively.

The unresolved implication is $\mathcal P(1)\le0$ on endpoint-anchored core ports outside the certified rectangles and collars and other previously certified sets. Such spacings have at least one interior magnitude below $1/6$ or above $5/6$. The full half-budget transfer is already available there. Unanchored four-level spectra and unrestricted support remain open. No admissible quartic violation was certified.
