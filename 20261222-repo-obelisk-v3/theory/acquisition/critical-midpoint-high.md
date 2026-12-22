---
title: Full midpoint quartic certificate at the critical diameter
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/critical-midpoint-orbit.md
  - theory/acquisition/critical-midpoint-shared-budget.md
  - theory/acquisition/critical-midpoint-phase.md
  - engine/coherent_bridge/verify_critical_midpoint_high.py
  - engine/coherent_bridge/verify_critical_midpoint_high.cpp
---

# Full midpoint quartic certificate at the critical diameter

At $\eta=2\sqrt2$, the sufficient quartic satisfies $\mathcal P\le0$ for the entire admissible midpoint family with negative-port levels $(-1,0,1)$ in normalized coordinates. This includes arbitrary complex coherence and every compatible positive-port completion in finite dimension by the exact one-site completion reduction. The new covers treat $g\ge7/10$ and overlap. The prior cover treats $g\le7/10$ and the balanced endpoint is already known. The saved endpoint interval and all earlier special cases remain in scope at their original strength.

## Stable projector and exact energy split

Use $b_-,b,b_+$ for the three negative masses, $a=b_+-b_-$, $V=1-b-a^2$, and $\gamma_i=\bar u_i v_i$. Take the minimum positive masses on the three occupied axes and the common spare mass $r$ at $Y\in[-1,1]$. Let $P_S$ project onto the three occupied axes, and $u_c=P_Su$. Then $u_c\perp v$, $\chi=\|u_c\|^2=1-r$, and
$$
 \chi\ge g^2/V>49/100\qquad(g>7/10).
$$
The first inequality is Cauchy–Schwarz applied to $u_c$ and the centered negative orbit $(G/\sqrt2-aI)v$, of squared norm $V$. Thus the stable projector is
$$
 P_{\rm core}=P_S-vv^*-u_cu_c^*/\chi=dd^*/\chi,
$$
where $d$ is the saved core cross product of $\bar u_c$ and $v$. The equality follows because $d$ is orthogonal to both ports, has squared norm $\chi$, and spans the rank-one complement in $P_S$. It also holds when the extra axis coincides spectrally with a core axis. Distinct axes in a repeated eigenspace are kept orthogonal.

Write $\zeta=(X_9+2I/3)w$. Apply the full resolvent map $\Phi$ to this projector and the other complement of the same completed ports. In the saved identity,
$$
 \begin{split}
 E&=\zeta^*\Phi(P_{\rm core})\zeta+E_{\rm spare}+E_{\rm tail},\\
 E_{\rm tail}&=r^2|\ell_Y|^2 A_{\rm tail}(Y)/A(Y),\
 E_{\rm spare}&=\frac r\chi (J_s,-\chi\ell_Y)^*K_4(J_s,-\chi\ell_Y).
 \end{split}
$$
Here $K_4$ is the full Cauchy kernel including $Y$, $J_{s,i}=\gamma_i U_i/b_i$, $U_i=\bar\gamma_i\ell_i+b_i d_i^{\rm rem}$, and $d_i^{\rm rem}=2c_i/3-m_i$. In this formula $c_i=f(y_i)^*q$, $\ell=K_3(\gamma_i c_i)_i$, $m=K_3(b_i c_i)_i$, and $\ell_Y=K_{Y,S}(\gamma_i c_i)_i$. The spare energy is the image of the second unit complement $(\sqrt{r/\chi}u_c,-\sqrt\chi)$. The decomposition keeps the vectors of the actual completion for each sign. It holds also when $Y$ is an occupied level or a filter node.

The lower bound used near the endpoint follows by writing $J_s=(\chi/3)(\gamma_i c_i)_i+J_\delta$. The off-diagonal term of $K_4$ and the last diagonal term together give
$$
 \frac{\chi^2}{3}|\ell_Y|^2-2\chi\Re(\bar\ell_Y K_{Y,S}J_\delta)
 \ ge\ -3|K_{Y,S}J_\delta|^2
 \ \ge\ -3\|J_\delta\|_{K_3}^2.
$$
The first inequality completes a square and the second uses the Schur complement of the last unit diagonal in $K_4\succeq0$. In particular,
$$
 E_{\rm spare}\ge\frac r\chi\left(\|J_s\|_{K_3}^2-3\|J_\delta\|_{K_3}^2\right).
$$
The checker either uses nonnegativity of $E_{\rm spare}$ or proves the parenthesis exceeds $\chi/100$. The bound applies to all $Y$ at once. It uses the same $u_c$, $r$ and coherence that enter $P_{\rm core}$.

Define the core test for each sign by
$$
 M=2\|R\|^2+E_{\rm core}-8b/243-\kappa D_{\max},
 \qquad \kappa=11/2700.
$$
The exact cleared phase numerators obey
$$
 H_\pm= N(Y) A(Y)\left[M+E_{\rm spare}+E_{\rm tail}+\kappa(D_{\max}-D)\right]_\pm .
$$
Both factors $N,A$ are strictly positive on $[-1,1]$. Here $D_{\max}$ is the saved signed defect bound, and the actual correction is $D_{\max}-D=r(4/9-d_u(Y))\ge0$. In particular the correction and the spare and tail contributions have their original values in the identity. The cover uses only proved lower bounds for them. The bracket version with $\|R\|\ge|q^*R|$ is used as a shortcut where strong enough.

## Desingularization in the high-gauge chart

Write $h=1-g^2=t^2$, and let the normalized variables be
$$
 a=t A_0,\qquad b=t^2 B^2,\qquad
 \omega=t^2 B(X+J K),\qquad K=Z+B/4,\qquad
 r=t^2 R_s,\qquad p=(1+g)^{-1},\qquad J=i\sqrt2.
$$
On $t>0$ and positive masses these coordinates cover the original domain, with $B>0$. In particular $g=1-t^2p$ and $8/(9(1+g))=4/9+4t^2p^2/9$. Put $W=X+JK$. Here $K$ is a scalar phase coordinate and $K_3,K_4$ name the kernel matrices. The shared budget becomes
$$
 \Delta=t^2(1-A_0^2-B^2),\qquad
 C=4b_-b_+\big(1-A_0^2-B^2-VR_s\big)-4|VW+gt B A_0/2|^2=0.
$$
It determines $R_s\ge0$ without division by a small mass. The signed normalized defect is
$$
 D_{\max}/h=4/9+4t^2p^2/9
       -16|W|^2/27-8B^2/27-32 BK/27 .
$$
There is no denominator $D$ or $D_{\max}$ in either cover.

The core projector energy and residual admit stable polynomial signals. For the endpoints $i=-,+$ put $\sigma_-=1$, $\sigma_+=-1$. The residual vector lies in the three filter columns with coefficients $U_i-c_i/6$ at the endpoints and $U_0$ in the middle. Each coefficient has a factor $t$. For the endpoint coefficients divided by $t$, use
$$
 T_i= b_i A_0(2\sigma_i+J)/9
 +t\left[-c_i/6+2b_i B^2/9+
 \sigma_i g B\left(2W/9+c_i\bar W/3\right)+4t^2 B^2|W|^2/9\right].
$$
Set $Q_0=-2\bar W\ell_0+B d_0^{\rm rem}$ and $T_0=t B Q_0$. Hence $\|R\|^2/h=\|T\|_{K_3}^2$. In the saved core signal the two endpoint minors have factor $t^2 B$ and the center amplitude $U_0$ has the same factor. The rescaled signal is
$$
 S'=\left(\overline{W'_-}U_-,\overline{W'_0}Q_0,\overline{W'_+}U_+\right),
$$
where $W'_\pm=t A_0 W-Bg/2\pm W$ and $W'_0=g(1-b)/2+t^3 A_0 B W$. This gives
$$
 E_{\rm core}/h=\|S'\|_{K_3}^2/(b_-b_+\chi).
$$
It is the contraction of the stable projector with the time kernel, after removing the common factor. The spare signal at the middle is also regular, $J_{s,0}=-2t^2 WQ_0$. All remaining endpoint mass denominators are bounded away from zero on the endpoint chart. The exact lower-support theorems handle any zero mass.

With these substitutions the polynomial checked on the endpoint chart is
$$
 P=b_-b_+\chi\left[
 2\|T\|_{K_3}^2-8B^2/243-\kappa D_{\max}/h+R_s/100
 \right]+\|S'\|_{K_3}^2+\frac{11}{24300}C .
$$
On the domain it is $b_-b_+\chi(M+r/100)/h$. When discarding the spare energy the checker instead certifies $P-b_-b_+\chi R_s/100>0$. Polynomial equality is checked directly in the two phase signs against the saved contraction.

The first two coefficients in $t$ have the exact forms
$$
 P_0=\frac{289}{24300}A_0^2+\frac{578}{18225}X^2
     +\frac{1156}{18225}Z^2+\frac{199}{97200}R_s,
 \qquad P_1=-\frac{137}{2025}A_0 BX .
$$
The checker evaluates $P_{\ge2}/t^2$ by polynomial arithmetic, including at $t=0$. It absorbs $tP_1$ into the first two squares using $2|A_0 X|\le A_0^2+X^2$ and $B\le1$. The vanishing leading margin is explicit. For instance on $A_0=X=Z=R_s=0$, the budget gives $B^2=2/3$, independent of $t$. At $t=0,p=1/2$ the coefficient of $t^2$ in $P$ is $263/32400$, giving the exact leading order $-\mathcal P\sim(263/8100)h^2$ along this family. All extra positive terms in the exact phase identity vanish there. The balanced limit itself uses the established equality, since at $h=0$ the normalization has $b=a=\omega=r=0$.

## Coverage and reproducibility

The middle cover works on $7/10\le g\le24/25$. It uses the polynomial budget and full $2\|R\|^2$ with the core energy, keeping a strict margin $M>10^{-5}$. It can use the projected residual in its place on individual boxes. The starting mass and imbalance ranges use $b+a^2\le1-g^2\le51/100$. Midpoint phase reflection $(a,x)\mapsto(-a,-x)$ makes it enough to use $a\ge0$, with both signs of the imaginary coherence.

The endpoint cover works on $0\le t\le9/32$. On this chart $A_0^2+B^2\le1$, $V\ge1-t^2$ and $b_-b_+\le1/4$. From $C=0$ and $R_s\ge0$,
$$
 |X|\le \frac{t/4+1/2}{1-t^2}<5/8,
 \qquad |K|\le \frac1{2\sqrt2(1-t^2)}.
$$
Thus the initial interval box $[0,9/32]\times[0,1]^2\times[-5/8,5/8]\times[-7/8,5/8]$ contains the normalized domain in $(t,A_0,B,X,Z)$ after the same reflection. Every leaf is rejected only on a necessary constraint, or certified by the lower bound for $P$ combined with the spare-energy test, or by $P-b_-b_+\chi R_s/100>0$. At $t>0$ the factored test with positive higher-order coefficient is strict even when the leading squares vanish. The two covers overlap since $(9/32)^2>1-(24/25)^2$.

Both covers keep $L=0$, zero spare mass, completion collisions, and $Y=\pm1$. No division uses $L$, $r$, a level gap, or a defect. The phase product is nonnegative because both signed numerators are nonnegative with the same positive denominators. The result uses the exact maximum over the location of the spare mass and applies also when it is distributed across several levels in the original finite symbol.

Run from the repository root with Python FLINT and the usual exact checker dependencies installed. Compile in IEEE binary64 round-to-nearest mode with contraction disabled.

```sh
python engine/coherent_bridge/verify_critical_midpoint_high.py
python engine/coherent_bridge/verify_critical_midpoint_high.py --emit > /tmp/critical_midpoint_jet.inc
clang++ -std=c++17 -O3 -ffp-contract=off -I /tmp engine/coherent_bridge/verify_critical_midpoint_high.cpp -o /tmp/critical-midpoint-high
/tmp/critical-midpoint-high
```

The generator computes coefficients with rational arithmetic. Every interval operation enlarges its rounded endpoints by one adjacent binary64 value. Bisection uses closed children, and failure to certify any leaf aborts the run. The computation does not rely on an existential exclusion radius. The claim is restricted to the midpoint stratum at the critical diameter.
