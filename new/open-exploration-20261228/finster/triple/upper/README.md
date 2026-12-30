# 43 · Beyond the demicube, with no upper radius cutoff

[Sharp caps](../caps/README.md) · [Full lower band](../../boundary/lift/README.md) · [Harmonics](../../support/codes/README.md#3-harmonic-lift-in-every-degree) · [Pairing](../../geometry/README.md#products-in-indefinite-signature) · [Exact coefficients](factors.txt) · [Ledger](upper.csv) · [Integer proof](check.py) · [Interpolation](replay.py) · [Lean](Upper.lean)

## 1. A second unrestricted-orientation interval

At the supplied $\kappa=7/172$ write $L=64(S+\kappa T)/(1+4\kappa)$. On trace-one shapes $(I+\sqrt a H(X))/4$ with **every $a\ge5/2$**, allow arbitrary masses, orientations and dependence. Write $A=\mathbb E_\mu a$. Then
$$
 \boxed{L\ge47/50+2A(A-5/2)/3125.} \tag{1}
$$
The **only** law at $47/50$ is the uniform demicube D up to a common unitary. There is no upper cutoff. For arbitrary traces of mean one use the law normalized and weighted by positive trace squared, and multiply the result by the square of the total weight, as in [Report 41](../rooted/README.md). Equality requires trace one. If L is finite, the determinant lower bound ensures finite total weight and finite A here.

This is a new interval without angular conditions. The preceding [Report 36](../../boundary/lift/README.md) covers all laws on $[2,5/2]$. The two results cannot be joined by partition alone. A common law may straddle $5/2$. Sections 4 and 5 give a constraint on such mixtures and a stability estimate for arbitrary split spectra on the high side.

## 2. Scalar certificate

Use the marks and normalization $i=1-2/a,\ \nu=a\mu/A$ and $l,b,G,J$ of [Report 41](../rooted/README.md). In particular $i,j\in[.2,1)$,
$$
 L-.94=A^2\mathbb E_{\nu^2}(J-G),\qquad G=.2(1+ij)-.27(i+j).
$$
Put $G'=G+(i+j-.4)/2500$. We prove for $-1\le m\le1$
$$
 \boxed{g(m)=(m+b)(m-l)_+\ \ge\
 K(m)=G'+Cm+H(m^2-.2)+Z(m^3-3m/7).} \tag{2}
$$
All three coefficient matrices are rank-one Gram kernels on marks. They are supplied only for this comparison.

For $0\le x\le1/20$ put
$$
 T=1-6x^2-6x,\quad Q=1-6x^2+4x,\quad D=1+6x^2,\quad
 t_i=\sqrt{2/5}\,T/D,\quad q_i=\sqrt{3/5}\,Q/D,\quad i=1-2t_i^2.
$$
Here $2T^2+3Q^2=5D^2$. The ratio $T/D$ decreases strictly and is positive, so the marks run from $1/5$ to $i_*=130969/206045$. Use three functions $c_i,h_i,z_i$ equal to one at x zero, interpolated **linearly in x** through the eight [rational rows](factors.txt) at $x=k/160$ for $1\le k\le8$. Above $i_*$ set all three functions to zero. Define
$$
 C=3c_i c_j/7,\qquad H=25 h_i h_j/32,\qquad Z=25 z_i z_j/32.
$$
If either mark is above $i_*$, $-G'$ exceeds $157/7358750$ by checking $(i_*,.2)$ and monotonicity. Thus (2) is strict. The jump at the endpoint is harmless for integration.

On each closed rectangle remaining put $P=C-3Z/7$, $R=H/5-G'$, so $K(m)=Zm^3+Hm^2+Pm-R$. Four signs suffice:
$$
 -K(l)\ge0,\qquad (1+b)(1-l)-K(1)\ge0,\qquad l+b-K'(l)>0,
$$
$$
 18ZHPR-4H^3 R-H^2P^2+4ZP^3+27Z^2 R^2\ge0. \tag{3}
$$
The last is the negative discriminant of K. Outside $(.2,.2)$ all tests are strict. K then has one real root, which lies above l since $Z>0$ and $K(l)<0$. This proves the entire lower interval. On $[l,1]$ the derivative of the slack is a concave quadratic, positive at l, so the minimum occurs at an endpoint. At the remaining corner $K(m)=(25/32)(m+3/5)^2(m-1/5)$, which gives the lower sign including its double root. The upper argument still applies.

For planes let $m=X\cdot Y$, $d=|X\wedge Y|$. J dominates both $g(m)$ and the average of $g(m\pm d)$ by convexity and the endpoint cost. Taking the first with weight $2/3$ and the second with weight $1/3$ gives
$$
 J\ge K(m)+(H/3+mZ)d^2. \tag{4}
$$
The three nonconstant terms average to nonnegative numbers by [harmonic positivity](../../support/codes/README.md) with radial factors, including the corrected cubic. The price premium is $A^2\cdot2(1-2/A-1/5)/2500$, proving (1). At the target the mean forces the entire law onto the minimum allowed radius and [Report 14](../../support/triples/README.md) identifies D.

## 3. Exact verification

For interval k from 0 to 7, substitute $x=(k+(k+1)u)/(160(1+u))$ and similarly y with variable v. Take T,Q,D homogeneous using the numerator and denominator of x, likewise the primed variables. The denominators are positive. Set $d_0=5DD'$ and $s=6250\cdot224\cdot10^{10}(1+u)(1+v)$. Then $l,b$ have denominator $d_0$, $G'$ has denominator $6250d_0^2$, and C,H,P,Z have denominator s. Multiply the four tests by $sd_0^3,sd_0^2,sd_0^2,s^4d_0^4$, respectively. These bivariate polynomials have bidegrees bounded by 7,5,5,12. The [first verifier](check.log) uses exact FLINT integers. The [second](replay.log) evaluates the four expressions at equispaced rational nodes in the linear interpolation parameters $u/(1+u),v/(1+v)$, solves the Bernstein systems and checks every sign, every zero position and every recorded minimum. Both reject unproved cases.

The 36 rectangles up to exchange give 10,980 nonnegative coefficients, with only three zeros, all constant terms on the initial square. Positive leading edge coefficients include the endpoints at infinity after homogenization. [Lean](lean.log) checks scalar identities and error bounds. It does not formalize the computer algebra, global measure proof or matrix pairing.

## 4. A necessary crossing condition on every balanced law

No assumption on the radii is needed here. Under $\nu$ let $h=\mathbb E i$, $\hat i=\max(i,.2)$, $\hat h=\mathbb E\hat i$. Clamping both marks increases l. At a cosine c where the clamped g is positive we have $c>\hat l\ge.2$. Before clipping the expression is
$$
 c^2+\sqrt{(1-i)(1-j)}c-(i+j)/2,
$$
which can only decrease under this clamp. At all other cosines nonnegativity suffices. Thus J dominates the two angular averages used in (4) at the clamped marks. Subtract the actual mean G to obtain
$$
 \boxed{\frac{L-.94}{A^2}\ge
 \frac{\mathbb E_\nu(i-.2)_+}{1250}
 -(.54-.2(h+\hat h))\mathbb E_\nu(.2-i)_+.} \tag{5}
$$
In particular a balanced strict failure needs $A>2$ by [Report 19](../../support/rank/README.md) and either some $a<2$ or some $a>5/2$ by Report 36. It must have some $a<5/2$ by (1). If there is any mass above $5/2$ it needs a quantitatively sufficient lower tail by (5). All inequalities constrain the **same** law.

## 5. Split spectra throughout the unbounded upper interval

Use trace-four shapes with eigenvalues $1+R\pm p,1-R\pm q$, $R\ge\sqrt{5/2}$. Write $a=R^2,\ e=\max(p,q)$, $A=\mathbb E_\mu a$. With the previous normalization,
$$
 \boxed{L\ \ge\ .94+2A(A-5/2)/3125
 -[13064+1.4(A-1)]\mathbb E_\mu e^2.} \tag{6}
$$
In particular this excludes mixed spectra in an explicit tube above the balanced interval. For example at $A=3$ the sufficient bound is $\mathbb E e^2\le .00096/13066.8$. The constants are conservative. Finite L ensures finite moments by [Report 15](../../support/mixed/README.md). Choose the sign group projections measurably including padded zeros. Write $X=I+R U+E$, $Y=I+R' V+E'$ with traceless group splits of operator norms $e,e'$. Let m and d refer to the projected planes as in (4). In this section put
$$
 s=e+e',\quad w=a-1,\quad u=ww',\quad B=RR',\quad g_X=\sqrt{\det X}.
$$
We have $0\le w-g_X\le5e^2$ by $\sqrt{(1-x)(1-y)}\ge1-x-y$ on the unit square and $(R+1)/(R-1)+(R-1)/(R+1)\le5$. Thus if either mark exceeds $i_*$ the actual cost is at least
$$
 .14g_Xg_Y\ge .14u-.7(w'e^2+w(e')^2).
$$
Since $.14u=.94-aa'G$, this pays (4) with the stated deduction.

On the compact square $5/2\le a,a'\le206045/37538<5.5$ we claim the actual pair price is at least
$$
 .14u+B^2[K(m)+(H/3+mZ)d^2]-3266s^2. \tag{7}
$$
For $s\ge.12$ the loss is at least 47, while the reference bound before losses is at most $(1+B)^2-.86u\le42.25$ by (2) and $g(c)\le g(1)$. Use $s<.12$ below.

### Half sums from two spectral invariants

By the [indefinite product lemma](../../geometry/README.md#products-in-indefinite-signature) the four roots pair into conjugate or same-sign real pairs. Order their half sums as $A_0+D_0,A_0-D_0$, $D_0\ge0$, and write $b_1,b_2$ for the corresponding products, $\bar b=(b_1+b_2)/2$. Then
$$
 u-23s^2\le g_Xg_Y\le\bar b\le u+12s^2,\qquad b_i\le u+24s.
$$
Indeed each product is bounded above by $(w+pq+v)(w'+p'q'+v')$ with $v=(R-1)p+(R+1)q\le4.7e$. Use $pq+v\le4.82e$, $w\le4.5$ and $ee'\le s^2/4$. For the mean the fixed product and the corresponding lower endpoint give $\bar b\le(w+pq)(w'+p'q')+vv'$ as in [Report 25](../../joint/tube/README.md).

Set $A_1=1+Bm$, $T=\tau((XY)^2)/2$. The exact identities and perturbation bounds are
$$
 A_0=\tau(XY),\quad D_0^2=T-A_0^2+\bar b/2,\qquad
 |A_0-A_1|\le2.35sd+s^2/4,
$$
$$
 T\ge A_1^2+B^2d^2-u/2-14Bsd-12s^2.
$$
For the trace use $|\tau(EV)|\le ed$ by compressing V to the two U blocks and cancelling its scalar part in each block. For T use the [same block cancellation](../../joint/tube/README.md#2-paying-for-splitting-using-the-exterior-product) as Report 25. Each split derivative is bounded by $B(2/R+2+4R')ed\le14Bed$ or its swap. Interpolated operator norms are less than four. The six quadratic remainder terms give at most $8(e^2+(e')^2+4ee')\le12s^2$ by Taylor's theorem. The value at zero splitting follows from the two cosines $m\pm d$.

Since $|A_1|\le6.5$, $|A_0^2-A_1^2|\le32sd+4s^2$. It follows that
$$
 D_0^2\ge (Bd)^2-27Bsd-28s^2 .
$$
Whenever $Bd\ge40s$ we have $D_0\ge Bd-19s$ by squaring. This uses no root derivative and covers multiple roots.

### Restoring the wedge term

Take $D=(d-40s/B)_+$. We first show
$$
 C_{\rm pair}\ge .14u+B^2\{g(m+D)+g(m-D)\}/2-66s^2 . \tag{8}
$$
The same assertion holds for $D=0$ in place of this D. Here $C_{\rm pair}$ denotes the actual price. For pair mean moduli $u_1,u_2$, each is the maximum of the absolute half sum and the square root of the pair product. With Q the four-root mean square,
$$
 C_{\rm pair}=Q/2-.36\bar b+.18(u_1-u_2)^2
 =.14\bar b+\tfrac12\sum_j(u_j^2-b_j)+.18(u_1-u_2)^2 .
$$
If $m+D\le l$, the determinant bound suffices. If $m-D<l<m+D$ then $D>0$ and
$$
 A_0+D_0\ge 1+B(m+D)+(40-19-2.4)s\ge1+B(m+D)+18s .
$$
The reference term $1+B(m+D)$ exceeds $\sqrt u\ge1.5$, so the squared gain covers $b_1-u\le24s$. Thus $u_1^2-b_1\ge B^2g(m+D)$. Finally for $m-D\ge l$ use $Q/2\ge T$ and
$$
 B^2D^2\le B^2d^2-14Bsd+49s^2.
$$
For D zero this is a square. Otherwise $BD\le Bd-40s$. The resulting loss is at most $(12+49+.36\cdot12)s^2<66s^2$. This proves (8).

Apply (2) in (8). The gain above K is $(H+3mZ)D^2$ before multiplication by $B^2$. For a negative coefficient use (8) at zero spread. Otherwise use $H+3mZ\le4$ from the factors, and $B^2d^2/3\le B^2D^2+800s^2$ by completing the square. This proves (7) since $66+4\cdot800=3266$.

Finally average (7) and the tail estimate. The combined losses are bounded by $3266\mathbb E s^2+.7\mathbb E(w'e^2+w(e')^2)$, at most $[13064+1.4(A-1)]\mathbb E e^2$. Harmonic positivity applies to the projected planes with the original joint masses, proving (6). No hypothesis relates the orientation to either split. The angular display in [the atlas](../atlas/Third-draw.html) uses the same factors. Values drawn from floating point evaluations only illustrate the integer certificate.
