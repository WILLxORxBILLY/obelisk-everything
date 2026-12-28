---
title: A uniform positive-spare endpoint interval and stationary-ray tests
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-zero-spare-closure.md
  - theory/acquisition/critical-inward-loss.md
  - theory/acquisition/critical-signed-scalar.md
  - theory/acquisition/critical-three-negative-stratum.md
  - theory/acquisition/critical-three-budget.md
  - engine/coherent_bridge/verify_critical_positive_spare_stationary.py
---

# A uniform positive-spare endpoint interval and stationary-ray tests

At $\eta=2\sqrt2$, in the critical gauge and overlap $1/2\le s\le2/3$, suppose the negative port occupies exactly three distinct normalized levels in $[-1,1]$. Let $x=\chi$ be the squared norm of the core positive port and $r=1-x$. For arbitrary positive negative-port masses, complex coherences and compatible finite completions,
$$
 1-g^2\le\frac1{193600}
 \quad\Longrightarrow\quad
 F\le\mathcal P\le-\frac{r}{350}.
$$
The stronger bound $-r/200$ holds if $1-g^2\le1/250000$. Both intervals include zero spare mass and are uniform in the middle and completion levels. Lower negative support uses its established certificates. The result uses the complete zero-spare sign and the existing two-sided transfer.

## Signed budget derivative

Fix $v$ in its occupied span, its level-dependent $w=c(G)v$, the unit core direction $\widehat u$, and an extra axis at $Y\in[-1,1]$. Thus the positive port is $(\sqrt{x}\widehat u,\sqrt{1-x})$ after rotating the phase of that axis, and $g=\sqrt x\,\widehat g$. Let $K^f$ be the nine-filter kernel and set
$$
 U=K^f_{cc}\odot\widehat u\widehat u^*,\quad
 B=K^f_{cc}\odot vv^*,\quad
 a_i=K^f(y_i,Y)\widehat u_i,\quad t=K^f(Y,Y),\quad e=a^*w.
$$
Here $c$ as a matrix subscript denotes the three occupied axes. Define $X_c=xU-B$, $\phi=X_cw$, and $j=Uw$. In the four-axis realization $X_9$ has diagonal blocks $X_c,rt$ and off-diagonal block $\sqrt{xr}\,a$. The exact quartic form is
$$
 F_9=\phi^*(X_c+I/3)\phi+xr,J_c(x),\qquad
 J_c(x)=2\Re(\phi^*a e)+(rt+1/3)|e|^2 .
$$
Its derivative includes the spare-complement contributions:
$$
 \partial_x F_9=
 2\Re\{j^*(X_c+I/3)\phi\}+\phi^*U\phi
 +(1-2x)J_c(x)+xr\bigl(2\Re(j^*a e)-t|e|^2\bigr).
$$
These identities follow by block multiplication. They remain valid at $x=1$ as polynomial identities and when $Y$ equals any occupied level. The added axis is orthogonal to the occupied axes in the coincident eigenspace.

Keep $y_2,Y$ fixed and compare to the reference at $x=1$ with extreme levels $-1,1$ and ports $v_*=(1,0,1)/\sqrt2$ and $\widehat u_*=(1,0,-1)/\sqrt2$. On the two active axes $U_*+B_*=I$ and $X_*w_*=-w_*/3$. Hence $U_*w_*=w_*/3$ and $J_{c,*}(1)=-|e_*|^2/3$. In particular
$$
 \partial_xF_{9,*}(1)=\frac2{81}+\frac{|e_*|^2}3 .
$$
Use the exact signed defect with $L(y)=4/9-d_u(y)$ and $\kappa=11/2700$:
$$
 \begin{split}
 D&=4s/3-L(Y)+\sqrt x\,d_1+x d_2,\\
 d_1&=-8\widehat g/9+\Re\sum_i\sigma_0(y_i)\widehat\gamma_i,
 \qquad d_2=L(Y)-\sum_i|\widehat u_i|^2 L(y_i).
 \end{split}
$$
At the reference $\partial_xD_*(1)=-4/9+L(Y)$. Since $L(Y)\ge0$, the reference derivative of $\mathcal P=F_9+\kappa D$ is at least $139/6075$.

## Uniform control of the derivative

Set $H=1-g^2$ and $\alpha=\sqrt H\le1/440$. We have $1-\widehat g^2\le H$ and $1-x\le H$. The variance bound $\widehat g^2\le V\le(y_3-y_1)^2/4$ gives total extreme ingress at most $2H$. The extremes are outside $[-\sqrt3/2,\sqrt3/2]$, so the sign of $|c(y)|^2-2/3$ forces $|y_2|\le\sqrt3/2$. The mean has $|\bar y|\le\alpha$ and $\sum b_i(1-y_i^2)\le H$. Thus $b_2\le4H$, $|b_3-b_1|\le\alpha+6H$, and the outer mass deviations are at most $\alpha/2+5H$. The difference of square roots then bounds the outer amplitude deviations by $0.37\alpha$. In the same gauge, $\|\widehat u+\operatorname{diag}(y)v\|^2\le 2(1-\widehat g)\le 2H/(1+\sqrt{1-H})$. Using the ingress bound and the overlap Lipschitz estimate $|c'|\le2$ from the inward comparison gives
$$
 \|v-v_*\|\le2.1\alpha,\quad
 \|\widehat u-\widehat u_*\|\le3.2\alpha,\quad
 \|w-w_*\|\le2.2\alpha.
$$
Here $\widehat u$ has the same critical phase as the actual nonzero core. The numerical bounds in these concentration estimates are checked at $\alpha=1/440$.

Write $K^f(y,z)=K(y,z)(1-\tau(y)\overline{\tau(z)})$. The endpoint factor of $\tau$ gives $|\tau(y_i)|\le\sqrt2$ times its ingress on the two extreme axes. The physical gap kernel is $\sqrt2$-Lipschitz and $|\tau|\le1$. Thus the filtered kernel perturbation on the reference active block is bounded entrywise by $3H$. On the reference active entries of the completion column it is at most $6H$, uniformly in $Y$. Positivity and filtered diagonals at most one give $\|U\|,\|B\|,\|a\|\le1$, $0\le t\le1$. Use the Frobenius bound $\|pp^*-p_*p_*^*\|_{\rm F}\le\sqrt2\|p-p_*\|$ for unit ports. Applying the kernel perturbation only to the reference terms yields
$$
 \|U-U_*\|\le5\alpha,\quad
 \|B-B_*\|\le3\alpha,\quad
 \|a-a_*\|\le3.3\alpha,\quad
 \|X_c-X_*\|\le9\alpha.
$$
Consequently $\|w\|<0.823$, $\|\phi-\phi_*\|\le8.2\alpha$, $\|\phi\|<0.293$, $\|j\|<0.287$, and $\|(X_c+I/3)\phi\|\le8.1\alpha$. The first two terms in $\partial_x F_9$ differ together from their reference values by at most $8.2\alpha$.

For the spare terms, set $\xi=(X_c+I/3)w$. The reference has $\xi_*=0$, and the same bounds give $\|\xi\|\le8.9\alpha$. Then $J_c=(rt-1/3)|e|^2+2\Re(\xi^*ae)$. Since $0\le2x-1\le1$ and $1/3-rt>0$, completing the square with the actual common amplitude gives
$$
 (1-2x)J_c
 =(2x-1)\bigl[(1/3-rt)|e|^2-2\Re(\xi^*ae)\bigr]
 \ge-\frac{\|\xi\|^2}{1/3-rt}\ge-238H .
$$
Thus the signed spare interference is a quadratic loss in $\alpha$, uniformly in $Y$. Also $|J_c'|\le 2\|j\|\|a\||e|+t|e|^2\le1.15$, so $xrJ_c'\ge-1.15H$. In particular $\partial_xF_9\ge2/81-8.2\alpha-(238+1.15)H$.

For the defect, $|\sigma_0(y)|\le1-y^2$ and $0\le L(y)\le(1-y^2)/6$ follow from their rational formulas. Each port's weighted mean of $1-y^2$ is at most $1-\widehat g^2$ by Cauchy–Schwarz on $\widehat u^*\operatorname{diag}(y)v$. Weighted Cauchy–Schwarz on the cross term then yields $|d_1+8/9|\le2H$, $|d_2-L(Y)|\le H/6$. Use $1/\sqrt x-1\le H$ here to get $|\partial_x D-\partial_x D_*(1)|\le2H$.

Together,
$$
 \partial_x\mathcal P\ge \frac{139}{6075}-8.2\alpha-240H >\frac1{350}.
$$
The derivative exceeds $1/200$ for $\alpha\le1/500$. Increasing $x$ on the same direction preserves the overlap and critical gauge and only decreases $H$. Integration to the closed zero-spare endpoint gives both claimed margins. At $H=0$, $x=1$ and the result is the endpoint statement. The argument applies uniformly at each possible extra energy. The exact convexity in the positive marginal for fixed actual coherence and spare mass therefore extends the sign and bound to all finite compatible completions.

## Exact signed chord and stationary comparison

For a fixed normalized direction and completion energy write
$$
 P(z)=\mathcal P(z^2)=a_0+a_1z+a_2z^2+a_4z^4+a_6z^6,\qquad a_6\ge0.
$$
All coefficients use the actual filtered cubic and signed defect from the same physical data. In particular $a_1=\kappa d_1$ and $a_2=f_1+\kappa d_2$. Put $q_0=267/500$ and $w_0=\sqrt{q_0}$. The signed-scalar cut gives $M_0=-P(w_0)>1/5000$ and the completed zero-spare theorem gives $M_1=-P(1)\ge0$. Direct subtraction proves the exact identity for $x=z^2\in[q_0,1]$:
$$
 -P(z)=\frac{(1-x)M_0+(x-q_0)M_1}{1-q_0}
       +(x-q_0)(1-x)\mathcal B(z),
 \quad
 \mathcal B(z)=a_4+a_6(1+q_0+x)
       -\frac{a_1}{(w_0+z)(1+z)(1+w_0)}.
$$
In particular this proves the entire open budget interval for any ray satisfying
$$
 a_4+(1+2q_0)a_6+
 \begin{cases}
 -a_1/[2(1+w_0)^2],&a_1\le0,\\
 -a_1/[2w_0(1+w_0)^2],&a_1>0
 \end{cases}
 \ \ge -\frac{M_0}{(1-q_0)^2}.
$$
The inequality follows by taking the appropriate denominator endpoint according to the sign of $a_1$. The exact chord remains available if this coefficient cut fails. At $x=1$, retain $M_1$ directly.

### A sharper whole-ray cut

The denominator bound need only be applied to the odd term. Put $d=1-q_0$, $u=x-q_0$, and
$$
 c_*=
 \begin{cases}
 [2(1+w_0)^2]^{-1},&a_1\le0,\\
 [2w_0(1+w_0)^2]^{-1},&a_1>0,
 \end{cases}
 \qquad
 \beta=a_4+(1+2q_0)a_6-a_1c_*,\qquad m=M_0/d .
$$
In fact
$$
 \frac{(x-q_0)}{(w_0+z)(1+z)(1+w_0)}
   =\frac1{1+w_0}-\frac1{1+\sqrt x}.
$$
The right side is increasing and concave in $x$. Its chord from $q_0$ to $1$ and its tangent at $q_0$ have slopes equal to the two values of $c_*$. Taking the appropriate bound and keeping the full cubic coefficient gives
$$
 -P(z)\ge\frac{u}{d}M_1+(d-u)\bigl(m+\beta u+a_6u^2\bigr).
$$
Thus a sufficient test for the full ray is nonnegativity of the displayed quadratic on $[0,d]$. If $\beta\ge0$, the minimum is $m$. If $\beta<0$ and $\beta\le-2a_6d$, it is $m+\beta d+a_6d^2$. Otherwise $a_6>0$ and the exact test is $4a_6m\ge\beta^2$. This includes $a_6=0$ and retains the exact sign at saturation. The test contains the earlier coefficient cut and keeps the contribution $a_6u^2$ even on rays for which that cut fails.

If the quadratic test is inconclusive, keep the saturation margin by testing the entire cubic lower bound. Its endpoint values are $M_0$ and $M_1$. Its derivative is the quadratic
$$
 M_1/d-m+d\beta+2(da_6-\beta)u-3a_6u^2 .
$$
Evaluate the cubic at every root strictly between $0$ and $d$ and at both endpoints. An identically zero derivative gives the constant $M_0$. This second test includes every ray passing the quadratic test and only requires quadratic root isolation. It uses the actual zero-spare margin of the same direction.

The sign of $a_1=\kappa d_1$ can be inferred from the same normalized coherence whenever $\widehat g\ge(\sqrt{97}-4)/9$. The weighted defect estimate above gives $d_1\le1-\widehat g^2-8\widehat g/9$ without a high-gauge hypothesis. This fixes the applicable slope on those rays, without dropping the signed $d_1$ from the quadratic. Below the threshold the sign of the actual $d_1$ selects the bound.

On a surviving partition interval use its endpoints and every interior strict local maximum of $P$. If a constant polynomial occurs, the already certified endpoint suffices. At an interior stationary point $z>0$ the exact sign test drops $a_2$:
$$
 P(z)=a_0+\tfrac12a_1z-a_4z^4-2a_6z^6.
$$
A second identity compares to any known safe budget $t\ge0$:
$$
 P(t)-P(z)-\frac{t^2-z^2}{2z}P'(z)
 =(t-z)^2\left[-\frac{a_1}{2z}+(t+z)^2\{a_4+a_6(t^2+2z^2)\}\right].
$$
Both identities are exact. At a stationary point a nonnegative bracket for $t=w_0$ or $t=1$ immediately certifies the sign. The exact applicable bracket threshold is $-(-P(t))/(t-z)^2$ when $t\ne z$, retaining the previously certified endpoint slack. Equality of the coordinates uses $P(t)$ directly. The derivative is the exact quintic $a_1+2a_2z+4a_4z^3+6a_6z^5$. Dropped polynomial degrees and multiple roots need no special coefficient division. A positive maximum of a nonconstant polynomial between safe endpoints is a strict interior maximum.

For this particular sextic the second derivative further gives an exact test for the existence of a strict interior maximum. On any nondegenerate surviving partition interval, intersect its open interior with
$$
 \{z>0: 2a_2+12a_4z^2+30a_6z^4<0\}.
$$
This intersection is empty or one open interval $(\ell,u)$, since the defining quadratic in $z^2$ is convex, including the affine and constant cases. On it $P'$ is strictly decreasing. A strict maximum can only occur there: a zero of $P''$ on the boundary of the negative interval has nonnegative curvature immediately on one side, which precludes a downward crossing of $P'$ there. At a quadratic double root the curvature is nonnegative on both sides. Identically zero curvature gives an affine polynomial. Thus there is a strict maximum in the partition interior exactly when the intersection is nonempty and $P'(\ell)>0>P'(u)$. Equality at a partition endpoint is covered by direct evaluation there. This replaces the existence question on each fixed ray with signs at explicit quadratic or partition endpoints. The remaining proof must control those signs or the actual maximum uniformly in the physical data.

## Searches and exact replay

The earlier admissible interior-loss ray has its unique feasible strict interior maximum of $P$ at $437/1000<\chi<438/1000$. Rational root isolation and 192-bit outward evaluation give $\mathcal P\approx-0.25450206300988$, $F_9\approx-0.25689164635361$, and $F\approx-0.25689866931773$ there. This is below the existing $\chi\le267/500$ cut. The replay isolates the root of the actual sextic derivative with all coefficient corrections present. It also compares the three forms against independent physical and filtered kernel evaluations at rational points on the same ray.

The signed bracket in the stationary comparison is negative at that root against each of $\chi=2/25,267/500,1$. A universal nonnegative-bracket estimate over physical rays would therefore lose a term the endpoints can actually absorb. It also fails without stationarity at a point satisfying the remaining scalar restrictions. Take the exact decimals
$$
 y=(-.99998,.14,.999997),\quad b=(.36945,.01009,.62046),\quad Y=-.95118 .
$$
Use the coherence $.766[-1.03796\,b_i(y_i-\bar y)+(.00137+J\, .00123)d_i]$, where $J=i\sqrt2$ and $d=(y_3-y_2,y_1-y_3,y_2-y_1)$. This gives $\chi\simeq.586755$, $g\simeq.736535$, and a normalized bracket to $t=1$ below $-11/50$. The checker separately verifies $\mathcal P\approx-0.02861234956$, $F_9\approx-0.02953990225$, and $F\approx-0.02953986316$. This point has positive budget derivative. It obstructs a proof of lossless comparison throughout the scalar survivor set and leaves the stationary-specific estimate open.

Floating searches used the actual margin and derivative, including edge charts with shrinking masses and ingress. A scan of 400,000 generated rays found no strict interior maximum satisfying the tested surviving scalar cuts, and the numerical margin optimizations did not find a positive admissible quartic. These searches do not certify exclusion of a stationary point or establish a sign on the complement.

A separate floating search minimized the earlier coefficient test $m+d\beta$ in three spectrum and mass charts, with penalties for violating the surviving scalar cuts. Its lowest objective was about $0.02140$. This is a search result for the compensated chord test, separate from the negative lossless bracket. To use that apparent slack, a covering argument must lower-bound the exact $m+\min_{0\le u\le d}(\beta u+a_6u^2)$ on feasible ray data or restrict to rays with a surviving stationary point. The floating search establishes neither bound.

Run `.venv/bin/python engine/coherent_bridge/verify_critical_positive_spare_stationary.py` from the repository root. It pins the zero-spare, inward-loss, signed-scalar and completion sources and the exact budget generator by SHA-256. It checks the constants, balanced endpoint identities at rational completion energies, symbolic budget identities and both exact-input replays. The uniform derivative proof above applies to every completion energy. The checker passed and has SHA-256 `8974c22724ecf66374d91a64a228126929c6ef75d028e26a947b9605458467d2`.

The unresolved implication concerns physical normalized rays and single-axis completion energies with $V>107/1000$, $\mu_2<15/32$, $1/2\le s\le2/3$, $q_0<z^2<1$, $1-z^2\widehat g^2>1/193600$, and either $g<3/4$ or $\mu_2<23/50$, after applying the other established and above pointwise cuts. At each surviving interior strict maximum of the exact sextic, prove
$$
 a_0+\tfrac12a_1z\le a_4z^4+2a_6z^6 .
$$
Equivalently the signed chord correction must be absorbed by the two actual endpoint margins. The stationarity constraint, the full common coherence circle, and both signed endpoint margins are available. Neither a uniform derivative sign below the new gauge band nor exclusion of all such stationary points has been established. The three-negative-level interior, unrestricted support, and smaller diameters remain open at their respective scopes. No commits or tags were created.
