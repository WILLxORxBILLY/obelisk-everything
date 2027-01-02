# 185 · Removing a full positive split by changing the population weights

[Balanced crossing 36](../../boundary/lift/README.md) · [Six frames 175](../../coherence27/balanced/README.md) · [Sign blocks 177](../../coherence27/sectors/README.md) · [Joint trace 179](../../coherence27/ports/README.md) · [Exact ledger](ledger.csv) · [Independent reader](audit.py) · [Lean](Replay.lean)

## 1. The transfer theorem

Use the trace-square probability on trace-four shapes of 177. At $\kappa=7/172$ let $L=E C$ where $C=.86Q-.72M^2$, with Q and M the means of the squared moduli and moduli of the four product roots. Use $c=.94$. The two matrix draws are independent with one common law.

Take any distribution of labels $(U,r)$, where U ranges over **all** signed directions in one Clifford star, $1\le r\le\sqrt{5/2}$. Thus $U^2=I$, $\tau U=0$ with $\tau=\operatorname{tr}/4$, and for any pair $UV+VU=2mI$ with $m=\tau UV$. There is no restriction on the number or angles of the labels. Given the label use
$$
 X=I+rU+Z,\quad Z=Z_+\oplus Z_-,\quad
 \operatorname{spec}(Z_\pm)=\{\pm p_\pm\},\quad
 0\le p_+\le1+r,\quad 0\le p_-\le r-1
$$
in the two sign blocks. All expectations in (1) are conditional on this label. Put $s^2=E p_+^2$ and $x=s^2/(1+r)^2$. Require only
$$
 E p_-^2\le (r-1)^2 x/100,\qquad
 \|E Z\|_{\rm op}\le s/16384. \tag{1}
$$
This allows full collapse of the positive block's smaller eigenvalue, genuine simultaneous negative splitting and arbitrary correlations within a draw under (1). Conditional sign reversal of Z with equal probabilities is sufficient for the mean bound. No such intervention is required. One may use any finer conditioning satisfying the same bounds. A single fixed nonzero split at an isolated label generally fails the mean test.

**Theorem.** Erase both splits and change the law of labels by the density $(1+.52x)/N$, where $N=1+.52E x$ uses the outer expectation. If $L_0$ is the price of two independent draws of the resulting balanced law, then
$$
 \boxed{L-c\ \ge\ N^2(L_0-c)+E x/400.} \tag{2}
$$
This reduction uses no prior price theorem. Any strict defeat in this class produces a balanced strict defeat, even when radii depend on the split and signed direction. The correction is a single change of probability on **both** slots.

* For $2\le r^2\le5/2$ the balanced theorem 36 now proves the crossing for this whole population. Equality forces W or D up to common unitary.
* For the 42 signed axes and corners of any one chart of 175 this holds on the **entire** $1\le r^2\le5/2$ interval. This includes joint mixtures of W and both parities at different radii with splitting. Restricting the angles or radii differently is also possible whenever the reweighted balanced law has a proven lower bound.
* With general physical traces the normalized physical price dominates the shape price times the square of the positive trace second moment, by [177](../../coherence27/sectors/README.md). In the two proven classes $S+(7/172)T\ge47/2752$, with equality requiring trace one almost surely. The gain $E x/400$ in the shape units is strict for any actual splitting by (1).

The unrestricted crossing remains open. This proof does not mix different Clifford stars. In particular it cannot transfer a whole 222-ray distribution across different centers by changing bases separately. The geometric dependency of (2) is exactly the scalar anticommutator on pairs.

## 2. Two lower bounds sharing the same split terms

For the second label use $V,t,y,w$ in place of $U,r,x,s$. All averages here are over **independent conditional** draws at these labels, including if the labels agree. Write
$$
 a=1+r,\quad b=1+t,\quad u=(r^2-1)(t^2-1),\quad h=1+rtm,\quad
 A=(1+m)/2,\quad B=1-A.
$$
The balanced pair price by [16](../../support/codes/README.md) is
$C_0=\max(.14u,h^2-.86u)$. We prove
$$
 E C-c\ge(1+.52x)(1+.52y)(C_0-c)+(x+y)/800. \tag{3}
$$
Integration gives (2). Decimal constants are rational.

**Determinant branch.** Always $C\ge .14\sqrt{\det X\det Y}$ by AM–GM. The two factors inside $\sqrt{\det X}$ give
$$
 E\sqrt{\det X}\ge(r^2-1)(1-1.01x)
$$
by $\sqrt{(1-i)(1-j)}\ge1-i-j$ for normalized squared splits i,j, and trivially if $r=1$. The product therefore gives $E C\ge.14u(1-1.01(x+y))$ by nonnegativity even when the right side is negative. Subtract the target in (3) with $C_0=.14u$. Its linear coefficient after subtracting $(x+y)/800$ is at least $.52(.94-.14\cdot2.25)-.14\cdot2.25\cdot1.01-1/800>0$ and its mixed coefficient is nonnegative.

**Open branch.** Put $P=E\tau(XYXY)$, $d=2M^2-Q$. Always
$$
 E C\ge .5P-.36 E d,\qquad E C\ge .86P-.72 E\tau(|X||Y|)^2, \tag{4}
$$
using $P\le E Q$ and the absolute trace bound of 177. Let $\rho=.1$, $D=.023$, so $(E p_-^2)^{1/2}\le Ds$. The paired eigenvalue comparison in [25 §2](../../joint/tube/README.md) yields
$$
 Ed\le u+G,\qquad
 G=u[(\rho+(1+\rho)^2/2)(x+y)+\rho^2xy].
$$
Indeed the upper bound is the sum of the two products of site means for the marks $r^2-1+p_+p_-$ and $(r-1)p_++(r+1)p_-$. Cauchy gives their means at most $(r^2-1)(1+\rho x)$ and $(r^2-1)(1+\rho)\sqrt x$. Use $2\sqrt{xy}\le x+y$.

## 3. Paying for all internal orientations

Define
$$
 F=A^2(1+D^4)+2B^2D^2+4AB(D+D^2+D^3),\quad
 F_2=[A(1+D^2)+2BD]^2-A^2,
$$
$$
 P_* = 2h^2-u+
 \tfrac12[(1+tm)^2-2Dt^2(1-m^2)]s^2+
 \tfrac12[(1+rm)^2-2Dr^2(1-m^2)]w^2-
 \tfrac12 F s^2w^2 .
$$
Up to an additive loss of $.007(x+y)$ in **each** lower bound in (4), we may use the following two numbers
$$
 H=.5P_*-.36(u+G),\qquad
 J=.86P_*-.72[(rt+m)^2+F_2s^2w^2/4]. \tag{5}
$$

Here are the details. In U coordinates V has diagonal blocks $mI,-mI$ by anticommutation. By $V^2=I$ the off-diagonal block is $\sqrt{1-m^2}$ times a unitary, which can be made the identity by the block basis choice. In the resulting bases the change to V coordinates is a two-dimensional real orthogonal matrix tensored with identity, with overlap magnitudes $\sqrt A$ on matching signs and $\sqrt B$ otherwise. This includes $m=\pm1$.

Expand P. With no splits its value is $2h^2-u$. Terms with just one split vanish by the scalar block compression against traceless blocks. For two Z factors at one site, both diagonal contributions are nonnegative. Retain the positive block term $(1+tm)^2s^2/2$ and charge the two cross terms at most $t^2(1-m^2)D s^2$ by trace Cauchy. Repeat at the other site.

Write $Z'$ for the second split. In $\tau(ZZ'ZZ')$ expand by cyclic block signs. Each term has absolute expectation at most $s^2w^2/2$ times the four overlaps times D for each minus sign, by conditional independence and Cauchy within each site. The sum of these multipliers is F. For $\tau(|X||Y|)=rt+m+\tau(UZVZ')$ the single terms vanish too. In the square of the last trace the corresponding products of two squared overlaps have multiplier $F_2$ excluding the all-positive term and prefactor $s^2w^2/4$. The all-positive term **can** be dropped in the second bound of (4) while using the worst-case F. Indeed, write the two positive splits as Pauli vectors v and v' in the paired block bases. Their contribution to P is
$$
 A^2[2(v\cdot v')^2-|v|^2|v'|^2]/2 .
$$
The extra positive term with coefficient .86 dominates the all-positive trace-square subtraction $.72 A^2(v\cdot v')^2/4$.

Finally put $e=1/16384$. For the four terms with one split at each site in P, conditional means bound the total absolute value by $4e^2 a^2b^2\sqrt{xy}$. The four terms with three splits cost at most $2e(1+D^2)a^2b^2(x\sqrt y+y\sqrt x)$ by the second moment bound on the repeated split and the mean bound on the other. The linear cross term of the absolute trace square costs at most $2e^2 a^2b^2\sqrt{xy}$. Since $a^2b^2<49$, even adding all these errors without prefactors costs less than $.007(x+y)$, as claimed.

## 4. Exact five-variable certificate and failed comparison

Take the convex combination $H+\lambda(J-H)$ with $\lambda=0$ for $m\le .42$, and $(x+y)/2$ above that. Subtract
$$
 c+(1+.52x)(1+.52y)(h^2-.86u-c).
$$
On $1\le r,t\le1.582$, $0\le x,y\le1$ the resulting polynomial in each chart has degree at most two in each of the five variables. Subdivide m at $-.45,.42$ and use closed boxes. The [ledger](ledger.csv) has 729 tensor Bernstein coefficients. Exactly the 81 at both x and y indices zero vanish. Every other coefficient exceeds $1/50$, verified by [rational interpolation](generate.py) and [independent monomial conversion](audit.py). Consequently the lower bound is at least
$$
 [1-(1-x)^2(1-y)^2]/50\ge(x+y)/100 .
$$
Deduct $.007(x+y)$ and retain $(x+y)/800$. Both branches of (3) are now proved. The second reader was load-bearing during discovery. It rejected an earlier optimistic angular subtraction using $u$ where $r^2t^2-1$ was required, since $h^2-(rt+m)^2=-(r^2t^2-1)(1-m^2)$. The final bounds and domain were recomputed with this corrected value.

The mean restriction cannot be omitted from (3). Use $r=t=3/2$, $m=24/25$, positive collapses to spectra $(5,0)$ in opposite internal directions and both negative blocks $-I/2$. The product roots are $0,0,39/200,39/200$, by the two explicit matrices in the independent reader. Thus the pair price is $1521/160000$ against the target before reserve $58544857/3125000$. This falsifies the pair transfer without (1), with no assertion of an iid defeat.

Run **sh verify.sh** here with Python 3.12, SymPy and Lean 4.36 with Mathlib. The driver compares the ledger and both logs, rejects a deleted coefficient and checks the [formal scalar steps](Replay.lean). Matrix and integration arguments are written proofs. The test uses conditional moments available in linear arithmetic time on explicit finite data with given grouped labels and calibrated spectral blocks, without estimating noisy conditional means. A changed law requires an actual sampler if implemented. Neither its occurrence nor the matrix calibration is supplied by a binary comparison.
