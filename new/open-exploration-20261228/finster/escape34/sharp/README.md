# 234 · Sharp angular threshold, unavoidable positive interactions and rigidity of the common response

[Product roots 19](../../support/rank/README.md) · [Cap distribution 26](../../joint/cutoff/README.md) · [Compact units 72](../../consistency/charge/README.md) · [Inverse row test 223](../../exterior33/response/README.md) · [Twenty rows 227](../../exterior33/extend/README.md) · [Mass test 230](../spectrum/README.md) · [Direct proof reader](check.py) · [Independent reader](replay.py)

The following bounds are simultaneous in all spectra, orientations and masses. The price always uses the moduli of the four actual product roots, with multiplicities. On compact shapes put $h_z=K(z,z)$, $k(z,w)=K(z,w)/\sqrt{h_z h_w}$ as in 223.

* A sharp pair inequality in **one real inner product** gives a population exclusion for arbitrary splitting, including interleaving and singularities.
* A set of sites with $K\le0$ on every distinct pair has at most **1,027** members. Every iid population has $\Pr(k>0)\ge1/1027$ and $\Pr(k>1/250000)\ge1/1199$. Diagonals count.
* Consider the n-site optimization of 223 on the support of a global nonpositive minimizer. Among minimizers at that order prefer the highest collision probability. Either some such table needs **strictly more** compensating mass than the sharp one-row bound in 230, or the entire minimizing law, after identifying identical rows on its support, is uniform with a single off-diagonal price on at most 1,027 classes. The exception includes W and D. Twenty equal-angle-price rows from 227 attain the partial bound but fail closure.

The count is a proved upper bound. Its optimal value is unknown. The unrestricted sign is still open.

## 1. A pair comparison sharp at the boundary of the cheap interactions

Rescale each nonzero admissible compact matrix until the two sign groups have means $1+t$ and $t-1$, with $0\le t\le1$. Precisely, for compact z divide by $r=\tau|z|$, $\tau=\operatorname{tr}/4$, so $1/2\le r\le1$. Write
$$
 X=z/r=t I+v,\quad \operatorname{spec}X=(1+t\pm p,t-1\pm q),\quad
 p\le1+t,\quad q\le1-t,\quad p,q\ge0,\quad
 |v|^2=1+x,\quad x=(p^2+q^2)/2\in[0,2].
$$
Use $\langle v,v'\rangle=\tau(vv')=w$, $s=tt'$, and denote the rescaled excess $K(z,z')/(r^2 r'^2)$ by E. Define
$$
 u=\frac1{1+\sqrt{47/7}},\qquad b=1-2u,\qquad
 D(s)=.03+(.8+.11/u)s .
$$
Then for every pair
$$
 \boxed{ E\ge D(s)(w-b),\qquad b=0.443082142639\ldots. }\tag{1}
$$
In particular nonpositive excess requires $w\le b$. This threshold cannot be reduced. In any Clifford star take $p=q=p'=q'=0,\ t=t'=\sqrt u$ and two unit directions of dot product b. By [16](../../support/codes/README.md) there are two copies of the quadratic with root mean $s+b=1-u$ and product $(1-u)^2$. All moduli are $1-u$. Thus $.14(1-u)^2=.94u^2$ gives exact equality.

For the proof let M,Q be the first and second raw moments of the four root moduli in these new units. We have $M\ge s+w$, and $\sqrt{\det X}\le1-t^2$. By the four-root inequality of 19, $4M^2\le3Q+\sqrt{\det X\det X'}$. Since $(1-t^2)(1-t'^2)\le(1-s)^2$, interpolation with $Q\ge M^2$ gives, for every $.14\le A\le32/75$,
$$
 E\ge AM^2-(A-.14)(1-s)^2-.94s^2 .
$$
Complete the square in M. It suffices to prove
$$
 B_A=D(s)(s+b)-D(s)^2/(4A)-(A-.14)(1-s)^2-.94s^2\ge0 .
$$
On $[0,.18]$ use $.14$ and on $[.35,.89]$ use $32/75$. The quadratics are strictly positive. On $[.18,.35]$ take $A=D(s)/(2(1-s))$, which is within the limits by monotonicity. Then
$$
 B_A=(.8+.22/u)(s-u)^2 .
$$
In particular equality in (1) requires $s=u$, $M=s+w=1-u$ and determinant equality, hence $t=t'=\sqrt u$ and both spectra balanced. Conversely these conditions, including $w=b$, and equal moduli suffice.

**Rank-sensitive last slice.** For $.89\le s\le1$ and $M\le1$, the quadratic in M with $A=32/75$ after subtraction of the linear term decreases through 1 since $D>2A$. At 1 it is positive. For $M\ge1$ the determinant relaxation alone can fail. Use the third elementary symmetric function of the moduli. Exterior-power triangularization, phase alignment of the diagonal, and Hilbert–Schmidt Cauchy as in 72 give
$$
 e_3\le\sqrt{e_3(X^2)e_3(X'^2)}
 \le16(1-t^2)(1-t'^2)\le16(1-s^2)^2 .
$$
Indeed $e_3(X^2)\le4(1+t)^4(1-t)^2+4(1-t)^4(1+t)^2$. For the third raw moment P, $MP\ge Q^2$. Newton's identity therefore gives
$$
 3M e_3=32 M^4-24 M^2 Q+4MP\ge4(4M^2-Q)(2M^2-Q).
$$
If $Q\le1.6 M^2$ the lower bound on $e_3$ is at least $1.28 M^3$, contradicting the upper bound. Hence $C>.60 M^2$. Now $D(s)(s+b)-D(s)^2/2.4-.94s^2>0$ throughout this last slice. This completes (1). [check.py](check.py) uses rational radical brackets and degree-two Bernstein coefficients for the four strict pieces. [replay.py](replay.py) uses Arb at 160 bits, verifies concavity and the endpoints separately, and checks the symbolic double contact. No choice of real roots is assumed.

## 2. A common-law exclusion

Tilt a compact probability by $r^2/E r^2$ and denote the new expectation by a bar. By independence (1) gives
$$
 \frac{I}{(E r^2)^2}\ge .03\left(|\bar v|^2-b\right)
   +(.8+.11/u)\left(|\overline{t v}|^2-b\,\bar t^2\right).\tag{2}
$$
Here E in the normalizer denotes expectation. In fact the integrated comparison is strict on every probability. The pair gap is positive on the diagonal since $|v|^2\ge1>b$ and equality would require $w=b$. Continuity at any support point gives an open product of positive mass.

For example, a support with one unit traceless test J such that $\langle J,v\rangle\ge\sqrt b$ at all points cannot attain or beat the crossing. This includes a common sign-plane cap with both squared sines of the principal angles at most $(1-\sqrt b)/2=0.16717\ldots$ to a reference plane. Use its involution J. Every positive eigenline projects with squared length at least $1-(1-\sqrt b)/2$ onto that plane and every negative one at most $(1-\sqrt b)/2$. Sum with the signed eigenvalues, including zero padding. This is a restriction on the entire law, even when the spectrum varies arbitrarily with the plane. It is different from assuming real roots for all pairs in the cap.

## 3. Counting sites across all spectral splits

Suppose $w_{ij}\le\beta$ for distinct sites. We will use $\beta=b$ and $.45$. Draw a Haar two-plane and let J be its unit traceless involution. Put $y_i=\langle J,v_i\rangle$, $a_i=(y_i^2-\beta)^{1/2}$ on the sites with $y_i>\sqrt\beta$. Then
$$
 \sum_{y_i>\sqrt\beta}\frac{a_i^2}{1+x_i-\beta}\le1 .\tag{3}
$$
Indeed $y_i y_j-\beta\ge a_i a_j$ by squaring. For nonnegative weights on these sites the squared norm of the weighted sum of $v_i-y_i J$ is therefore at most $\sum p_i^2(1+x_i-\beta)-(\sum p_i a_i)^2$. Take $p_i=a_i/(1+x_i-\beta)$.

For one site use the two squared sines $l_1,l_2$ to its sign plane, randomly ordered. The Gaussian argument of [26 §3](../../joint/cutoff/README.md) makes the corresponding Hermitian two-by-two contraction uniform on the interval from zero to identity in Loewner order. Diagonalizing gives density $6(l_1-l_2)^2$ on the unit square. Indeed the traceless part has three real coordinates, radial variable half the eigenvalue gap and volume factor radius squared. Normalizing gives 6. The restriction to the negative plane has complementary eigenvalues by principal angles. Haar invariance under the product of two independent block unitaries makes the directions in these two blocks independent conditional on these eigenvalues. Each normalized traceless component projected on a fixed axis is uniform on $[-1,1]$, also seen from the squared first component of a uniform complex unit vector in dimension two.

Retain just $l=l_1+l_2\le1$. Its density is $2l^3$ there, and $d=|l_1-l_2|/l$ independently has density $3d^2$ on $[0,1]$ by the Jacobian. The projection has law
$$
 y=1-l(1+\theta),\qquad \theta=d(pU+qV)/2,
$$
for two independent uniforms U,V on $[-1,1]$. This follows by tracing the two diagonal blocks against the two split spectra. Thus $\theta$ is symmetric, $|\theta|\le\min(1,\sqrt x)$. Define
$$
 q_0=1-\sqrt\beta,\qquad I_\beta=\int_0^{q_0}2l^3[(1-l)^2-\beta]\,dl
 =(1-\beta)q_0^4/2-4q_0^5/5+q_0^6/3 .
$$
For $|\theta|\le.66$, the positive cap ends before $l=1$ on both signs. Integrating over l and averaging the signs gives $I_\beta[(1+\theta)^{-4}+(1-\theta)^{-4}]/2$. Its lower polynomial through order eight is $I_\beta(1+10\theta^2+35\theta^4+84\theta^6+165\theta^8)$. The same bound holds through $|\theta|=.80$. To verify the extra range partition into intervals $[L,H]$ of length .01. Keep just the favorable sign, integrate even the negative part on $[0,1]$, and use the lower bound
$$
 \tfrac12[(1-\beta)/2-4(1-L)/5+(1-L)^2/3].
$$
It exceeds the polynomial at H on all fourteen intervals for both thresholds. Above .80 the same lower bound at .80 exceeds $46 I_\beta$, enough for the truncation through degree four on the whole remainder.

Expanding the even moments gives
$$
 E\theta^{2j}\ge\frac{3(x/2)^j}{(3+2j)(2j+1)}\qquad(0\le j\le4).
$$
Compare each coefficient of $p^{2i}q^{2j-2i}$ using $\binom{2j}{2i}(2j+1)\ge\binom ji(2i+1)(2j-2i+1)$ at these degrees. Consequently the expected contribution of each site to (3) is at least
$$
 \frac{I_\beta}{1+x-\beta}
 \begin{cases}
 1+x+3x^2/4+x^3/2+5x^4/16,&0\le x\le.64,\\
 1+x+3x^2/4,&.64<x\le2.
 \end{cases}
$$
For b this exceeds $1/1028$ by the tangent at $.298$ on the first piece and at $.64$ on the second. For a balanced site it exceeds $1/924$. For $.45$ the universal bound exceeds $1/1200$. The independent reader verifies both thresholds also by monotonic endpoint enclosures on 20,000 intervals each. [Data](charge.csv) gives the conservative plotted values at b. This proves the count by averaging (3). The denominator 1027 would fail for the displayed lower polynomial alone.

For $k\le1/250000$, (1), $r\ge1/2$ and $h\le2.72$ give $w\le b+16(2.72)/(.03\cdot250000)<.45$. Thus distinct interactions all passing that price test allow at most 1,199 sites. On a finite list join pairs passing the test. The probability of an edge in two independent draws is at most one minus the reciprocal clique bound. Indeed redistribute the mass of a nonadjacent pair to one endpoint without decreasing the edge probability, since it is affine in that transfer. On the final clique use Cauchy. This is the Motzkin–Straus argument. For arbitrary populations take the expectation on the empirical distribution of N draws. The edge expectation equals $(1-1/N)$ times the actual edge probability since loops fail the test. Pass to the limit. The same argument at zero proves both stated collision bounds.


## 4. What equality of the compensation test forces

Let P be a global k minimizer of value $c\le0$, with compact support S. Every row there against P has value c and $k-c$ is PSD there by first and second variations as in [72](../../consistency/charge/README.md), replacing K by k. In particular rows of mutual value one coincide on S by the zero Gram distance. The argument below also holds for minimization confined to a compact prescribed domain containing S.

For $n\ge2$ suppose the minimum e over at most n sites of S is positive. Among the optimal q prefer those maximizing $s_2=\sum q_i^2$. This preference is attained by compactness, since merging atoms at collisions can only increase this statistic. Every optimizer needs exactly n sites, since integrating against P gives a strict improving extra site. Every preferred optimizer has positive definite table A. A flat zero-mass direction would lead to a deletion and the stationary price is positive. Use
$$
 Aq=e\mathbf1,\quad G=A^{-1}-qq^\top/e,\quad H=A-e\mathbf1\mathbf1^\top,\quad
 T=\sum G_{ii}/q_i,\qquad R=\sqrt{(1-e)/T}.
$$
Here $e<1$ by sampling two sites from P. For $y\in S$ put $v_y=k(X,y)-e\mathbf1$, $d_y=-q^\top v_y$, $B=\{d_y>0\}$. By [223 §3](../../exterior33/response/README.md), for $y\in B$,
$$
 (v_y+d_y e_i/q_i)^\top G(v_y+d_y e_i/q_i)\le 1-e\quad\text{for all }i .
$$
Here $e_i$ is the coordinate unit. Averaging gives $v_y^\top Gv_y+d_y^2 T\le1-e$, whence
$$
 P(B)\ge(e-c)/R .\tag{4}
$$
The exact unused mass times R is $\int_B(R-d_y)dP+\int_{S\setminus B}(-d_y)dP$. Equality forces $d_y\in\{0,R\}$ on the whole support by continuity, including points of zero mass.

**Single sharp replacement.** If even one y has $d_y=R$, then $v_y=-R\mathbf1$ since the nullspace of G consists of constants. Also $G_{ii}/q_i^2=T$ for every i since each individual inequality is tight. Set
$$
 U_{ij}=\frac{G_{ij}}{Tq_iq_j},\qquad m=RT.
$$
U is PSD with unit diagonal, $Uq=0$ and kernel spanned by q. Distinct entries are strictly less than one off the diagonal, since otherwise a difference of coordinate units lies in that kernel. For every i replace site i by y and use the following **unnormalized** masses
$$
 w_y=1,\qquad w_j=m q_j(1-U_{ij}).
$$
These sum to $1+m$ and are strictly positive except $w_i=0$. The old part is $w=mq-RGe_i/q_i$. Consequently $w^\top Hw=R^2T$ by $GHG=G$, and $v_y^\top w=-Rm$. Including y gives zero excess over e since $R^2T=1-e$. These are again n-site optimizers.

Take their average collision probability with i chosen under q. Multiplying by $(1+m)^2$ gives
$$
 1+m^2\left(s_2+\sum_j q_j^2 E_i U_{ij}^2\right)
 \ge 1+m^2\left(s_2+\frac{s_2^2}{1-s_2}\right).
$$
Indeed conditioning on $i\ne j$ and using the zero mean gives $E_i U_{ij}^2\ge q_j/(1-q_j)$. Apply Jensen with weights $q_j$ to the strictly convex $a^2/(1-a)$. The right side exceeds or equals $(1+m)^2s_2$ by exactly
$$
 \frac{(1-(1+m)s_2)^2}{1-s_2}.
$$
Maximality forces equality everywhere. Thus q is uniform, $m=n-1$, and every off-diagonal of U equals $-1/(n-1)$. Inverting on the zero-sum space, A has constant off-diagonal
$$
 h=e-R=(ne-1)/(n-1).
$$
All exchanged tables are also preferred. This inference requires only one maximally deficient site, without assuming equality in (4).

**Propagation.** Suppose (4) is an equality for every preferred optimizer. There is a sharp y since $e>c$. We have $h\le c\le0$ since $e-c\le R$. Start with the resulting $n+1$ sites of mutual price h. Extend to a maximal clique of this price in S. It has size at most 1,027 by §3. Each n-subset is a preferred optimizer, since its uniform price and collision probability have the same values as the starting optimizer. Apply the two-value conclusion of (4) on each n-subset.

For any z in S, either it has price e to every clique site, or it duplicates a clique row on S. In detail, if every n-subset average is e, exchanging sites shows all the coordinates equal e. Otherwise one subset has all prices h by the sharp replacement conclusion. Comparing any further coordinate with $n-1$ of those gives its only possible values h and $ne-(n-1)h=1$. The all-h option contradicts maximality. Price one gives identical rows on S. Each row class contains its original clique member.

The first type has no mass. The partition is into finitely many closed disjoint pieces, so all nonempty pieces have positive mass by full support. If the first type were present, its own conditional price is at least c by minimality, and its price to every other piece is $e>c$. Its mean row against P would exceed c. Thus S consists of those finitely many row classes. Stationarity now forces equal class masses, giving
$$
 c=h+(1-h)/M,\qquad M=\text{number of classes}.
$$
Conversely a uniform constant-price quotient of this kind gives equality in (4) whenever the indicated n-site price is positive. For any larger support quotient or nonconstant table there must be at least one preferred optimizer with strictly greater required mass. At $n\ge1027$ even a single sharp replacement for a preferred optimizer with $e>0$ is impossible, since it would yield $n+1$ sites with $h\le0$ by $e-c\le R$. In this last use the inequality follows directly by integrating the pointwise deficit, without the equality assumption.

## 5. Adversarial controls and scope

The uniform W and D tables in k have mutual values $-1/9$ and $-1/15$. The uniform 227 carrier has $h=-19/581$, with $c=11/581>0$ on its own carrier. With any n specified sites one can force a *requested* zero price there by placing $19/600$ on each and distributing the rest equally among omitted sites. At $n=19$ this gives $239/600$ on the last site. The individual sharp replacements are valid but the omitted row is strictly positive and the common closure formula would require $c=11/581$. The independent reader checks all swaps and retained row prices for all three carriers at all proper orders from two. The actual matrix identifications are from [223](../../exterior33/response/README.md) and [227](../../exterior33/extend/README.md).

Equations (1)–(4) require neither a common Clifford star nor measurable access to an external probe. They are statements about a supplied geometric cost. A row class need only be identical **on S**. Even a regular quotient would not reconstruct ancestry, and the argument supplies no dynamics. For given locations the exchanges use one price matrix and its inverse. Computing it takes quadratic storage and cubic arithmetic for the inverse, ignoring precision costs. Searching continuous supports and proving preferred optimality are additional problems. The sharp pair threshold does not show that equality populations must have sharp replacements. A nonuniform minimizer could have strict compensation at every order and a positive mass of expensive pairs. We have not excluded these cases or classified all possible regular quotients.

Run [verify.sh](verify.sh) with Bash. It checks the scalar certificates, the interval comparisons, the negative controls and seven [Lean implications](Core.lean). The Haar, support and exchange arguments above are written proofs.
