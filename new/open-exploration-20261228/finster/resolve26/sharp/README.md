# 173 · Sharp loss from a quadratic defect and the improvement near a nonsingular contact

[Crossing on 42 rays](../rays/README.md) · [Previous transfer](../rays/Transfer.md) · [Four-root floor, 19](../../support/rank/README.md) · [Prior combinations, 145](../../closure23/four/README.md) · [Scalar Lean core](Angle.lean) · [Adversarial products](read.py)

## 1. A universal inequality

Use any two admissible matrices, including singular ones. Write $Z=XY$, $H=\operatorname{tr}(Z)/4\in\mathbb R$, $h=|H|$, $D=\sqrt{\det X\det Y}$, and let $m,V$ be the mean and population variance of the four eigenvalue moduli, counted with multiplicity. Set
$$
 L=[h^2-D]_+,\qquad R=Z^2-2HZ+DI,\qquad e=\tfrac14\sum_{j=1}^4|\lambda_j(R)|.
$$
Use any upper bound $E\ge e$. In particular $E$ may be the spectral radius, the mean singular value of R or the root mean square singular value. The latter two follow by Schur triangularization, bounding the sum of absolute diagonal entries by the trace norm via a diagonal unitary, then Cauchy. No normality or simple roots are assumed.

**Theorem.** For every $0\le b\le1$,
$$
 \boxed{C_b=(1-b)V+b m^2\ \ge\ bD+L-(1-b)\min(E,2L/3).} \tag{1}
$$
At the target price $b=7/50$ the guaranteed payment above the determinant floor is $\max(32L/75,L-43E/50)$. This improves the $6/5$ coefficient in 171 even if only its old maximum error is available. With the mean error the whole curve in (1) is optimal given only $E/L$ as a cap on relative error and measuring $(C_b-bD)/L$ for $L>0$. The equality examples are actual trace-four products. When $D>0$ a further uniform improvement is possible. Its error coefficient tends to **zero** as $L/D\to0$.

### Two sums of squares

First prove $V\ge h^2-D-e$. Replace Z by its negative if necessary to make its mean eigenvalue h. This leaves R unchanged. Average over its four eigenvalues z. Put $r=|z|$, $c=\operatorname{Re}z/r$ (zero when r vanishes), $a=\langle c\rangle$ and $\delta=m-h$. Thus $\langle rc\rangle=h$. Write
$$
 p=\langle (r^2+D)c-2hr\rangle\ \ge -e.
$$
Indeed the integrand is the real part of $(z^2-2hz+D)\overline z/r$ for nonzero z. If $a\le0$ use
$$
 V-h^2=\langle(r-m-hc)^2+h^2(1-c^2)\rangle-2hma\ge0 .
$$
If $a\ge0$ use the exact identity
$$
 V-h^2+D=p+\langle(1-c)(r-\delta)^2\rangle +D(1-a)+a\delta^2 .
$$
This proves the assertion and retains a one-sided correction if phases are known. It does not use dimension four.

For four roots, $3V\ge m^2-D$ by 19. Here is a second proof. Pair the moduli arbitrarily with pair sums $s,t$ and products $u^2,v^2$, $u\ge v\ge0$. Then
$$
 3\sum r_i^2-(\sum r_i)^2+4D=2(s^2+t^2-st)-6(u^2+v^2)+4uv .
$$
For $u\le2v$ the minimum under $s\ge2u,t\ge2v$ is at the corner by convexity and nonnegative derivatives, giving $2(u-v)^2$. For $u\ge2v$ minimize first over t at $s/2$, then at $s=2u$, giving $4uv-6v^2\ge0$. Now $m^2\ge\max(D,h^2)$ by AM–GM and triangle inequality. Combine $V\ge\max(0,L-E,L/3)$ with this mean bound to obtain (1).

### Sharpness and the role of the cap

Use $X=Y=\operatorname{diag}(A,A,-Az,0)$, $A=4/(2-z)$, $0\le z\le1$. These are admissible. In units of $A^2$ the product roots are $1,1,z^2,0$, all in $[0,2h/A^2]$, and $D=0$. Thus $m=h$, $V=h^2-e$ and
$$
 e/A^4=z^2(4-z^2)/8,\qquad L/A^4=(2+z^2)^2/16 .
$$
Continuity gives every relative budget from 0 to $2/3$ with equality. At larger caps use $z=1$ again. These are upper budgets, not fixed values of all three numbers $h,D,e$. The equality assertion also works with the mean singular value since the examples are diagonal. It does not assert the same sharpness for a spectral radius cap. [Data](pencil.csv)

## 2. A stronger bound for nonsingular pairs

For $D,L>0$ set
$$
 \alpha=\max\left\{\frac{D^2}{4(3h^2-2D)^2},
 \frac{[h-\sqrt{3L}]_+}{h+\sqrt{3L}}\right\},\qquad
 t=\begin{cases} L/D & L\le D,\\1&L>D.\end{cases}
$$
In (1) one can replace E by
$$
 \boxed{\omega E,\qquad
 \omega=1-\frac{2\alpha}{(1+\alpha)(1+t)}<1.} \tag{2}
$$
Set $\omega=1$ elsewhere. In particular $\omega=O(\sqrt{L/D})$ near positive-determinant contact. This improvement needs no same-star or commuting assumption. We make no claim of sharpness of (2).

**Proof.** It suffices to treat $\ell=L-V>0$. Then $a>0$, $m^2\le 3h^2-2D$ and $\delta\le L/h$. Set $u=h+\sqrt L,\ l=h-\sqrt L>0$ and $Q(r)=(r-l)(r-u)$. Let $U=\langle[-Q]_+\rangle,\ W=\langle[Q]_+\rangle$. Thus
$$
 \ell=U-W+\delta^2,\qquad e\ge U+W .
$$
For the second inequality minimize over the phase of each z. The squared modulus of its residual as a function of c is
$$
 (r^2-D)^2+4h^2r^2-4hr(r^2+D)c+4Dr^2 c^2 .
$$
Its minimum on $[-1,1]$ occurs at 1 since $h(r^2+D)\ge2Dr$ by $h\ge\sqrt D$. Thus the bound holds for all r here.

Let J be the line through the two values of log at $l,u$. Then
$$
 \log r-J(r)=-Q(r) k(r),\qquad
 k(r)=\int_0^\infty\frac{ds}{(r+s)(l+s)(u+s)}.
$$
Integrate the elementary chord identity for $-1/(r+s)$, or subtract the three logarithm integrals. Since the product of the four moduli is $D^2$, $\langle\log r\rangle=\log\sqrt D=J(h)\le J(m)$. Therefore $W\ge U k(r_{\max})/k(r_{\min})\ge U r_{\min}/r_{\max}$. The ratio is at least $\alpha$. Indeed $D^2/(r_{\min}/r_{\max})$ is the square of the maximum times the two middle values, bounded by $4m^4$ by AM–GM applied after splitting the maximum into halves. Also each deviation from m is at most $\sqrt{3V}$ by centering and Cauchy. This proves both bounds.

Write $f=e-\ell$, $q=1-a$. If $q=0$ then $\delta=0$. For $q>0$ the second square identity gives
$$
 f\ge Dq+\delta^2(1/q-1)\ge 2\sqrt D\,\delta-\delta^2
$$
by weighted Cauchy applied to $\langle r(1-c)\rangle=\delta$. For $L\le D$ this implies $f\ge\sqrt D\,\delta$ since $\delta\le L/h\le\sqrt D$, hence $\delta^2\le (L/D)f$. For $L>D$ and $q\le1/2$ we still have $\delta^2\le f$. In these cases $2W-\delta^2\le f$ and $W\ge\alpha U$ yield
$$
 2\alpha\ell\le(1-\alpha)f+(1+\alpha)\delta^2\le(1-\alpha+(1+\alpha)t)f.
$$
This rearranges to $\ell\le\omega e$. In the remaining case $L>D,q>1/2$, the second entry in the maximum defining $\alpha$ vanishes and $\alpha L\le D/2$ since $3h^2-2D=3L+D$. Thus $f\ge D/2\ge\alpha\ell$, which gives the same conclusion. This finishes (2).

## 3. A necessary test on every law and an actual failure of the relaxation

Use the measurable assignments with matching determinant of 171 and the exact reserve of 170. Write $M_0=[H_0^2-D]_+$ on each projected pair. A strict defeat by an iid law at $7/172$ requires, for **every** assignment,
$$
 \mathbb E\left[M_0-L+\tfrac{43}{50}\min(\omega E,2L/3)\right]
 >\mathcal N+\mathbb E\frac{E_{xy}}{1000x^2 y^2}.
$$
Indeed, subtract (1)–(2) from the exact projected price and integrate. Keep the signed difference in this test. A pair with zero projected hinge may contribute a strict negative amount. Products and the assignments are sampled independently from a common law. A strict counterexample can first be reduced to finite support as in [74](../../consistency/packing/README.md), or the comparison applies directly at finite price by the trace-square reduction and finite second shape moment of [145](../../closure23/four/README.md). The explicit norm tube of 171 now works with **$358/25$** in place of $92/5$ by $2(2+6\cdot43/50)=358/25$.

**Exact negative control.** Use the fifteen nonidentity two-qubit Hermitian Pauli products, with both signs, uniformly. The trace-four shapes are $I+\sqrt2\,P$. Every row has the following multiplicities. Distinct unsigned products are traceless orthogonal, with eight anticommuting and six commuting alternatives. For an anticommuting pair the Clifford identity gives modulus one. In the distinct commuting case the four joint sign eigenspaces all have rank one by tracing the joint projections.

| Relation | Count | $H$ | $m$ | Mean squared modulus | Bound (1)–(2) | True C |
|---|---:|---:|---:|---:|---:|---:|
| Same | 1 | 3 | 3 | 17 | 8.14 | 8.14 |
| Opposite | 1 | −1 | 1 | 1 | .14 | .14 |
| Anticommuting | 16 | 1 | 1 | 1 | .14 | .14 |
| Remaining commuting | 12 | 1 | 2 | 9 | .14 | 4.86 |

Hence **the sharp residual comparison alone cannot prove the crossing**. On this genuine population it prices $61/150$, while the actual price is $1721/750$. On the last row $L=0$ but the squared trace of the product in the sense $\operatorname{tr}((XY)^2)/4$ is 9. The earlier $C\ge .32|\operatorname{tr}((XY)^2)/4|-.18D$ from $4V\ge\langle r^2\rangle-D$ restores a payment of 2.56 above the floor there. The hybrid passes this example. Whether enough is recovered on every possible population remains open. This uses a supplied two-qubit representation. The binary table supplies neither its scalar field nor its spectral price.

**Audit.** [Lean](Angle.lean) checks the two pointwise identities, scalar implications, log chord integrand and the final loss algebra. The averages, integral argument and passage to general measures are written mathematics. [Exact replay](read.py) includes 625 conjugate-pair checks, 4,096 signed checks, 2,016 positive-determinant cases with nontrivial loss, and a check of all 900 operator relations in the negative control. Fixed dimension gives a constant number of matrix operations per pair with the root-mean-square bound and $O(n^2)$ total operations on n sites. Arithmetic cost depends on precision. Coalescent roots require no eigenvalue division in the evaluation of (1)–(2).
