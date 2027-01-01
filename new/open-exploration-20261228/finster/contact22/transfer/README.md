# 139 · A larger unconditional interval from the two directional costs

[Domain and product pairing](../../geometry/README.md) · [Original tangent](../../interval/README.md) · [Former norm bound](../../structure/bridge/README.md) · [Exterior cube](../../closure20/audit/README.md) · [Refined trees and shifted local checks](../../closure20/extend/README.md)

For a Borel probability on Hermitian four by four matrices with at most two strictly positive and at most two strictly negative eigenvalues, integrable trace of mean one, take **independent draws**. Put $s=\sum|\lambda_i|$ on the product, counted with algebraic multiplicity, $T=E s^2$ and $S=E(\sum|\lambda_i|^2-s^2/4)$. Then
$$
 \boxed{\ S+\kappa T\ge(1+9\kappa)/80,\quad
 1/8-2^{-26}\le\kappa\le7/50+2/(5\cdot 2^{35}).\ }
$$
Equality requires and suffices for the uniform ten words W up to a common unitary. The outward distances from the original endpoints are 4 and 32/5 times those of Report 120. Both changes are small in absolute terms. This result uses the repaired earlier ledgers. It has **no dependency on the bulk estimates of FOURTEEN**.

## 1. Keep the cancellations in the price tangent

Use normalized matrices $A=wI/2+X,B=vI/2+Y$ as in 119. The parts X,Y are traceless of Hilbert–Schmidt norm one, $0\le w,v\le1$. Below s refers to AB. Write $t=\operatorname{tr}AB,\ J=wv,\ Q=w^2+v^2,\ x=\operatorname{tr}X^3,\ y=\operatorname{tr}Y^3$, and $e_i$ for the elementary symmetric functions of the four eigenvalues of AB. Thus $2J\le Q\le1+J^2,\ J-1\le t\le J+1,\ |t|\le s\le\sqrt{1+Q+J^2}\le2$ by the trace and trace-norm bounds. In the notation of the angular blocks, with the circle removing the scalar part, the tangent is
$$
 H=9J^2/5-h_3^\circ/3-4s_{21}^\circ/3+25e_3^\circ/3+2h_2^\circ+2Je_2^\circ.
$$
Expanding the [five scalar blocks](../../kernel/check.py) and the Schur traces gives
$$
 H=2t^2-t^3/3-2c e_2+(28/3)e_3+G,\qquad c=1-J+t/3\in[0,4/3],
$$
$$
 G=g_0+x\ell(v)+y\ell(w)-2xy/9,\quad
 g_0=-3J^3/4+(3J-1)Q/4+11(J^2-J)/20-1/20,\quad
 \ell(z)=11z/30-7z^3/18 .
$$
[Exact expansion](check.py). On the ordered domain $x=3d\xi$, $|d|\le1/\sqrt3$ and $\xi\le(1-d^2)/2$, so $|x|,|y|\le1/\sqrt3$. Testing the endpoints and $\sqrt{11/35}$ gives $|\ell|<.14$. Thus $|G-g_0|<.24$. At $Q=1+J^2$ the scalar is $(-3+2J+3J^2)/10$. At $Q=2J$ its deficit below $1/5$ is $(1-J)(5+26J-15J^2)/20$. Hence $g_0\le1/5$.

## 2. Two simultaneous bounds on the exterior cube

Pair the magnitudes of the positive and negative slots of A in descending order of each sign, padded with zeros. Write their products as $m,n$, their signed differences as $w+d,w-d$, $r=w^2+2d^2$, $U=m+n=(1-r)/2$. Squaring the four cofactors gives
$$
 \|\wedge^3 A\|_{HS}^2
 =m^2[(w-d)^2+2n]+n^2[(w+d)^2+2m]
 =U^2(w^2+d^2)+2mn(U-w^2-d^2)+2wd(n^2-m^2).
$$
If the middle term is nonpositive this is at most $U^2(w+|d|)^2\le3r(1-r)^2/8\le1/18$. Otherwise $4mn\le U^2$ gives the upper bound
$$
 U^2[(w^2+d^2)/2+2w|d|+U/2]\le (1-r)^2(2+7r)/32\le27/392 .
$$
The first inequality uses $5w^2-16w|d|+14d^2\ge0$. The second has its maximum at $r=1/7$. Trace Cauchy on the two exterior cubes gives $|e_3|\le27/392$.

By the [indefinite pairing lemma](../../geometry/README.md#products-in-indefinite-signature), the eigenvalues can be grouped with real sums a,b and products $p\ge u\ge0$, $p\le mm',\ pu=mm'nn'$ (primes denote B). Then $p+u\le mm'+nn'\le(1-w^2)(1-v^2)/4\le(1-J)^2/4$ by monotonicity at fixed product. This includes zero by continuity. Since $a+b=t$ and $|a|+|b|\le s$,
$$
 |e_3|=|pb+ua|\le (1-J)^2/2,\qquad
 -(s^2-t^2)/4\le e_2=p+u+ab\le[(1-J)^2+t^2]/4.
$$
No spectral derivative is taken. The pairing and these polynomial inequalities cover ties, nonreal roots and singular limits.

## 3. Directional bounds

In the easier direction, using $28/3<10$ for absolute values,
$$
 H-s^2\le t^2-t^3/3+(c/2-1)(s^2-t^2)+270/392+1/5+.24 <2.49 .
$$
Indeed $t\ge-1$ gives $t^2-t^3/3\le4/3$. Conversely the coefficient of $t^2$ after the upper substitution for $e_2$ is $-3/2-J/2+t/2\le-1$, hence
$$
 s^2-H \le s^2-t^2+t(1-J)^2/6+(1-J)^3/2+
 \min(270/392,5(1-J)^2)-g_0+.24 .
$$
For $J\le.98$ bound the two terms in t by $(1-J)^4/144$, use $s^2\le1+Q+J^2$, then maximize in Q at $1+J^2$. Use the first exterior bound up to $.63$, the second thereafter. On each interval $[a,b]$, substitute $J=(a+bz)/(1+z)$ into **3.99 minus this bound** and multiply by $(1+z)^4$. All five coefficients are strictly positive, including the one controlling the right endpoint. See [exact coefficients](rational.csv) and [independent five-point identity checks](replay.py).

For $J\ge.98$ use $s\le\operatorname{tr}|A||B|$. Cyclically permute the product to $|A|^{1/2} B |A|^{1/2}\operatorname{sgn} A$ with a unitary sign extension on zero. Its trace norm bounds the spectral sum, and splitting B into positive and negative parts gives the claimed estimate. Cauchy on at most two positive slots gives $\|A_-\|_{HS}^2\le1-w^2$. Consequently
$$
 s-t\le 2(\|A_-\|_{HS}\|B\|_{HS}+\|B_-\|_{HS}\|A\|_{HS})
 \le 2\sqrt{(2-Q)(2+Q)}\le4\sqrt{1-J^2}\le.8 .
$$
Thus $s^2-t^2\le s^2/2+.64\le2.64$. The two Q endpoints give $g_0\ge-.3$ here. Substitution, using $t\le2$ and the second exterior bound, gives $s^2-H<3.99$ also on this cap.

## 4. Consumption of the directed margins

On computed exterior leaves the old lower margin m is $2^{-24}$ at $1/8$ and $2^{-35}$ at $7/50$. Moving by $\epsilon$ adds $\epsilon(s^2-H)$ to that margin. At $\epsilon=-m/4$ below or $+2m/5$ above there remains at least **m/400**. On delegated leaves and in the six Gram levels interpolate between the unshifted checks and the same-side $10^{-6}$ shifts of 120. Both new shifts are strictly smaller. Thus the nonnegative reserve on squared spectral deviation and the strict angular equality test of 119–120 survive. Restrict first to compact positive-trace truncations, integrate feature products as squares and pass to the increasing limit as in [119](../../closure20/audit/README.md). The positive trace second moment is at least one, with equality forcing trace one almost surely. The reserve then forces the word spectrum and the inherited angular argument gives W. W attains the line. Affine interpolation proves the full stated interval.

[Formal scalar lemmas](Bounds.lean) · [Dependencies](lean.log) · [Earlier graft replay](../../closure20/extend/proof.log). The present replay includes regeneration and byte comparison of the 200,484-cell refinement and the two shifted domains. The original complete base trees are an inherited theorem with [separate replay](../../closure20/audit/full.sh). The exact arithmetic in this report uses two exterior cubic bounds and ten positive quartic coefficients. No new mesh search is needed.
