---
title: Signed scalar cuts and a uniform high-gauge interval for the critical quartic
status: conditional-result
layer: acquisition
sources:
  - reviews/20261124-critical-uniform-cuts-audit.md
  - theory/acquisition/critical-three-budget.md
  - theory/acquisition/critical-witness-remainder.md
  - engine/coherent_bridge/verify_critical_signed_scalar.py
---

# Signed scalar cuts and a uniform high-gauge interval for the critical quartic

At $\eta=2\sqrt2$, with the critical gauge and $1/2\le s\le2/3$, the independent audit's two cuts and scalar bound replay successfully. Signed defect estimates give the following further certificates, uniform in the negative support, masses, complex coherences, dimension, and positive completion:

| Condition | Margin $\mathcal M=-\mathcal P$ |
|---|---:|
| $\chi\le53/100$ | $>1/2500$ |
| $\chi\le267/500$ | $>1/5000$ |
| $\mu_2\ge15/32$ | $>1/15000$ |
| $\mu_2\ge23/50$ and $g\ge3/4$ | $>1/10000$ |
| $1-g^2\le10^{-22}$ | $\ge (32/675)D$ |

The last row is an explicit interval for arbitrary spacings near the equality configuration. It includes the zero-spare boundary and all its compatible completions. The standing midpoint and other spacing certificates retain their original scopes. The full arbitrary-spacing three-negative-level problem remains open.

## Audit bindings and scalar bound

[The attached audit](../../reviews/20261124-critical-uniform-cuts-audit.md) is preserved byte-for-byte, SHA-256 `38c894d74b062570fc201f7a936089cf5a93804ebe029c3e65c88f90b9f254a1`. The [attached runner](../../reviews/critical-uniform-cuts/verify_uniform_cuts.py) is also byte-identical, SHA-256 `7e43d69cfb4af7feba26fbe5e2a7219453bf4cf2a4b64642db5e8e53aae8b0b3`. It calls a companion `check_feature_witness.py`, which was missing from the attachment. The [reconstructed companion](../../reviews/critical-uniform-cuts/check_feature_witness.py) replays the supporting polynomial and exact root counts from the audit, and checks the loaded reference module's digest. It is distinct from the audit's original companion and the earlier Perplexity script.

The checker verified all three Git blobs listed in §6 of the audit at `a2321fc9b2202ff3b21fa2a3f172cd71cd48687c`, including SHA-256 `98935ffff302d5a1ef01034cde56850b8091b5bc12c07ff9c503a87500766486` for the reference completion module. The budget note is absent at that pin. The subsequent budget reduction used for the surviving tests is bound separately to `critical-three-budget-7f4e82d46021`.

For completeness, with $\kappa=11/2700$, $\delta=2/3-s$ and $\mu_2=q^*B^2q$, put
$$
 A=(1+\chi)\mu_2-(\chi+2/3)s+2/9 .
$$
Weighted covariance gives $\|C_{\rm cross}q\|^2\le\chi(s-\mu_2)$ and hence $-q^*R\ge A$. The audit gives the joint scalar lower bound
$$
 \mathcal M\ge2[A]_+^2-4\delta/27
       -\kappa\left[4s/3+\tfrac43\sqrt{\chi(4s/3-4/9)}\right].
$$
The positive part is required. As $\mu_2\le s$ the lower bound decreases in $\chi$ and increases in $\mu_2$. The attached runner with the reconstructed companion reproduced the stated strict margins $1/1000$ for $\chi\le1/2$ and $1/10000$ for $\mu_2\ge19/40$, on 512 boxes each. Its lowest lower endpoints were $0.0012770078687\ldots$ and $0.0001781121399\ldots$. The new checker independently replays the same support inequality and covers with Arb. At the balanced endpoint equality symbol the coarse lower bound is $-44/6075$, whereas actual $D$ and $\mathcal M$ are zero.

## Signed defect and improved scalar cuts

Write $J=i\sqrt2$, $z=y^2$, $Q=9-4z+4z^2$, $L(y)=4/9-d_u(y)\ge0$ and
$$
 \sigma_0(y)=\frac{1-z}{Q}\left(\frac{32y^3}{9}-\frac83J\right).
$$
The signed cross coefficient $2h(y)$ of the audit is $8y/9+\sigma_0(y)$, with $h(y)$ here denoting the audit's off-diagonal defect weight. If $a_i=|\gamma_i|^2/b_i$ on the occupied negative levels and $r=1-\chi$, the actual one-axis defect is exactly
$$
 D=\tfrac43s-\tfrac89g+\Re\sum_i\sigma_0(y_i)\gamma_i
       -\sum_i a_i L(y_i)-r L(Y).
$$
This is the audit's signed defect maximum with its exact correction $rL(Y)$ retained. The negative budget-normalization term $-\sum_i a_i L(y_i)$ is also retained. The equality configuration has $s=2/3$, $g=1$, and all the remaining terms vanish. Positivity of the scalar upper bound on the cost is unnecessary when using this exact identity.

Let $d$ be the [orthogonal reference direction](critical-two-residual-directions.md#exact-resolution-of-the-zero-variance-case) of norm $1/2$, and let $a_d=\Re(d^*Bq)$. Its pointwise integrand is
$$
 w_d(y)=\frac{(1-z)(2+2z)}{(1+2z)Q}.
$$
The exact polynomial identities give $w_d(y)\ge 2/3-|c(y)|^2$ and $|\sigma_0(y)|^2\le(81/100)w_d(y)$ on the whole interval. The first difference is $(1-z)(2z+16z^2)/(3(1+2z)Q)$. For the second, clear positive denominators and cancel the common $(1-z)$, retaining equality at $z=1$. The remaining polynomial is $(81/100)81(1+z)Q-64(8z^3+9)(1-z)(1+2z)$. Its endpoint values are positive and its exact interval root count is zero. Thus
$$
 a_d\ge\delta,\qquad
 \mu_2\ge s^2+4a_d^2,\qquad
 D\le D_s:=\tfrac43s-\tfrac89g+\tfrac9{10}\sqrt{\chi a_d}.
$$
The moment estimate uses $d\perp q$, and the defect bound is weighted Cauchy–Schwarz on the same coherence. In particular a sharper sufficient test, with the exact remaining terms still available, is
$$
 \mathcal M\ge
  2[A]_+^2-4\delta/27-\kappa D_s
   +2\|R-(q^*R)q\|^2+E+\kappa(D_s-D).
$$
The covariance, signed defect and residual all refer to one symbol. The checker uses the scalar portion for the improved cuts.

For the $53/100$ budget cut, first bound $\chi$ by $53/100$ in the scalar expression with actual $\mu_2\le s$, and drop the nonnegative gauge gain. Then insert the joint lower bound
$$
 \mu_2\ge\max\{(427s/1000+9/25)^2, s^2+4a_d^2\}.
$$
The first term is the audit's supporting-vector bound. Use $a_d=\delta+u$, with $0\le u\le1/4$ since $a_d\le\sqrt{\mu_2-s^2}/2\le1/4$. Rational bisection and 96-bit Arb enclosures certify each of 1,762 terminal boxes in $(s,u)$ with the asserted strict margin. The same expression also covers $\chi\le267/500$ with margin greater than $1/5000$, on $15{,}378$ terminal boxes at depth $17$. That fraction is the largest multiple of $1/1000$ for which this estimate closes.

For the moment cuts use $\chi\le1$ and $a_d\le\sqrt{\mu_2-s^2}/2$. The resulting lower bound is
$$
 2(2\mu_2-5s/3+2/9)^2-4\delta/27
 -\kappa\left[\tfrac43s-\tfrac89g+\tfrac9{10\sqrt2}(\mu_2-s^2)^{1/4}\right].
$$
At $\mu_2\ge23/50$ the signed projection bracket is at least $2(23/50)-8/9>0$. Use $(\mu_2-s^2)^{3/4}>1/25$ and $9/(10\sqrt2)<2/3$. The derivative of the defect cap in $\mu_2$ is at most $25/6$, and its derivative in $s$ is at least $-38/9$. Thus the displayed lower bound is increasing in $\mu_2$ and decreasing in $s$ at fixed $g$. Checking at $s=2/3$ and the two specified lower thresholds suffices. Rational upper bounds on the fourth-root term there are respectively $63/250$ and $9/40$. The checker verifies the exact margins.

## Explicit high-gauge interval for arbitrary spacings

Put $H_*=1-g^2$. Both port measures obey $\sum_i a_i^{\rm full}y_i^2\ge g^2$ and $\sum_i b_i y_i^2\ge g^2$ by Cauchy–Schwarz for the actual unit ports. Here $a_i^{\rm full}$ includes all positive mass. Since $|\sigma_0(y)|\le1-y^2$, the signed defect identity, or the same identity with all positive levels left uncollapsed, gives $D\le(8/9)(1-g)+H_*<2H_*$ for $H_*>0$. Indeed the error in the cross term is at most $\sum (1-y_i^2)|\gamma_i|\le H_*$. The estimate uses the actual normalized gauge, and $g=1$ gives $D=0$.

Use the $(L,R)$ positive matrix measure of the [uniform small-defect expansion](critical-witness-remainder.md#uniform-sign-at-small-defect), with total matrix mass $I$, endpoint reference $M_0$, and $d_*=\sqrt D$. Snap the three bins cut at $\pm1/2$ in normalized coordinates to $-1,0,1$. The bounds $\operatorname{Tr}W\le1$ and $Q\le9$ give $\lambda_{\min}W\ge (32/729)y^2(1-y^2)$. In the outer bins this is at least $(1-|y|)/96$, and in the middle at least $y^2/32$. Thus the summed first displacement moment on the outer bins is at most $96D$, and the middle second moment at most $32D$, with respect to $\operatorname{Tr}M$. The middle trace mass is at most $8H_*/3$ by total port concentration. The full first displacement moment $L_{\rm disp}$ is therefore at most $148\sqrt{H_*}d_*$.

The snapped endpoints have total wrong diagonal mass at most $650D$ using the normalized Lipschitz bound $6$ for $W$ and its endpoint eigenvalue $8/9$. Their off-diagonal absolute masses sum to at most $37d_*$. At the middle, $W(0)=(4/9)P_\perp$ with $P_\perp$ the projection off $e_c=(\omega,1)/\sqrt2$ and $\omega=(1+2J)/3$. The difference $W(0)-W(y)$ has norm at most $6|y|$. Use $W(y)^2\preceq W(y)$ and the squared triangle inequality to bound the middle perpendicular mass by $(81/16)(2+72\cdot32)D<11700D$. Consequently the collapsed middle effect has form $2t e_c e_c^*+E_c$, with
$$
 \|E_c\|\le11700D+\sqrt{(8H_*/3)11700D}\le16900\sqrt{H_*}d_*.
$$
The middle off-diagonal contribution and the unit total matrix mass yield $t\le37d_*+\|E_c\|$. With $1-g^2\le10^{-22}$ this is at most $38d_*$. If $k_-,k_+$ are the snapped endpoint off-diagonals, set $z_0=\Re(k_--k_+)/2$. Use the tangent $V_t$ from the saved expansion with this $t,z_0$. It has total variation at most $5t+2|z_0|\le230d_*$. The gauge implies $|\Im(k_--k_+)|\le L_{\rm disp}$. Total matrix mass then bounds each endpoint off-diagonal error from the tangent by $(\|E_c\|+L_{\rm disp})/2$. Its diagonal error is at most $\|E_c\|+650D$. The sum of the collapsed residual operator norms is at most $4\|E_c\|+1300D+L_{\rm disp}<70000\sqrt{H_*}d_*$.

To control the unsnapped path expansion, charge a displacement term in a multilinear slot by $4 L_{\rm disp}$. In the scalar path weight from the saved expansion each variable touches at most two factors. A normalized kernel derivative in one variable has modulus at most $2$, its mixed derivative in its two distinct variables is at most $4$, and a normalized overlap derivative has modulus at most $2$. Differentiating any subset of distinct variables therefore has modulus at most $4^{\text{number of variables}}$. The slot charge follows by the fundamental theorem of calculus, also for simultaneous displacement slots. As a result $M-M_0-V_t$ has a valid path bound $71000\sqrt{H_*}d_*$ and the total perturbation has bound $231d_*$. The exact first variation is $-D/9$ and the tangent quadratic term is $-20t^2/243$. With the reference operator-norm mass two, replacing the quadratic arguments by the tangent costs at most $26(231+230)71000\sqrt{H_*}D$. The terms of degrees three and four cost at most $(25/3)(231d_*)^3+(231d_*)^4$. Using $D\le2H_*$, these errors together are bounded above by $2\cdot10^9\sqrt{H_*}D\le D/18$. Hence $F\le-D/18$ throughout the stated interval. The established two-sided transfer gives $\mathcal M\ge(1/18-2\kappa)D=(32/675)D$, including equality at $D=0$. This argument applies before one-axis maximization and therefore treats every compatible completion.

## Surviving implication and replay

Keep the admissible ordered triple, positive masses, the critical gauge and overlap, and $V>107/1000$. Outside the prior certificates and the new regions above the remaining domain has $\chi>267/500$, $\mu_2<15/32$, $1-g^2>10^{-22}$, and either $g<3/4$ or $\mu_2<23/50$. The other pointwise scalar and exact residual certificates still apply on their original sets. On this complement the exact zero-spare test remains $C(1)\ge0$. For the interior use the [budget sextic](critical-three-budget.md) with the signed defect above on the actual feature curve, retaining all feasible stationary roots and all regular and singular coherence fibers. In a normalized direction $\widehat\gamma$ its odd defect coefficient is $-8\widehat g/9+\Re\sum_i\sigma_0(y_i)\widehat\gamma_i$, and the remaining budget-dependent diagonal correction is $-\chi\sum_i |\widehat\gamma_i|^2 L(y_i)/b_i-(1-\chi)L(Y)$. These quantities come from the same symbol as the full residual and complementary energy. The prior feasible interior-loss example continues to preclude an endpoint-minimum reduction. No positive admissible quartic was certified.

Run `python engine/coherent_bridge/verify_critical_signed_scalar.py --bindings` with Python FLINT and SymPy. To replay the attached script with the reconstructed companion, copy the two scripts under `reviews/critical-uniform-cuts/` to a temporary directory and run its `verify_uniform_cuts.py` from the repository root with SymPy and mpmath installed, using the repository Python environment. The temporary directory receives the JSON receipts.
