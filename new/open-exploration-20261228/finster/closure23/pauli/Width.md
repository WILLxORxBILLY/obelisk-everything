# 144B · The full traceless-radius threshold

[Report 144](README.md) · [Charts](width.csv) · [Direct expansion](width.py) · [Independent interpolation](second.py) · [Lean](Width.lean)

**Improvement.** For every sixteen-slot array of involution transports in 144, including any Pauli-conjugation orbit with arbitrary probabilities, the conclusion holds throughout
$$
  \tau((X-I)^2)=R^2+(p^2+q^2)/2\ \ge\ 5/2 .
$$
The bound at $\kappa=7/172$ is $L\ge .94$ with equality precisely at D up to unitary. This permits block-center radii below the demicube threshold. A strict saving would have to move to the low side in the actual traceless norm, or break the frame hypothesis. This theorem concerns the common-spectrum frame, allowing all eigenbases of the initial shape and arbitrary spectral splitting consistent with the hypotheses.

Use all notation from Report 144. We strengthen (1) to
$$
 D_{ij}\le F_{ij}\sqrt{g^2+.47 F_{ij}}. \tag{3}
$$
The identical polynomial proof replaces $2/3$ by $.47$ and takes successive $l=5,3,2,3/2,1$ on the intervals with breakpoints $0,1/16,1/8,1/4,1/2,1$. All 40 charts pass both expansion and the independent $13\cdot7\cdot7$ grid reconstruction per chart.

Suppose $R^2<5/2$ and $H\ge0$, since the other cases are settled in 144. Then
$$
 E\le 5.36(p^2+q^2),\qquad
 0\le H\le H_1-(B-5.36)p^2,\quad
 H_1=(A+5.36)q^2-q^4/4 .
$$
Indeed $4+2.24(R^2+1/2)\le10.72$. We have $B>5.36$ and $A+5.36<4.4(B-5.36)$ on $1\le R\le1.582$, by monotonicity of B and the endpoint check on the concave difference. Therefore $q>0$ (otherwise $p=0$ too) and $v=p^2/q^2\le4.4$. The threshold implies $R^2+2.7(R-1)^2\ge2.5$, so $1.4<R<1.582$. There $B-5.36>7$ and $A+5.36<21.1$, giving
$$
 H\le(1-.33v)H_1,\quad v\le100/33 .
$$
Also $q^2<.34$ and $2R^2+2-4.88R\ge-.912$ give $f>7.52$, hence $H<f$.

As before let $u=\sqrt{P_0}/a,t=\sqrt N/b$. Now $(b/a)^2<.051$, hence
$$
 u^2=1-v(b/a)^2(1-t^2)>t^2,\quad u>.91,\quad
 1-u\le .027v(1-t^2).
$$
Relative to $p=0$ the ratio of the unsquared factors in the scalar term of D is at least
$$
 \frac{au-bt}{a-bt}\frac{u-t}{1-t}
 \ge (1-.027\cdot1.3v)(1-.054v)\ge1-.09v
$$
since $a/(a-bt)\le a/2<1.3$. The q term before squaring has ratio at least $u^2\ge1-.051v$. Consequently
$$
 D\ge (1-.09v)^2D_0\ge(1-.33v)D_0>0
$$
when $v<100/33$, and the first lower bound is strictly positive at $v=100/33$ as well.

## Why a single edge cannot take the whole defect

Write $\alpha=p(N+g)$ and $\beta=q(P_0+g)$. In the eigenbasis of X the matrix $\operatorname{adj}X-gX$ has two pairs with deviations $\pm\alpha,\pm\beta$ from their respective block means. Let T be one quarter of the squared difference of the two means. Thus $D=T+(\alpha^2+\beta^2)/2$. The diagonal of a traceless Hermitian involution in that basis lies in the convex hull of the six two-plus two-minus patterns. Indeed the diagonal entries sum to zero and belong to $[-1,1]$, and the slice of that cube has these vertices by varying two free entries oppositely. Selecting both plus signs in one block or one in each gives
$$
 D_{ij}\le \max\{T,(\alpha+\beta)^2/4\}.
$$
We have $T\le a^4 b^2(1-t)^2/4$ by $u\ge t$ and $u\le1$, whereas $\beta^2/2\ge a^4 b^2(1-t^2)u^4/2$ with $u^4>1/2$. Thus $T\le D/2$. Also $\alpha/\beta=\sqrt v\,bt/(au)\le\sqrt v/4$ using $b/a<.91/4$. So with $y=\sqrt v$,
$$
 D_{ij}/D\le \lambda=1/2+y/4,\qquad
 .47\lambda H\le .47(1/2+y/4)(1-.33y^2)H_1 < .28 H_1 .
$$
The last inequality follows by dropping the negative cubic and maximizing the quadratic.

## A common lower matrix

We check
$$
 D_0^2 > H_1^2(g_0^2+.28H_1)
$$
on $R\in[1.4,1.582]$, $0\le t<1$. Divide the difference by $b^4(1-t)^2$. The resulting polynomial of bidegree $(10,8)$ in $(t,R)$ has all 99 coefficients greater than 242 after substitution of their closed interval charts, clearing denominators to these degrees. Both direct expansion and tensor interpolation give the same least coefficient. Since $g\le g_0$, the preceding inequalities give
$$
 D>H\sqrt{g^2+.47\lambda H}.
$$
Choose $H<h<f$ sufficiently close to H that this still holds with h. For any $i\ne j$, if $F_{ij}\ge hD_{ij}/D$ the desired lower bound is already true. Otherwise $F_{ij}<h\lambda$ and (3) yields $D_{ij}\le F_{ij}\sqrt{g^2+.47\lambda h}<D_{ij}$, impossible. Thus $hD_{ij}/D$ is the same symmetric lower matrix as in 144. It has equal row sums h after setting its diagonal to zero. Adding the true diagonal f proves strictness for every probability vector by the diagonal-dominance argument there.

From this directory run the scripts with Python assertions enabled. [Expansion log](width.log) · [Independent replay](second.log) · [Formal dependencies](widthlean.log). The three Lean lemmas cover scalar concentration and attenuation. The matrix and transport arguments are written proofs.
