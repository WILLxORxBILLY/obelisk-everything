# 45 · Three symmetric powers exclude a mixed singular sector

[Normalization](../../support/mixed/README.md) · [Ordered root pairing](../../geometry/README.md#products-in-indefinite-signature) · [Tail control](../../boundary/coupling/README.md#4-arbitrary-measures-and-ordered-flags) · [Rooted method](../../triple/caps/README.md) · [Primary certificate](check.py) · [Ledger](cells.csv) · [Independent replay](replay.py) · [Lean controls](Split.lean)

## 1. Result at the crossing

Use the trace-four shapes of Report 35 with eigenvalues $1+R\pm p,1-R\pm q$, where $R\ge1$, $0\le p\le R+1$ and $0\le q\le R-1$. Write
$$
 M_X=\operatorname{tr} X^2=4(1+a),\quad U_X=(R+1+p)(R-1+q),\quad
 g_X=\sqrt{\det X},\quad w_X=\sqrt{M_Xg_X}.
$$
M here is a single-matrix norm square, distinct from the product mean modulus in Report 42 and from the physical size T. At $\kappa=7/172$ normalize $L=64(S+\kappa T)/(1+4\kappa)$, so W and D both cost $.94$.

**Theorem.** For every law with $a\ge15/8$ almost surely,
$$
 \boxed{L\ge .9401-.192(\mathbb E w)^2.}
$$
In particular **every singular law in this range costs strictly more than W and D**. The same strict exclusion holds under $(\mathbb E w)^2\le1/2000$, even with full-rank points and arbitrarily different spectra, orientations, masses and correlations. For example set $R=3/2$ or $5/3$, $p=0$ and $q=R-1-10^{-12}$. These two full-rank marks straddle $a=5/2$. They satisfy $12<M<17$, $g^2<10^{-11}$ and $w^2<17/250000$. Any joint law supported on their unitary orbits passes the strict exclusion. One may also take $q=R-1$ at either mark.

For physical measures of mean trace one, apply these statements to the **positive-trace** shapes scaled by four divided by trace, under the normalized squared-positive-trace weighting. Multiply the lower bound by the square of that total weight, which is at least one. Omitted nonpositive-trace contributions are nonnegative. Finite price gives finite weight and finite mean $M$ by [Report 35 §4](../../boundary/coupling/README.md#4-arbitrary-measures-and-ordered-flags). We give the more general test below with no lower cutoff on $a$. Neither test proves unrestricted optimality. At the balanced contacts the determinant payment is too large.

## 2. The joint spectral test

All decimals in formulas denote exact rationals. Put
$$
 A=.03986,\quad B=.0066,\quad E=.01818,\quad c=.33,\quad k=.01875,\quad j=.00838,
 \qquad F(u)=k/u-j/u^2.
$$
Set $H_X=\operatorname{tr}\operatorname{Sym}^3 X=8+3M_X+2R(p^2-q^2)$ by Newton's identities. Use
$$
 D_X=\min\{.09/M_X,F(\max\{1.5,U_X\})\}
$$
if $H_X\ge0$ and zero otherwise. With $x=.195,y=.01,z=.18$, let
$$
 P=4x^2+10y^2/B+20z^2+E,\qquad
 b_X=8x(.19964-.843D_X)+2y(8+M_X/2)+2z\sqrt{D_X}H_X-P .
$$

**General bound.** $L\ge\mathbb E b-.192(\mathbb E w)^2$, with $b\ge.9401$ for $M\ge23/2$. A joint law with some smaller radii can therefore be tested by the same expectation. No distribution on the marks is stipulated.

To prove the bound use the actual pair price $C=.215\sum r_i^2-.045(\sum r_i)^2$ on ordered moduli $r_1\ge\cdots\ge r_4$ of the eigenvalues of $XY$. Define the Hermitian feature in the direct sum of the first three symmetric powers by
$$
 V_X=\left(\sqrt{A-cD_X}\,X,\sqrt B\operatorname{Sym}^2 X,\sqrt{D_X}\operatorname{Sym}^3 X\right).
$$
The key pair estimate is
$$
 C_{XY}+E+.192 w_Xw_Y\ \ge\ \langle V_X,V_Y\rangle .\tag{1}
$$
Assume this for now. Independent draws give $L+E+.192(\mathbb Ew)^2\ge\|\mathbb E V\|^2$. Take the tangent to the squared norm at $J=(xI_4,(y/\sqrt B)I_{10},zI_{20})$. Its squared norm is $P-E$. The trace of the quadratic block before scaling is $8+M/2$. Moreover $\sqrt{A-cD}\ge.19964-.843D$ by checking both endpoints of $[0,F(1.5)]$ and using concavity. Thus $2\langle J,V_X\rangle\ge b_X+P>0$ and the tangent gives the assertion. Integrability follows from $D\le.09/M$, $g\le M/4$ and finite mean M.

**Rooted strengthening.** Use the exact surplus $e_X=C_{XX}+E+.192w_X^2-\|V_X\|^2\ge0$. For any finite law let $m_X$ denote the atom mass and $Z_X=\mathbb E_Y C_{XY}$. Every nonnegative test f satisfies
$$
 \mathbb E [(Z-m e)f^2]+E(\mathbb E f)^2+.192(\mathbb E fw)^2
 \ \ge\ \|\mathbb E fV\|^2
 \ \ge\ \frac{(\mathbb E f(b+P))^2}{4(P-E)}.\tag{2}
$$
Indeed the graph square $\mathbb E C_{XY}(f_X-f_Y)^2/2$ is nonnegative and the diagonal of the weighted pair surplus pays the subtraction, as in [Report 42](../../triple/caps/README.md). The second step is projection on J. In a finite stationary witness $Z=L$ on the support. The test can select a cap, a spectral interval or both, with all cross costs inherited from the same law. The [finite reduction](../../support/rank/README.md#reduction-to-stationary-supports) makes this a necessary test for a strict improvement. The unconditional bound above uses no stationarity.

## 3. Two simultaneous caps on the cubic coefficient

Let $d=\sqrt{D_XD_Y}$ and $s_4=\sum r_i$. Triangularization and Hilbert–Schmidt Cauchy give $s_4\le\sqrt{M_XM_Y}$ by summing the absolute diagonal entries of the triangular product. Hence $ds_4\le .09$. The [ordered pairing inequality](../../geometry/README.md#products-in-indefinite-signature) gives $r_2r_3\le U_XU_Y$ including singular factors by continuity. Put $u_i=\max(1.5,U_i)$ and $u=\sqrt{u_Xu_Y}$. Since
$$
 (ku-j)^2-(ku_X-j)(ku_Y-j)=kj(\sqrt{u_X}-\sqrt{u_Y})^2,
$$
we have $d\le F(u)$ even for different marks. The larger root $l$ of $l(k-l)=jd$ obeys
$$
 k-2j/3\le l\le k,\qquad d\sqrt{r_2 r_3}\le du\le l .
$$
Indeed $F$ decreases on $[1.5,\infty)$, and $du^2-ku+j\le0$. This is the key to mixing radii without an independent angle law.

Write $h_i$ for the complete homogeneous polynomial of degree i. On the first three moduli alone with $s=r_1+r_2+r_3$ we prove
$$
 .215\sum_{i=1}^3 r_i^2-.045s^2+E\ \ge\ (A-cd)s+B h_2+d h_3.\tag{3}
$$
This suffices. Adding $r_4$ costs at worst $.09s_4r_4$ on the left. On the right $h_i$ increases by $r_4 h_{i-1}(r_1,\ldots,r_4)\le r_4s_4^{i-1}$. Total loss is at most
$$
 [.09+B+.09+A/8]\sqrt{M_XM_Y}\,r_4 \le .192 w_Xw_Y,
$$
using $M\ge8$ and $r_4\le\sqrt{g_Xg_Y}$. For all four roots the trace of each symmetric power of $XY$ is bounded above by its modulus polynomial, by triangularization even with Jordan blocks. Also $\sqrt{(A-cD_X)(A-cD_Y)}\le A-cd$ by Cauchy. Functoriality gives (1).

## 4. Exact verification of (3)

If $d=0$, then $e_2\le s^2/3$ and $(2/75-2B/3)s^2-As+E>0$ by the discriminant. Otherwise scale the three roots by d and write $v=ds$, $t=dr_1$, $h=d\sqrt{r_2r_3}$. The slack of (3) times $d^2$ equals
$$
 N-\alpha(h^2+t(v-t))-th^2,\quad
 N=(.17-B-v)v^2+Ed^2-(A-cd)vd,\quad \alpha=.43-B-2v>0 .
$$
Here $0\le v\le.09$, $h\le l$ and $2h\le v-t$.

* For $v\le3l$, the elementary quadratic and cubic are at most $v^2/3$ and $v^3/27$. Certify $N-\alpha v^2/3-v^3/27$. On $v\le3l/100$ use $4E(2/75-2B/3-k/90)>A^2$ directly.
* For $3l\le v\le4l$, the largest payment occurs at $(v-2l,l,l)$. If $t\le v-2l$, put $h=l$ in the payment. Its increase on moving t to $v-2l$ is $(v-2l-t)(\alpha(2l-t)+l^2)\ge0$. If $t\ge v-2l$, put $h=(v-t)/2$. Both elementary functions decrease with t for $t\ge v/3$. Certify $N-\alpha(2vl-3l^2)-(v-2l)l^2$.
* For $4l\le v\le.09$, put $h=l$ and maximize the quadratic over unrestricted t. Certify $4\alpha(N-\alpha l^2)-(\alpha v+l^2)^2$ by completing the square.

Use affine parameters for l on its whole interval and v on each stated range, with $d=l(k-l)/j$. The three resulting polynomials are the first three blocks in the ledger.

## 5. No angular input to the one-point bound

At $M\ge150$ the first two terms of $b+P$ alone suffice. For $23/2\le M\le150$, put $s=\sqrt M$. We have $R\le s/2-1/s$ by squaring. Thus
$$
 H\ge H_*=8+3s^2-(s-2/s)(s/2-1-1/s)^2>0 .
$$
For the sign, on $3.39\le s\le13$ the ratio $(s/2-1-1/s)^2/s$ increases to less than 3. The norm branch $D=.09/M$ follows by certifying $s^4(b-.9401)$ with $H_*$ on this enlarged interval.

For the other branch, choose $u\in[1,R]$ uniquely by $4u^2+2(u-1)^2=4R^2+2q^2$. Replace $R,q$ by $u,u-1$ at fixed M and p. This weakly decreases H, since
$$
 u(u-1)^2-Rq^2=(R-u)(2R(R+u)-(u-1)^2)\ge0.
$$
It increases U weakly. Indeed $(u-1)^2\ge q^2$ and
$$
 (u-1)^2-q^2=2(R-u)(R+u)\le (R-1-q)(R-1+q),
$$
so $2(u-1)\ge R-1+q$ for the coefficient of p. For the constant term use
$$
 (R-u)(3(R+u)-2)=(R-1-q)(R-1+q).
$$
Thus $2(u^2-1)\ge(R+1)(R-1+q)$ follows if $2q\le R+5-2(R+1)/(R+u)$. For $q\le4$, use $2q\le R+3$ and $u\ge1$. For $q>4$, we have $u\ge1+q>5$, $5<R<7$ and $q<17/4$ by $4(q+1)^2+2q^2\le146$. Then $2(R+1)/(R+u)\le4/3$ and $2q<8.5< R+5-4/3$. No assumption on admissibility of the replaced p is required.

For fixed positive H and M, b is increasing in D on this range by differentiation ($H\ge8$, $D<.01$). Thus it suffices to test the replacement. If the new $U\le1.8$ then $F(1.8)>.09/(23/2)$ so the norm branch applies. Otherwise put $K=kU-j$. The final polynomial is
$$
 (2zH)^2 K U^2-
 \big[(.9401+P-2y(8+M/2)-8x\cdot.19964)U^2+8x\cdot.843 K\big]^2 .
$$
Nonnegativity suffices since the first unsquared term is positive. Use $1\le u\le6$, $0\le p\le9$ covering $M\le150$ by the defining formula. Only rectangles strictly below $U=1.8$ or strictly above $M=150$ may be skipped.

## 6. Verification boundary

Run from this directory with Python, SymPy and python-flint. Run Lean in the repository Mathlib environment.

```sh
python check.py
python replay.py
lean -j1 Split.lean
```

[Primary](check.log) converts exact rational power coefficients to tensor Bernstein form and bisects alternating axes, L for lower and R for upper. The [independent verifier](replay.log) rebuilds each polynomial by rational value interpolation directly on the leaf rectangle, checks the full binary partitions and verifies the exact minimum coefficient recorded on every leaf. Both pass all 250 leaves. These are polynomial controls, not a cover of every admissible law by the final strict criterion. [Lean](lean.log) checks the coefficient identities, scaled reduction, quadratic maximizations, replacement algebra, tangent, small corner and strict margin. The ordered pairing theorem, measure argument and polynomial ledger remain outside Lean. No native comparison or selection law supplies the spectral price or any mark distribution.
