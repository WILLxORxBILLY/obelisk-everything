# 150 · A sharp harmonic criterion with fractional dimensions

[Physical law, 72](../../consistency/charge/README.md) · [Second moment obstruction, 40 §6](../../triple/hunt/README.md) · [Four-space bound, 145](../../closure23/four/README.md) · [Ordered cap, 148](../../closure23/envelope/README.md) · [Data](curve.csv) · [Proof ledger](ledger) · [Replay](replay.sh)

## 1. A two-sided covariance test on all populations

At $k=7/172$ let $L=64(S+kT_{\rm size})/(1+4k)$ in trace-one units. Take independent draws from a Borel law of $4\times4$ Hermitian matrices with at most two strict eigenvalues of each sign and integrable trace of mean one. Use the positive-trace reduction of 72. Divide positive-trace matrices by their own trace, multiply by four and weight by trace squared normalized to total one. Below L denotes the resulting shape price. The original price dominates this times the square of total positive trace-square mass, a factor at least one. The input second moments needed here are finite at finite price by 72.

Write $X=I+Z$, $\tau=\operatorname{tr}/4$, $a=\tau(Z^2)\ge1$, $U=Z/\sqrt a$, $u=E a$ and $d\nu=a\,d\mu/u$ for shape law $\mu$. Use the real inner product $\tau(ZW)$ on traceless matrices. Set
$$
 C=E_\nu |U\rangle\langle U|,\quad
 b(C)=\max\{\operatorname{tr}(TC):0\le T\le I,\ \operatorname{tr}(T^2)\le4\}
$$
with ordinary traces in real dimension fifteen. Thus $C$ has trace one. Our unrestricted lower bound is
$$
 \boxed{L-.94>u^2[1/125-(29/50)(1-b(C)^2)].} \tag{1}
$$
Every population at or below .94 therefore obeys
$$
 b(C)<\sqrt{143/145},\qquad
 \delta_4>1-\sqrt{143/145}>1/145,\qquad
 1/\operatorname{tr}(C^2)<96/7. \tag{2}
$$
Here $\delta_4$ is the sum outside the largest four eigenvalues. The last inequality goes in the opposite direction from the first two. A competitor must spread beyond a four-space while retaining enough anisotropy. These improve the $1/1225$ and $13.782$ bounds of 145 and 40. They also apply to any non-W optimizer at the true transition of [142](../../closure23/phase/README.md), since such an optimizer has price at most the W price at $7/172$. They do not locate the transition by themselves. W and D have $b(C)=2/\sqrt5$ and effective rank five.

In the eigenbasis of C the optimum takes $t_i=\min(1,c\lambda_i)$ on positive eigenvalues with $\sum t_i^2=4$ when rank exceeds four, otherwise one on the range. Dropping off-diagonal entries preserves the objective and feasibility. For rank above four choose c by continuity and maximize each $\lambda_i t_i-t_i^2/(2c)$ separately. This proves optimality and explains why the first inequality of (2) retains information beyond $\delta_4$.

## 2. Sharp extension of the four-space calculation

On a real unit sphere of any ambient dimension let $m=U\cdot V$, $r=(U\cdot TU)(V\cdot TV)$ for a fixed positive contraction T. Define
$$
 H_0=1,\quad H_1=m,\quad (j+1)H_j=2jmH_{j-1}-(j-1)rH_{j-2}.
$$
**The kernels $H_0,\ldots,H_5$ are simultaneously PSD if and only if $\operatorname{tr}(T^2)\le4$.** Necessity is already witnessed by a positive measure. In an eigenbasis of T put masses $t_i$ on the axes. The integral of $H_2$ is $(4s-s^2)/3$ for $s=\sum t_i^2$. This is negative above four. Fractional contractions require proof of sufficiency since they need not factor through any four-dimensional subspace.

Diagonalize T. Give real homogeneous polynomials the inner product of orthogonal monomials with squared norm $\alpha!$ for multi-index $\alpha$. Multiplication M by $\sum t_i X_i^2$ has adjoint $M^*=\sum t_i\partial_i^2$. Its commutator on degree k satisfies
$$
 M^*M-MM^*=2s I+4\sum_i t_i^2 X_i\partial_i\preceq (8+4k)I.
$$
Use $v_n(U)=(U\cdot X)^n/\sqrt{n!}$. Its inner products are $m^n$ and $M^*v_n=\sqrt{n(n-1)}(U\cdot TU)v_{n-2}$. For $n=2,3,4,5$ put $A=4n$, $B=4n-8$. Expanding the recurrence gives
$$
 H_n=\frac{2^n}{n+1}\langle v_n(U),[I-MM^*/A+M^2(M^*)^2/(A(A+B))]v_n(V)\rangle .
$$
The last operator term vanishes for $n<4$ and $M^*M\preceq A I$ on degree $n-2$ there, proving these two cases.

For $n=4,5$ put $D=MM^*$ on degree $n-2$ and $Y=I-D/(A+B)$. The operators preserve exponent parity in each variable. For degree two, D vanishes except in the all-even sector, where its only possible nonzero eigenvalue is $\lambda=2s\le B$ by acting in degree zero with $M^*M$. For degree three, D vanishes on the three-odd sectors. On the sector with just variable i odd, its only possible nonzero eigenvalue is $\lambda=2s+4t_i^2\le B$, from $M^*M X_i$. On each of the sectors where D may act, the commutator above is bounded by $(\lambda+8)I=(A+\lambda-B)I$ because at most two exponents remain after fixing parity. Therefore
$$
 Y^{1/2}M^*M Y^{1/2}\preceq Y(D+(A+\lambda-B)I)\preceq A I .
$$
Indeed on the zero eigenspace of D use $\lambda\le B$. On the other eigenspace subtract $(1-\lambda/(A+B))(A+2\lambda-B)$ from A to get $(B-\lambda)(A-B+2(B-\lambda))/(A+B)\ge0$. The sectors with D identically zero use the original commutator bound. Consequently $M Y M^*\preceq A I$ on degree n by equality of operator norms of an operator and its adjoint. This proves both remaining cases. No assumption about the rank of T was used.

## 3. Paying for the fractional operator with actual products

Use $x=1/\sqrt a$, $g=\sqrt{\det(xI+U)}=(1-x^2)v$ with $0\le v\le1$. Write y,w for the other site. Let $h=m+xy$, $p=(1-x^2)(1-y^2)$ and $S_*=p v w$. The scaled product $(xI+U)(yI+V)$ has moduli of mean M and variance D. Its cost $F=.14M^2+.86D$ satisfies $L=u^2 E_{\nu^2}F$ and $u^2 E_{\nu^2}x^2y^2=1$.

Alongside the seven scalar bounds of [145 §2](../../closure23/four/README.md) use
$$
 F\ge h^2-.86(2p-S_*).
$$
Indeed pair the moduli as in [148](../../closure23/envelope/README.md), with geometric means P,Q. Their product is $S_*$ and $P+Q\le2\sqrt p$ by the [paired cap](../../cubic21/iid/README.md). Then $F\ge h^2-.43(P^2+Q^2)$ gives the claim. In a Clifford star the maximum of this branch and $.14 S_*$ is exact on balanced spectra. This repairs the discounted edge of 148.

Put $b=2x-1$, $z=(1,b,b^2,b^3,g,bg)^T$, $f_j=G_j^{1/2}z$, for the [six positive matrices](grams.json) divided by $10^7$. The exact tests below prove
$$
 F-.94x^2y^2>1/125+\sum_{j=0}^5(f_j\cdot f'_j)H_j(m,1),
 \quad \sum d_j\|f_j\|^2<29/50,
 \quad d=(0,0,1/3,1,11/5,13/3). \tag{3}
$$
Now $|H_j(m,1)-H_j(m,r)|\le d_j(1-r)$. For degrees 2 and 3 the signed differences divided by $1-r$ are $-1/3,-m$. For degrees 4 and 5 they are $(1+r-12m^2)/5$ and $m(1+r-16m^2/3)$. Cauchy bounds the total loss by $(29/50)(1-r)$. Section 2 makes every term with $H_j(m,r)$ nonnegative after independent integration since multiplying PSD kernels preserves positivity. The same T appears on both sites and $E r=(\operatorname{tr}TC)^2$. Optimize to obtain (1).

**Stronger radial version.** For each j and any orthogonal coordinates of its features, define $C_{jl}=E_\nu |f_{jl}|\,|U\rangle\langle U|$. One can instead subtract
$$
 \sum_{j,l} d_j\{(\operatorname{tr} C_{jl})^2-b(C_{jl})^2\}
$$
from $1/125$ inside the brackets of (1). Apply the same proof to each scalar term with its own optimal T. This alternative is at least as strong since one may use a common T before optimizing separately, then Cauchy to recover the original debit. It prices arbitrary correlations between orientation, spectral splitting and radius through their joint weighted matrices.

**Finite verification.** [source.py](source.py) and [poly.py](poly.py) independently expand the eight branches minus the right side of (3), with $m=2t-1$, by power conversion and interpolation. Agreement is exact after taking the floors of tensor Bernstein coefficients times $10^{12}$. The variable order is $(x,y,t,v,w)$, degrees $(4,4,5,1,1)$. The PD tests use characteristic signs and leading minors. The second bound of (3) follows from convexity in v and the degree-six [Bernstein estimates](weight.csv) on 32 equal x intervals at both endpoints.

The [tree writer](cover.cpp) and [reader](read.cpp) adapt the floor arithmetic of 145 with eight branches. A ledger byte 0 through 4 splits that dimension into closed halves in preorder. The terminal byte $5+8a+b$ and the next byte t require a nonnegative convex combination with weights $t/256$ for branch a, $1-t/256$ for b, covering the full leaf. The writer floors each midpoint and the reader uses the direct binomial transform rounding down once per coefficient. Seeds have magnitude below $2^{50}$, each binomial sum uses at most $2^5$ total weight, and the terminal weight is $2^8$, safely inside signed 64-bit. Both children are mandatory. The independent reader requires strict positivity, valid tags and weights, and exact end-of-file. The replay also rejects a truncated tree. There are 15,529 visited cells, 7,765 leaves including 5,736 mixed, maximum depth 23, **zero open**, 4,659,000 final coefficient tests. The minimum reader numerator is 42,107,904 over $256\cdot10^{12}$. Numerical SDP exchange supplied only candidate matrices. Their rational values and the independently reproduced bounds suffice.

## 4. Why large splitting cannot remove the anisotropy requirement

Use [40 §6](../../triple/hunt/README.md) with its $Q_*$ the expected mean squared root modulus of XY in unscaled trace-four units. Put $G=E\sqrt{\det X}$, $N=E Z$, $B=E Z^2-uI$, $e=\|C-I_{15}/15\|_{HS}^2$. Matrix norms on four by four matrices use $\tau$. The bounds there give
$$
 Q_*\ge1+u^2/15,\qquad
 Q_*\le\min\{47/7,47/25+36(u-1)^2/25,47/16+9G^2/16\}
$$
when $L\le .94$. In particular $u<10$. They also give
$$
 Q_*\ge1+2u-(1/15+8e)u^2.
$$
Retain the B term in the same calculation. For precision, let $\Delta=E Z\otimes Z-(u/15)(4P-I)$ on the complex tensor square with swap P. Its blocks on symmetric and alternating tensors have squared Hilbert–Schmidt norms c and d with $c+d=16u^2e$. As in 40, $3c\ge2\|B\|^2$. Taking the signed product square trace and completing the square in N gives
$$
 Q_*\ge1+2u-u^2/15+(c-d)/4+4\|N\|^2+4\tau(NB)
 \ge1+2u-(1/15+4e)u^2-2\|B\|^2/3.
$$
Write the eigenvalues $1+R\pm l,1-R\pm j$, $R\ge1$ with $b=(l^2+j^2)/2$. Then $a=R^2+b$ and $\sqrt{\det X}\le R^2-1$. Directly
$$
 \|Z^2-aI\|^2=(l^2-j^2)^2/4+4R^2 b\le4ab.
$$
Thus $\|B\|^2\le4u(u-1-G)$ by Cauchy. This ties the cost of a split direction to the same determinant that governs the upper bound on $Q_*$.

Suppose $e\le1/160$. With $q=1+2u-7u^2/60$, $t=317u/320-1$, both lower bounds imply
$$
 Q_*\ge q+\max\{0,(8u/3)(G-t)\}.
$$
On $[1,2]$ one has $q>47/25+36(u-1)^2/25$. On $[29/8,10]$ one has $q>47/7$. On $[2,29/8]$ one has $q>47/16+9t^2/16$, and the maximum pays at least $9(G^2-t^2)/16$ since $0\le G,t\le u$. The three strict quadratics are concave differences and positive at both ends. This contradicts the upper bounds. Therefore $\operatorname{tr} C^2>1/15+1/160=7/96$, proving (2).

## 5. Adversarial controls and replay

Take the fifteen Pauli edges of [07](../../structure/planes/README.md) in lexicographic order on vertices 0 through 5. Put equal signs on each edge at the word radius $a=2$, with *total* edge weights
$$
 (1-d-10^{-4})/3\quad\text{three times},\qquad d/2\quad\text{twice},\qquad 10^{-5}\quad\text{ten times}.
$$
These give all fifteen eigenvalues of C. For $d=1/50$, $\delta_4=101/10000$. Even the new bound using only rank-four projections is inconclusive. But $b(C)=\lambda_1+\lambda_2+\lambda_3+\sqrt{\sum_{i=4}^{15}\lambda_i^2}$ by the constrained optimum of §1, so (1) excludes the law. This is an actual full-rank control. For comparison its exact price is $53311439057/37500000000$, counting equal edges at the sign-averaged 4.14, distinct incident edges at .14 and disjoint edges at 4.86. [test.py](test.py) computes all 250 cases, with rational enclosures for the square roots. [audit.py](audit.py) independently uses the binary symplectic comparison on profiles, checks all resulting values and bounds, and transforms the three strict quadratic differences to positive coefficients. Both programs check only algebraic consequences of a supplied lift, spectrum and law.

Run here with the software specified in the release instructions and assertions enabled:

~~~sh
set -eu
sh replay.sh > my-cells
cmp replay.log my-cells
python3 -B test.py > my-controls
cmp test.log my-controls
python3 -B audit.py > my-replay
cmp audit.log my-replay
lean -j1 Rank.lean > my-lean
cmp lean.log my-lean
~~~

[Cells](replay.log) · [Controls](test.log) · [Independent replay](audit.log) · [Formal scalar steps](Rank.lean) · [Dependencies](lean.log). The operator positivity, spectral pairing, block expansion and measure arguments are written proofs. Lean covers five scalar implications. The full 5D comparison is computer-assisted. The harmonic criterion is exact for these contraction kernels. The numerical covariance thresholds (2) are sufficient exclusions and are not claimed optimal.
