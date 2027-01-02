---
title: A completion-independent Schur test for critical budget rays
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-positive-spare-stationary.md
  - theory/acquisition/critical-zero-spare-closure.md
  - theory/acquisition/critical-signed-scalar.md
  - theory/acquisition/critical-three-negative-stratum.md
  - engine/coherent_bridge/verify_critical_budget_completion_schur.py
---

# A completion-independent Schur test for critical budget rays

At $\eta=2\sqrt2$, use the normalized interval $[-1,1]$, three distinct negative-port levels, positive masses, the critical gauge, and $1/2\le s\le2/3$. Fix the normalized core direction $\widehat u$ of a nonzero coherence and let $\widehat g=-\widehat u^*\operatorname{diag}(y)v$. Along this ray $x=\chi$, $g=\sqrt{x}\widehat g$, and $r=1-x$. The Schur test below certifies the whole budget ray for every compatible completion whenever it passes on the core data. In particular it proves
$$
 1-\widehat g^2\le1/50000,qquad 1/2\le x\le1
 \quad\Longrightarrow\quad
 F\le\mathcal P\le-(1-x)/500.
$$
The bound is on the normalized direction's gauge, allowing actual gauge close to $1/\sqrt2$ at the bottom of the ray. The established low-budget cut supplies the rest of the ray, including $x=0$. A validated continuous level and mass rectangle below also certifies the full ray, for every coherence direction and completion.

## Exact cancellation at half budget

Let $K^f$ be the nine-filter kernel and keep the notation of the [signed budget derivative](critical-positive-spare-stationary.md#signed-budget-derivative). In particular define
$$
 U=K^f_{cc}\odot\widehat u\widehat u^*,\quad B=K^f_{cc}\odot vv^*,\quad
 w=c(G)v,\quad b=Bw,\quad j=Uw,\quad \phi_x=xj-b.
$$
For a one-axis completion at $Y$ put $a_i=K^f(y_i,Y)\widehat u_i$, $t=K^f(Y,Y)$, and $e=a^*w$. The exact filtered form has the dependence
$$
 F_9(x)=F_c(x)+x(1-x)(J_0+xJ_1),\qquad
 F_c(x)=\phi_x^*(xU-B+I/3)\phi_x,
$$
where
$$
 J_0=-2\Re(b^*ae)+(t+1/3)|e|^2,\qquad
 J_1=2\Re(j^*ae)-t|e|^2 .
$$
The actual signed defect is
$$
 D=4s/3+d_1\sqrt x+d_2 x-(1-x)L(Y),
 \qquad L(Y)=4/9-d_u(Y)\ge0,
$$
with $d_1=-8\widehat g/9+\Re\sum_i\sigma_0(y_i)\overline{\widehat u_i}v_i$ and $d_2=-\sum_i|\widehat u_i|^2L(y_i)$. All these expressions refer to the same ray and the same actual filtered matrix. Put $\kappa=11/2700$.

For this test choose $q=1/2$ in the [whole-ray chord bound](critical-positive-spare-stationary.md#a-sharper-whole-ray-cut), which applies with the exact endpoint values at any $q>0$. Put $d=1-q$, $w_0=\sqrt q$, $M_0=-\mathcal P(q)>1/1000$ and $M_1=-\mathcal P(1)\ge0$, by the audited cut and saturation theorem respectively. If $a_1=\kappa d_1$ is the signed odd term of the sextic in $\sqrt x$, set $c_*=[2(1+w_0)^2]^{-1}$ for $a_1\le0$, and $c_*=[2w_0(1+w_0)^2]^{-1}$ otherwise. With $a_4,a_6$ the full coefficients of $x^2,x^3$, define the compensated chord score
$$
 S(Y)=M_0/d+d\{a_4+(1+2q)a_6-a_1c_*\}.
$$
The chord lower bound with $a_6\ge0$ implies
$$
 -\mathcal P(x)\ge \frac{x-q}{d}M_1+
 (1-x)\min\{M_0/d,S(Y)\}.
$$
This follows by retaining the linear interpolation of the two values $M_0/d,S(Y)$ in the affine part of the chord bound and discarding its nonnegative quadratic part. Both endpoint values are explicit, and at $x=1$ this gives $M_1$ exactly.

For $F_c(x)=\sum_{i=0}^3 f_i x^i$, its part of $S$ at general $q$ is
$$
 \frac{-f_0-q f_1+(1-2q)f_2+(1-3q^2+q^3)f_3}{1-q}.
$$
Thus at $q=1/2$ the coefficient of $f_2$ vanishes identically. The full one-axis part of $S$ is exactly $-J_0-q(2-q)J_1+\kappa L(Y)$. Setting $k=3/4$, we obtain
$$
 \begin{split}
 Q_c&=-2f_0-f_1+\tfrac34 f_3
 -\kappa[8s/3+d_2+(\sqrt2+c_*/2)d_1],\\
 S(Y)&=Q_c-2\Re(\phi_k^*a e)
       -\bigl((1-k)t+1/3\bigr)|e|^2+\kappa L(Y).
 \end{split}
$$
There is no division by $r$, a phase amplitude, or a level gap.

## Joint Schur test with no completion-energy variable

Write the feature columns as $f(y)$ with $K^f(y,z)=f(y)^*f(z)$. Let $W$ have rows $\widehat u_i f(y_i)^*$, so $WW^*=U$ and $a=W f(Y)$. Set $H=w^*Uw$, $N=\phi_k^*U\phi_k$, and $\omega=\phi_k^*Uw$. With $h=W^*w$ and $p=W^*\phi_k$, the completion interference uses the same column and is bounded above by its contraction with
$$
 \mathcal H=hp^*+ph^*+\tfrac7{12}hh^* .
$$
Here the only changes are using $t\le1$ in the coefficient of $|e|^2$, and dropping the favorable $\kappa L(Y)$ in the lower bound for $S$. In particular, the two amplitudes are not varied independently. The largest possible contraction of $\mathcal H$ on the feature unit ball is its nonnegative upper eigenvalue $\lambda_+$, allowing the value zero on the orthogonal complement or for the zero column. On the span of $h,p$ the trace and negative determinant, with a padded zero eigenvalue in rank at most one, are
$$
 \mathsf t=2\Re\omega+\tfrac7{12}H,\qquad
 \mathsf d=HN-|\omega|^2\ge0.
$$
Therefore $\lambda_+=(\mathsf t+\sqrt{\mathsf t^2+4\mathsf d})/2$, and $S(Y)\ge Q_c-\lambda_+$ for every $Y$. For any positive $Q=Q_c-\varepsilon$, $Q\ge\lambda_+$ is equivalent to $Q(Q-\mathsf t)\ge\mathsf d$. At $Q=0$ the conditions are $\mathsf d=0$ and $\mathsf t\le0$. This handles $H=0$ and collinear projections without a reciprocal. The interval evaluator can also upper-bound $\mathsf d$ by $H\|W^*(\phi_k-cw)\|^2$ for any constant $c$, using the orthogonal-projection identity. This permits a stable bound when direct subtraction is too wide.

If $Q_c-\lambda_+\ge\varepsilon$ with $0\le\varepsilon\le1/500$, the previous chord bound gives $\mathcal P\le-\varepsilon(1-x)$ over $[1/2,1]$. The exact convexity in the positive marginal extends the same inequality to all finite compatible completions at fixed coherence and budget. In the one-axis calculation, a completion on an occupied level is still perpendicular to the occupied negative axis in that eigenspace. The formulas include such collisions and $Y=\pm1$. The established lower-support results handle vanishing masses or negative-level collisions. The physical sign uses the established two-sided transfer $F\le\mathcal P$.

## An analytic full ray near the balanced direction

Put $H_*=1-\widehat g^2\le1/50000$, $\alpha=\sqrt{H_*}$. Concentration of both ports gives $\sum b_i(1-y_i^2)\le H_*$ and $\sum|\widehat u_i|^2(1-y_i^2)\le H_*$. As in the [high-gauge budget proof](critical-positive-spare-stationary.md#uniform-control-of-the-derivative), the total outer ingress is at most $2H_*$, and the overlap gives $|y_2|\le\sqrt3/2$. Thus $b_2,|\widehat u_2|^2\le4H_*$. The signed bounds also give $|d_1+8/9|\le2H_*$ and $|d_2|\le H_*/6$, with $d_1<0$. The exact overlap identity gives $|s-2/3|\le H_*/4$ by using $|4y^2-3|\le3$ and $9-4y^2+4y^4\ge8$ in $|c(y)|^2-2/3$.

The core filtered contribution $-2f_0-f_1+3f_3/4$ consists of the expectation of
$$
 2B^3-\tfrac23B^2-2\Re(UB^2)+\tfrac23\Re(UB)-BUB+\tfrac34 U^3
$$
in $w$, with operator real parts in the mixed terms. First restrict both ports to the outer axes. In the expectation of a product of $m$ Grams there are $m+1$ level slots. Their amplitude factors consist of products of two port amplitudes, with an additional overlap of modulus at most one at the ends. Each slot sums in absolute value to at most one by Cauchy–Schwarz. If that slot is the middle level, its factor is at most $4H_*$. A union bound over slots bounds the total change in this core contribution by $108H_*$, using the six displayed coefficients and $|K^f_{ij}|\le1$.

Next normalize the outer negative port and take the normalized direction of the outer positive port perpendicular to it. The squared outer norms differ from one by at most $4H_*$ and the magnitude of their inner product is at most $4H_*$. The port projector errors in Frobenius norm are at most $4H_*$ for the negative port and
$$
 (4+4\sqrt2/\sqrt{1-4H_*})H_*<10H_*
$$
for the positive port, by separating its normalization and its rotation. Snap the two outer levels to $-1,1$. The filtered kernel changes entrywise by at most $3H_*$ on the outer block, by the endpoint factor of the tail and the $\sqrt2$ gap Lipschitz bound. For the combined normalization and snap, the operator changes in $B,U$ are at most $7H_*,13H_*$ and the vector change in $w$ is at most $7H_*$ by $|c'|\le2$. The matrices and witness vectors used in the comparison all have norm at most one. Telescoping the six expectation terms gives respective bounds in units of $H_*$ of $70,56/3,82,68/3,41,159/4$. This keeps the signed operator products available at the snapped symbol.

Write $p$ for the normalized left mass of the snapped negative port. Its orthonormal positive port is fixed up to a phase. The exact snapped contribution is
$$
 \frac1{54}+\frac{(2p-1)^2(136p^2-136p+141)}{162}\ge\frac1{54}.
$$
The polynomial identity can be checked by similarity with the diagonal of the snapped negative amplitudes, in the weighted two-dimensional basis. In particular, the mass imbalance of either sign costs no linear term. The original defect contribution differs from its balanced value by at most $\kappa[(8/3)/4+4+1/6]H_*$. Combining the truncation, normalization, displacement, and defect estimates therefore gives
$$
 Q_c\ge Q_{c,*}-383H_*,\qquad
 Q_{c,*}=1/54-\kappa[16/9-(8/9)(\sqrt2+c_*/2)].
$$

For the eigenvalue loss compare the full ports to the balanced reference with the middle level fixed. The same concentration argument gives the norm differences $2.1\alpha$ for $v$, $3.2\alpha$ for $\widehat u$, and $2.2\alpha$ for $w$. Indeed each outer mass differs from $1/2$ by at most $\alpha/2+5H_*$, hence each outer amplitude by at most $.38\alpha$. For the positive port use $\|\widehat u+\operatorname{diag}(y)v\|^2\le2(1-\widehat g)$. The bounds hold for $\alpha\le1/200$, as checked by the same radical estimates. The Frobenius projector bounds and outer kernel displacement give $\|U-U_*\|\le5\alpha$ and $\|B-B_*\|\le3\alpha$. As $\|w\|\le\sqrt{2/3}$, the changes in $b$ and $j$ are at most $4\alpha$ and $5.6\alpha$. At the balanced reference $\phi_k=-5w_*/12$. Hence writing $\phi_k=-5w/12+\delta$ gives $\|\delta\|\le9.2\alpha$. In the feature quadratic the parallel coefficient is $-1/4$. Completing the square for a unit-ball feature vector $f$ yields
$$
 f^*\mathcal H f
 =-\tfrac14|h^*f|^2+
 2\Re\{(f^*h)(\delta^*W f)\}
 \le4\|\delta\|^2\le339H_*.
$$
This uses $\|W\|^2=\|U\|\le1$. Thus the core comparison and completion loss both retain the quadratic scale in $\alpha$:
$$
 Q_c-\lambda_+\ge Q_{c,*}-722H_*>1/500
 \qquad (H_*\le1/50000).
$$

## Validated rectangle and surviving problem

Use the rational rectangle
$$
 \begin{split}
 y_1&\in[-.99996,-.99994],&y_2&\in[-.0526,-.0524],&
 y_3&\in[.99994,.99996],\\
 b_1&\in[.4854,.4856],&b_2&\in[.0564,.0566],&
 b_3&=1-b_1-b_2 .
 \end{split}
$$
The allowed complex directions are exhausted by $\widehat u=(-\cos(\pi A)e+\sin(\pi A)e^{i\pi\theta}(v\times e))/\sqrt V$, with $e_i=v_i(y_i-\bar y)$, $0\le A\le1/2$, and $-1\le\theta\le1$. The determinant of the measurement lift is unused; the parametrization retains all regular and singular fibers of these data. The collapsed orientations at both ends and both phase endpoints are included. The checker bisects the two angle intervals and keeps the full level and mass rectangle in every outward enclosure. It certified $Q_c-\lambda_+>1/1000$ on 14,812 terminal cells with none unresolved. Thus the same bound $\mathcal P\le-(1-x)/1000$ holds throughout the rectangle and for every completion whenever the overlap holds.

A broader rectangle tested with the same natural interval evaluation retained unresolved cells. The floating search in three physical parametrizations found an approximate lower value $0.01587$ for $Q_c-\lambda_+$, with the overlap and a weak variance cut imposed. The same square used in the analytic proof gives $\lambda_+\le4\delta^*U\delta$ on arbitrary core data, with $\delta=\phi_k+5w/12$. A further floating search with the main scalar cuts found an approximate lower value $0.01582$ for $Q_c-4\delta^*U\delta$. These searches do not certify either sufficient inequality. The latter expression is a candidate for polynomial certification without a Schur root or determinant subtraction.

The uniform Schur target is $Q_c(Q_c-\mathsf t)\ge\mathsf d$ with $Q_c>0$ (or the stated zero case), on the core data of rays intersecting the surviving budgets outside the proved regions. For the original problem the survivor retains $267/500<x<1$, $V>107/1000$, $\mu_2<15/32$, the original overlap, the pointwise cuts, and either $\sqrt x\,\widehat g<3/4$ or $\mu_2<23/50$. The established high-actual-gauge and new high-direction-gauge exclusions both apply at their stated scopes. Failure of this sufficient Schur test leaves the exact $S(Y)$ and interior stationary margins to check. A positive quartic would also require a separate evaluation of the original $F$. No such counterexample is certified. The remaining three-level positive-spare domain and unrestricted negative support remain open.

Run `.venv/bin/python engine/coherent_bridge/verify_critical_budget_completion_schur.py`. It binds the stationary note, the saturation and scalar cuts, the completion reduction, and the exact budget generator by hash. It checks symbolic cancellation, the snapped mass factorization, and perturbation constants. It compares the block formula to the independent exact filtered form on rational levels and budgets, including completion collisions. Its SHA-256 is `9b94ca35bd1fde3a8a12aff85b22895cee4899fad004e49f69c11d76aab24978`. No commits or tags were created.
