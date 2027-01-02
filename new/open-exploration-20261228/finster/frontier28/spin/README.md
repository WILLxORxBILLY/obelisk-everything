# 186 · Splitting at every relative orientation, including double contacts

[Angular theorem and directed certificate](Angular.md) · [Trace transfer 183](../trace/README.md) · [Pencil inequality 52](../../hinge/split/README.md) · [Product blocks 16](../../support/codes/README.md) · [Checks](verify.sh)

## Result

At $\kappa=7/172$ use the positive-trace-square law of trace-four shapes of 52 §1. For a shape write
$$
 X=I+RU+Z,\qquad 1.4\le R\le1.6,\qquad
 \operatorname{spec}(Z_+)=\{\pm p_X\},\qquad
 \operatorname{spec}(Z_-)=\{\pm n_X\}.
$$
Here U is any traceless Hermitian involution, and Z is block diagonal in its two sign spaces. Require
$$
 2\le r^2=1+\sqrt{\det X}\le5/2,\qquad
 0\le n_X\le p_X/250,\qquad E[Z\mid U,R,p_X,n_X]=0 .
$$
**For $p_X\le10^{-7}$,**
$$
 S+(7/172)T\ \ge\ 47/2752 ,
$$
**with equality exactly W or D up to one common unitary**. There is no angular test, shared chart, finite support, independence between spectral sizes and orientation, or reversal assumption on U. The split limit is conservative. Section 5 permits larger, pair-dependent sizes. The internal mean restriction is real. For instance a deterministic nonzero split at a lone spectral label fails it.

The key is to couple the actual spectral calculation to a weaker angular theorem. At separated contacts we factor the characteristic polynomial into **whole quadratics**, even at repeated roots of either. When the two quadratic factors approach each other, compression of a Hermitian pencil recovers the first-order opening. Controlling only the second trace loses this term.

## 1. Conditional target

Take iid draws with second shape $Y=I+TV+W$, effective radius t. In the pair proof condition on both entire labels (involution, raw radius and two split sizes), so that the internal matrices are independent and centered. Write $p=\max(p_X,p_Y)$, $g=(r^2-1)(t^2-1)$ and $\tau=\operatorname{tr}/4$. Let $m=\tau(UV)$ and d the wedge norm in the [plane representation](../../structure/planes/README.md). Use $a,q,h,k,j_s,J_*,G$ from [186A](Angular.md), so $q=\sqrt g/(rt)$ and $1+rtm=\sqrt g+rt a$. For the four root moduli of XY let Q and M be their mean square and mean. Write $C=.86Q-.72M^2$. We prove
$$
 \boxed{E C\ge .14g+r^2t^2 J_* .} \tag{1}
$$
For $a\le-h$ use the determinant floor. For $a\ge h,\ h\le.01$ use 183 (1), which pays at least $r^2t^2[a(2q+a)+.99d^2]$ over that floor, strictly more if $p>0$. Both arguments allow $p\le.1$.

For the other cases put $X_0=I+rU,\ Y_0=I+tV$. Some reusable estimates, valid for $p\le.001$, are
$$
 0\le R-r\le.05p^2,\quad
 X^{-1}=X_0^{-1}-X_0^{-2}Z+E_X,\qquad
 \|E_X\|\le.4p^2,\qquad\|X^{-1}-X_0^{-1}\|\le.19p .
$$
Use 183 §3, $R^2-r^2\le.24(p_X^2+n_X^2)/2$. On the blocks the inverse linear coefficients cost at most $1/2.4^2$ and $.004/.4^2$ times p respectively. The scalar second-order remainder including the radius displacement costs at most $.05/.4^2+1.001^2/2.4^3+.005^2/(.4^2\cdot .399)$ times $p^2$. Use the same estimates at Y.

## 2. Separated factors, without root derivatives

Suppose $d>0,\ p\le d/200$. Define
$$
 u_\pm=1+rt(m\pm d),\qquad P_\pm(z)=z^2-2u_\pm z+g .
$$
By 16 these are the characteristic polynomials of the two reducing blocks of $X_0Y_0$. Include scalar endpoints by the two-plane decomposition with multiplicities. Let $L_\pm$ be their linear variations under $ZY_0+X_0 W$, compressed to the respective blocks. They are real since they differentiate products of Hermitian compressions. Their means vanish. Each linear coefficient is at most $10.4p$ in absolute value by the two-dimensional trace bound. Each constant coefficient is at most $4p$ by differentiating the two determinants, bounded by $g\cdot4p/2.4$ using $n_X,n_Y\le.004p$.

Write
$$
 \det(zI-XY)=P_+P_-+L_+P_-+L_-P_++D .
$$
The differential is blockwise by multilinearity, including at multiple roots. In descending orders 3 through 0 the absolute coefficients of D are at most
$$
 (10,350,100,0)p^2 .
$$
Indeed $\|X_0Y_0\|\le7$, the first variation costs $5.2p$, the remaining product perturbation costs at most $2p^2$ by expansion, and the total at most $5.3p$. Use the trace and the six principal minors of size two, with $6(2\cdot7\cdot2+5.3^2)<350$. For degree one use $-g^2\operatorname{tr}(Y^{-1}X^{-1})$, whose remainder costs at most $4\cdot2.25^2(2\cdot2.5\cdot.4+.19^2)p^2$. The determinant stays exactly $g^2$ and its first split variation vanishes, since both split blocks are traceless.

For $D'=\sum_{j=0}^3 b_j z^j$ solve $A_+P_-+A_-P_+=D'$ with A affine. The plus solution has coefficients
$$
 [z] A_+=\frac{b_2+2u_+ b_3-b_0/g}{4rtd},\qquad
 [1] A_+=\frac{b_1-g b_3+2u_+ b_0/g}{4rtd} .
$$
Interchange signs and negate the denominator for the other solution. Denote this linear map by $\mathcal R$. On the max-coefficient ball of radius $12p$ in pairs of affine polynomials use
$$
 (Q_+,Q_-)\longmapsto (L_+,L_-)+\mathcal R(D-Q_+Q_-) .
$$
The input of $\mathcal R$ has coefficient bounds $(10,494,388,144)p^2$. Since $1\le g\le2.25$, $|2u_\pm|\le7$, $4rt\ge8$, its output costs at most $200p^2/d\le p$. Differences of products cost at most $(0,24,48,24)p$ times the distance, giving a Lipschitz constant at most $27p/d<1$. Thus there are real factors $P_\pm+Q_\pm$ with exact product, $\|Q_\pm\|\le12p$, $\|E Q_\pm\|\le200p^2/d$. Here expectation of the linear term was taken **after** factorization. Iteration gives measurable coefficients.

Let $b_\pm=g+Q_\pm(0)>0$ be the root products, $A_\pm$ the two mean root moduli and $B_\pm=\max(u_\pm,\sqrt g)$. By the triangle inequality and AM–GM,
$$
 A_\pm\ge u_\pm-[z]Q_\pm/2,\qquad A_\pm\ge\sqrt{b_\pm}.
$$
Taylor's bound for the square root on $[.988,\infty)$ costs at most $.13$ times the squared displacement. Thus $E A_\pm\ge B_\pm-120p^2/d$. Also $b_+ b_-=g^2$ implies $b_++b_--2g\le144p^2$. With
$$
 F(x,y)=.5(x^2+y^2)+.18(x-y)^2,\qquad
 C= F(A_+,A_-)-.43(b_++b_-) ,
$$
take the tangent of F at B. Both slopes are positive ($1.36-.36\cdot3.5>0$), with sum at most 7. As $F(B_+,B_-)-g=r^2t^2j_d$, we obtain
$$
 E C\ \ge\ .14g+r^2t^2 j_d-1000p^2/d .\tag{2}
$$
The argument remains valid through every collision within either factor, real or complex.

For $-h<a<h$ and $d\ge.0005$, $j_d-j_h\ge.0005d$ by differentiation in s. For $a\ge h,\ h>.01$, that derivative is at least $.5s$ on $[h,d]$ even across the junction, so $j_d-j_h\ge(1-k^2)d^2/4$. Both reserves in (2) more than pay the error for $p\le10^{-7}$.

## 3. The collision of the two factors

It remains to handle $-h<a<h$, $0<d\le.0005$. Set $u=u_+$, $\eta=u/(t^2-1)$, $c=1+\eta$. Take the positive pencil in 52 §2 at u. Its balanced version is
$$
 K_0=X_0-uY_0^{-1}=cI+rU-\eta t V,\qquad
 w_\pm^2=c^2-\frac{2u u_\pm-u^2-g}{t^2-1}.
$$
The descending eigenvalues are $c+w_-, c+w_+, c-w_+, c-w_-$ by the two reducing blocks. Denote them by $\mu_i$. In particular
$$
 \mu_2\mu_3=(u^2-g)/(t^2-1),\qquad \mu_3\ge0.
$$
Here $1\le u=\sqrt g+rt(a+d)\le1.5025$, $.816<\eta<1.23$, $w_\pm>1.81$, $3.62<\mu_2<4.5$, $\mu_3<.01$, $\mu_4\ge-5d$. Indeed $u^2-g\le(3.003)5d$ and $2u(u_+-u_-)\le15.025d$. These imply the w bounds by difference of squares.

For $K=X-uY^{-1}=K_0+\Delta$, the inverse estimates give $\|\Delta\|\le1.4p$ and $\|E\Delta\|\le2p^2$. Write $\lambda_i$ for its descending eigenvalues. For every unit vector e in the low two-space,
$$
 \lambda_3\ge e^*Ke-p^2 .
$$
Use the three-space spanned by e and the nominal high two-space. On it subtract the proposed lower bound. The high block is at least $3I$, the off-diagonal norm at most $1.4p$, and the scalar Schur complement is nonnegative. Taking a nominal third vector gives $E\lambda_3\ge\mu_3-3p^2$.

The two minimal absolute sign eigenvalues of Y have product at least $(t^2-1)(1-p)$, by $T\ge t$, $1/(1+t)+.004/(t-1)<1$. Also $\lambda_2\ge\mu_2-1.4p$. The positive charge in 52 (1) gives, writing $J=(E C-.14g)/(r^2t^2)$,
$$
 J\ge (1-3p)\big[q(a+d)+.5(a+d)^2\big]-4p^2 .
$$
This pays $j_h$ when $d\ge40000p^2$. Indeed the first-order reserve is at least $.0005d$, and the three losses are at most $.72d^2+4pd+4p^2$, less than that reserve.

**Smaller d requires a different vector.** Exchange labels so $p_X=p$. In the low two-space the compression of the U-positive projector is at least $.05I$. In the two balanced blocks the U expectations on the low vectors are
$$
 -(r-\eta t(m\pm d))/w_\pm
$$
by spectral projection. Since $m\pm d\ge-.001$, each exceeds $-.9$, and the cross term vanishes. Thus projection from the low plane onto the U-positive plane is onto. Given Z, choose e whose positive projection lies on a positive p eigenline of $Z_+$. The squared length there is at least .05. Therefore $e^*Ze\ge.046p$. Conditional on Z the partner still has mean zero. Applying the compression bound again yields
$$
 E\lambda_3\ge .046p-5d-3p^2>.025p
$$
when $d<40000p^2\le.004p$. The inequality holds by maximizing over the low space, or by measurable eigenvector choice. As $\lambda_2>3.6$, (52) gives $J>.006p$ while $j_h\le1.21d\le.00484p$. This closes the entire two-contact gap without a separation assumption.

## 4. Return to one law

On the shape law $\mu$, set $A=E r^2$ and let $\nu$ be the law of the plane and its mark under density $r^2/A$. Since $.14g+r^2t^2G=.94$, (1) and 186A imply
$$
 L-.94=E_{\mu^2}C-.94\ \ge\ A^2 E_{\nu^2}(J_*-G)\ \ge\ 0 .
$$
Equality in the second step requires W or D. Each projected atom interacts with itself with positive probability under iid sampling. That interaction lies in the strict part of 183 whenever either split is nonzero, forcing zero splitting almost surely. The effective radius then equals the raw one and the tilt is constant. Both listed laws attain the value. For physical mean trace one, the positive trace second moment is at least one, and its square multiplies the lower bound. Equality requires constant trace one. At finite price the positive second moment must already be finite, since on this band $C\ge.14g\ge.14$ on every positive pair. As usual the shape hypotheses are imposed on the tilted law when this moment is finite and the spectral support condition on positive-trace draws in all cases.

## 5. A quantitative test beyond the uniform cutoff

Allow $p_X\le.1$ with the same conditional hypothesis. For each label pair form the maximum of the following available lower bounds on J, then subtract $J_*$. Call the result R.
* Zero and the hinge from 183 (1) divided by $r^2t^2$ after removing the floor, on every pair.
* $j_d-1000p^2/(d r^2t^2)$ if $d>0,\ p\le\min(.001,d/200)$.
* $j_h$ on the middle piece with $p\le10^{-7}$ and $d\le.0005$.

Then $L-.94\ge A^2 E_{\nu^2} R$. A strict defeat must have negative average R. A nonnegative average suffices for the same equality classification by the preceding argument. This is a test on actual joint labels, not separate angle and radius marginals. For n supplied exact sites, direct checking needs quadratic pair arithmetic and constant extra accumulators once labels are grouped. No conditional means or spectral data are acquired by this test. The contact proof uses conditional centering twice, in §2 for both first variations and in §3 after selecting the internal eigenline. Those steps remain unavailable on arbitrary polarized split supports.
