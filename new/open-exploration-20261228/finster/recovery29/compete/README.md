# 193 · How the split Gram matrix pays for coherent internal directions

[Sign planes and physical normalization 177](../../coherence27/sectors/README.md) · [Paired-product bound 25 §2](../../joint/tube/README.md) · [Conditional comparison 185](../../frontier28/adverse/README.md) · [Matrix control](check.py) · [Lean](Core.lean) · [Replay](verification.log)

## Result

Take the trace-four shape law of 177. At $\kappa=7/172$ let $L=E C$ for two independent draws of this one probability, with $C=.86 Q-.72 M_*^2$ and $Q,M_*$ the mean square and mean of the four eigenvalue moduli of $XY$. All decimals are rational. Take one Clifford star
$$
 X=I+rU+Z+J,\qquad U=\Gamma(v),\quad v\in S^4,\qquad r\ge1 .
$$
The five Hermitian Clifford generators anticommute and square to I. The traceless Hermitian splits $Z,J$ live on the positive and negative blocks of U respectively, with eigenvalues $\pm p,\pm n$ there, $0\le p\le1+r,\ 0\le n\le r-1$. This includes zero eigenvalues. Write
$$
 K=E r^2,\qquad d=E(r-1)^2,\qquad y=p^2/2,\qquad V=E y .
$$
There are **no constraints on conditional means**, including when all marks are deterministic given direction. The full positive split can point coherently, with arbitrary dependencies among marks and arbitrary angular support. No pointwise upper bound on r is necessary.

**Theorem.** When $K\le2$, for $n=0$,
$$
 L\ \ge\ .14+1.72K-.66K^2+(.51-1.72d)V . \tag{1}
$$
If also $d\le .29$, then even allowing $E n^2\le E p^2/50000^2$,
$$
 L\ \ge\ .14+1.72K-.66K^2+V/200\ \ge\ .94+V/200 .
$$
Indeed $d\le .29$ is automatic under $K\le2$ for $r\le1.81$ by $(r-1)/(r+1)\le .81/2.81$. This cuts across the low-radius side of the crossing, including W, even for highly polarized nonorthogonal mixtures. In the physical convention the bound $.94$ gives $S+(7/172)T\ge47/2752$ upon positive trace-square reweighting as in 177. The unrestricted problem remains open. In particular the bound need not reach the target at $K=5/2$.

## Exact joint trace

First let $J=0$. Write $\tau=\operatorname{tr}/4$, $P=\tau(XYXY)$. Since $Q\ge P$, Report 25 gives
$$
 L\ge EP/2-.36 E(2M_*^2-Q)\ge EP/2-.36[(K-1)^2+2dV].
$$
Indeed the two site marks of 25 are $r^2-1,(r-1)p$ and the second mean is bounded by Cauchy.

Use the isometry from real two-forms in five dimensions to the span of $-i\Gamma_j\Gamma_k,\ j<k$, with matrix pairing $\tau(AB)$. The ten images, five generators and I are orthonormal by Clifford relations. Z belongs to the ten-dimensional part because the compression of $\Gamma(w)$ to the positive block is $(v\cdot w)I_2$. Call its two-form $\zeta$, of squared norm y. Set
$$
 a=E rv,\quad h=E yv,\quad b=E\zeta,\quad c=E r\zeta,\quad
 M=E r^2vv^t,\quad N=E yvv^t,\quad D=E rv\zeta^t,\quad G=E\zeta\zeta^t .
$$
All tensor norms below use orthonormal coordinates. The exact identity is
$$
\begin{aligned}
 EP/2={}&1/2+K-K^2/2+V+2|a|^2+2a\cdot h
 +4|b|^2-2|c-b|^2\\
 &+\|M\|^2+\operatorname{tr}(MN)+4\|D\|^2
 +2\|G\|^2-(V^2+2|h|^2+\|N\|^2)/4 . \tag{2}
\end{aligned}
$$
To verify it put $A=X-I$, primes on second-draw data, $m=v\cdot v'$ and $z=\tau(ZZ')$. In the expansion through degree three use $EA=\Gamma(a)+b$ and $EA^2=(K+V)I+\Gamma(h)+2c$ identifying forms with their images. These terms in $EP/2$ are $1/2+\tau(EA^2)+2\tau((EA)^2)+2\tau((EA^2)(EA))$. In the remaining trace $\tau(AA'AA')$ the terms grouped by split count are
$$
 r^2r'^2(2m^2-1),\quad 0,\quad
 m^2(r'^2 y+r^2 y')+4rr'(2m-1)z,\quad 0,\quad
 4z^2-(1+m)^2yy'/2 .
$$
The single-split terms vanish by $UU'U=2mU-U'$; the mixed quadratic terms use $\tau(ZZ'UU')=(2m-1)z$ by swapping $U,U'$ and using $UZ=Z,U'Z'=Z'$. For repeated Z, $ZU'Z=mZ^2$ and $Z^2=y(I+U)$ give the other quadratic terms and cubic cancellation. The two positive spaces overlap by $\sqrt{(1+m)/2}$ times a unitary by scalar compression of the other projector. In these aligned coordinates the last formula follows from $\operatorname{tr}(B^2)=(\operatorname{tr}B)^2-2\det B$ on the product of the two traceless two-by-two blocks, also valid at zero overlap. Independence now gives (2).

## Three projections that recover coherent split loss

Fix an orientation. In a frame with $v=e_5$, the equation $UZ=Z$ makes $\zeta$ tangential and self-dual or anti-self-dual on $v^\perp$ with **one common sign**. Indeed multiplication by $\Gamma_5$ sends the components with index 5 into the generator span and acts on the six others by the four-dimensional Hodge star times the scalar $\pm1$ of the five-generator product (central, and the generators span the matrix algebra by their products). Oriented changes of coordinates preserve that scalar. Thus
$$
 *(v\wedge\zeta)=\pm\zeta,\qquad *(\zeta\wedge\zeta)=\pm yv,\qquad
 F_\zeta F_\zeta^t=y(I-vv^t)/2
$$
where $F_\zeta$ is the skew array of coefficients. The last equality follows by orthogonal skew normal form, whose two nonzero block magnitudes agree by duality.

* On $D$ the first wedge map has squared operator norm three by counting the three choices of singleton in a triple. Hence $3\|D\|^2\ge|c|^2$, so $4|b|^2-2|c-b|^2+4\|D\|^2\ge-|c-b|^2\ge-dV$. The first surplus is at least $|3b+c|^2/3$.
* On G the second wedge map has product with its adjoint $6I$ by counting ordered complementary pairs in a quadruple. This contributes $|h|^2/6$ to the squared projection norm.
* For trace-free symmetric H let $\mathcal L_H$ act on two-forms by applying H on each slot and summing. Diagonalizing H gives $\|\mathcal L_H\|^2=3\|H\|^2$, zero trace, and zero wedge image. The pairing with G is $E\operatorname{tr}(HF_\zeta F_\zeta^t)=-\operatorname{tr}(HN)/2$. Including also the scalar projection, orthogonal to both, gives
$$
 \|G\|^2\ge V^2/10+\|N_0\|^2/12+|h|^2/6,\qquad N_0=N-VI/5 .
$$

Now $\|M\|^2\ge K^2/5$ and $M\ge N/2$ since $y\le2r^2$. Thus $\operatorname{tr}(MN)\ge\|N\|^2/2$. After these substitutions, the remaining terms to bound from below are
$$
 R=2|a|^2+2a\cdot h-|h|^2/6+5\|N_0\|^2/12 .
$$
For $V>0$ set $x=|h|^2/V^2$. Since $N\ge hh^t/V$, testing on the h direction and using trace zero gives $\|N_0\|^2\ge(5/4)V^2(x-1/5)_+^2$. Completing the square in a gives $R/V^2\ge-2x/3+(25/48)(x-1/5)_+^2\ge-.35$, minimized before rounding at $x=21/25$. Also $R\ge-|h-2a|^2/4$ by the square $|6a+h|^2/12$. Since $y\le 2r+(r-1)^2/2$, we have
$$
 |h-2a|\le E|y-2r|\le 2E r-V+d=1+K-V\le3-V .
$$
For $V\le1.4$ use the first bound, otherwise the second, giving $R\ge-.49V$, including $V=0$. Substitution proves (1).

## Perturbations, equality and scope

Set $\epsilon=1/50000$. For $E n^2\le2\epsilon^2 V$, in 25 the first mean increases by at most $2\epsilon V$ and the second by $\sqrt{12V}\epsilon$, since $E(1+r)^2\le6$. As $K-1\le1,d\le.29,V\le3$, the increase of the sum of squares is at most $(10\epsilon+24\epsilon^2)V$.

Telescope P in the four matrix slots to insert J. In each term with one designated J, subtract the trace with all three other slots balanced, which is zero by the scalar Clifford compressions and tracelessness. Telescope those three slots again. Each of twelve resulting traces has one n factor in operator norm, one bounded by $p+n$ at its own site, and two bounded by $2(1+r)$ at their own sites. Each site appears twice. Cauchy within each site and independence give at most $2\epsilon(1+\epsilon)V\cdot24$ per trace. Thus $EP/2$ loses at most $288\epsilon(1+\epsilon)V$. Combined losses leave more than $V/200$ from $.0112V$.

The base polynomial is strictly above $.94$ on $[1,2)$ by concavity. Equality at $.94$ in the indicated band therefore requires and suffices that $V=0$, $K=2$, $a=0$, $M=2I/5$ and
$$
 (1+rr'm)^2\ge(r^2-1)(r'^2-1)\qquad\text{almost surely}.
$$
Indeed the last inequality exactly removes the balanced clipping gap by the formula in 185. This is a feasibility test, without assuming constant radius or classifying variable-radius solutions. The principal obstruction to extending (2) is that incompatible stars have no common self-duality equation in five-space. For high K the omitted clipping gap also matters even in one star. No new sampling or dynamical law was used.

Run **sh verify.sh** with SymPy and Lean + Mathlib available. The direct exact matrix check uses ten nonorthogonal, radius-dependent directions including singular shapes and nonzero split mean. It evaluates all 100 ordered products over Gaussian rationals. Lean verifies scalar payments and the final bound. The Clifford and measure arguments are written proofs. For a finite input of size t the moment calculation itself takes $O(t)$ arithmetic and fixed-dimensional storage, as opposed to checking all pairs.

### Screen above the W radius

The same proof gives a further necessary test **for every finite K** when $n=0$. Replace the threshold $1.4$ by $7(1+K)/15$ in the argument for R. Below it use $-.35V^2$ and above it use $-(1+K-V)^2/4$, noting $V\le1+K$. Thus in (1) replace $.51$ by $1-49(1+K)/300$. This is a lower bound, potentially vacuous, with no upper cut on either radial moment. One can retain $\|M-KI/5\|^2$ and $\operatorname{tr}((M-N/2)N)$ additively, both nonnegative. For example at $K=21/10$ and $d\le.21$, a cheaper population must satisfy
$$
 \|M-KI/5\|^2+\operatorname{tr}((M-N/2)N)+(1-49(1+K)/300-1.72d)V < .0986 .
$$
This screens the high-radius side even when the unmarked population is outside the proved band. The example uses $.94-(.14+1.72\cdot2.1-.66\cdot2.1^2)=.0986$.
