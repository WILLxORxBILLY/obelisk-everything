# 22 · The ten words repel every split insertion

[Product pairing](../../geometry/README.md#products-in-indefinite-signature) · [Balanced insertions](../../structure/higher/README.md) · [Local rigidity and normalization](../../support/split/README.md) · [Four-root inequality](../../support/rank/README.md) · [Exact dual](joint.json) · [Replay](replay.py) · [Independent check](crosscheck.py) · [Ledger](ledger.csv) · [Lean](Probe.lean)

**Theorem.** At $\kappa=7/172$, let W be uniform on the ten trace-four shapes $I\pm\sqrt2\,\Gamma_i$ in the two-pair lift, $1\le i\le5$. For every trace-four Hermitian Y in dimension four with at most two positive and two negative eigenvalues,
$$
 \Phi_W(Y):=\mathbb E_{X\sim W} C(X,Y)\ \ge\ C_*=\frac{47}{50}.
$$
Equality holds precisely on W. This includes all orientations, both independent splittings, every multiple-root case and every rank defect. For physical operators use $X/4,Y/4$. With the four eigenvalue moduli of $XY$ denoted by $r_j$, put $M=\sum r_j/4$, $R=\sum r_j^2/4$. In [Report 17](../../support/split/README.md) units,
$$
 C=\frac{43}{50}R-\frac{18}{25}M^2,\qquad
 \iint C=\frac{64(S+\kappa T)}{1+4\kappa},\qquad \lambda=\frac{4\kappa}{1+4\kappa}=\frac7{50}.
$$

**Consequences.** W is a strict local minimum modulo common unitary conjugation in the ordinary weak topology of physical probability measures with mean trace one. No uniform trace, support or moment bound on perturbations is needed. Also a stationary positive-weight candidate of lower price cannot contain all ten words in any one orientation. These are restrictions on a global counterexample. The insertion inequality does not imply that every probability measure has cost at least $47/50$. In particular it does not settle arbitrary insertions at the sixteen-point law D.

The additional information comes from requiring all ten products to use one Y. Five pairs of opposite probes share a determinant. The bivector coordinates then supply coupled second moments across all five axes. We use those two restrictions at separate stages. All decimals in the proof denote exact rationals.

## 1. Keeping the two signs together

Write $\tau=\operatorname{tr}/4$, $A=\tau((Y-I)^2)-1$, $g=\sqrt{\det Y}$. Pad zero slots as necessary and list the eigenvalues as $a_1,a_2,-b_1,-b_2$ with each magnitude pair decreasing. Write $a_{1,2}=1+v\pm h$, $b_{1,2}=v-1\pm k$ where $v\ge1$. Then
$$
 A=v^2-1+(h^2+k^2)/2,\qquad
 m=(a_1b_1+a_2b_2)/2=A-(h-k)^2/2.
$$
The [product lemma](../../geometry/README.md#products-in-indefinite-signature) yields a pairing of the four root moduli with products in $[a_2 b_2,a_1 b_1]$, since each like-index positive-negative magnitude product of X is 1. Their sum is at most $2m$ by their fixed product $\det Y$ and the interval (also when the lower endpoint is zero). For this pairing
$$
 2M^2-R=(r_1r_2+r_3r_4)/2-(r_1+r_2-r_3-r_4)^2/8\le A .
$$
Independently $4M^2-3R\le g$ by the [four-root lemma in Report 19](../../support/rank/README.md#split-spectra-with-determinant-no-larger-than-the-word-value). That lemma itself has no determinant restriction. The geometric mean also gives $g\le M^2$.

Put $H=\tau(XY)$, $L=\tau((XY)^2)$. We have $R\ge L$, $R\ge M^2\ge H^2$ by triangle and Cauchy. Thus
$$
 C\ \ge\ \max\{.14g,\ .14H^2,\ L/2-.36 A,\ .32L-.18g,\ 32H^2/75-43g/150\}.
 \tag{1}
$$
For instance $C=R/2-.36(2M^2-R)$. For the last two bounds use $4M^2-3R\le g$, first eliminating $M^2$, then eliminating R.

Use the real orthonormal Hermitian basis $I,\Gamma_i,i\Gamma_j\Gamma_k$ for $j<k$ under $\tau$. Write
$$
 Y=I+\Gamma(u)+Z,\quad Z=\sum_{j<k} z_{jk}\,i\Gamma_j\Gamma_k,\quad
 s=\tau(Z^2)=\sum z_{jk}^2,\quad A+1=|u|^2+s .
$$
For each axis i let $w_i=\sum_{i\notin\{j,k\}}z_{jk}^2$ and $d_i=|\tau(\Gamma_i Z^2)|$. The square $Z^2$ has just scalar and vector parts. Indeed in the square only disjoint distinct pairs give cross terms, and four distinct generators multiply to the remaining generator up to sign. Hence
$$
 Z^2=sI+\Gamma(D),\qquad D_i=\tau(\Gamma_i Z^2),\qquad |D|\le s ,
$$
the last assertion by positivity. In $D_i$ only pairs avoiding i contribute. The square of that part of Z is positive with trace average $w_i$, giving $d_i\le w_i$. Each coordinate square of Z occurs in exactly three $w_i$.

For a uniform axis write $x=\sqrt2 |u_i|$, $w=w_i$, $d=d_i$. Choose the sign for which $H_+=1+x$ and put $H_-=1-x$. Direct expansion gives
$$
 L_\pm=2(1\pm x)^2-A+2B_\pm,\quad
 B_\pm=2w\pm\sqrt2\,\epsilon D_i,\quad B_+\ge B=2w-1.415d\ge0 ,
$$
where $\epsilon$ is the chosen sign. Indeed $\tau(\Gamma_i Y^2)=2u_i+D_i$ and $\tau(\Gamma_i Y\Gamma_i Y)=1+2u_i^2-|u|^2+2w-s$. The [Pauli check](crosscheck.py) verifies these polynomials coefficientwise. We have the simultaneous restrictions
$$
 0\le d\le w\le s,\qquad x^2\le2(A+1-s),\qquad
 \mathbb E x^2=.4(A+1-s),\qquad \mathbb E w=.6s,\qquad
 \mathbb E d\le s/\sqrt5\le .448s . \tag{2}
$$

For the average of the two prices on this axis, (1) gives the following four lower bounds
$$
\begin{aligned}
 P&=.14(1+x)^2,\\
 Q&=.36(1+x)^2-.22A+.36 B,\\
 J&=.57(1+x^2)+.86x-.43 A+B/2,\\
 O&=1+x^2-.86 A+2w .
\end{aligned}\tag{3}
$$
For P, pair the minus lower bound $.14g$ with the plus mixture of the last bound in (1) and $.14H_+^2$, weights $21/43,22/43$. For Q, pair $.14g$ with the plus mixture of the fourth and third bounds, weights $7/9,2/9$. Both eliminate g exactly because it is common to both signs. For J use the third bound at plus and $.14H_-^2$ at minus. For O use the third at both with $B_++B_-=4w$.

## 2. Exact reduction and contact interval

Averaging O gives $\Phi_W\ge1.4-.46 A+.8s$. Also $C\ge.14R$ and the average L is $2.8-.2A+1.6s$. Thus $\Phi_W\le.94$ requires
$$
 A\ge1,\quad 0\le s\le U(A)=\min\{23(A-1)/40,\ 49/20+A/8\}.
 \tag{4}
$$
The second cap is slightly enlarged outwards. Averaging $C\ge.14(L+4H^2)/5$ gives $\Phi_W\ge .14(7/5)(1+(A+1)/5)$, strictly above $.94$ at and beyond $A=18$.

Let $t=A-1\in[0,2/5]$, $F=\max(P,Q,J,O)$. Then
$$
 F\ge .14+(1-.215t)x^2,\qquad
 F\ge .14+(1-.162t)x^2\quad\text{if } x\le2+t/4 .
$$
For the latter bound use P up to $x=1/4$. Above that, dropping $B/2$ from J leaves excess $.43x(2-x)+t(.162x^2-.43)$. Up to $17/10$, $x(2-x)\ge7/16$. From $17/10$ to 2 both terms are nonnegative. Above 2 use $2-x\ge-t/4$ and $.162x^2-.43-.43x/4>0$. For the first bound only $x\ge2$ remains, where O suffices.

If $s\le t/2$, (2) gives $\mathbb E x^2\ge.8+.2t$. Otherwise $x^2\le4+t$ so $x\le2+t/4$, and $\mathbb E x^2\ge.8+.17t$ by (4). For $t>0$ these two estimates respectively give strictly positive excess
$$
 .028t-.043t^2,\qquad .0404t-.02754t^2 .
$$
If $t=0$, (4) forces $s=0$ and $x\le2$. The excess of J over $.14+x^2$ is $.43x(2-x)$. Equality requires every x in $\{0,2\}$, hence exactly one nonzero coordinate of u with magnitude $\sqrt2$. Conversely W has the asserted price on each of its points.

## 3. Finite exact certificate for the rest

Only $7/5\le A\le18$, $0\le s/U(A)\le1$ remains. The two pieces of U meet at $121/18$. The [certificate](joint.json) recursively partitions this rectangle with rational cuts, none of the 33 leaves straddling that junction. In each leaf $[a,b]\times[l,h]$ we exhibit $p,q,r$ with $r\le0$, and an intercept $T(A)$ affine between supplied endpoint values. We verify
$$
\begin{aligned}
 F &> p x^2+q w+r d+T(A),\\
 .4p(A+1-s)+.6qs+.448rs+T(A)&>.94 .
\end{aligned}\tag{5}
$$
Averaging the first inequality and applying (2) proves strict excess by the second. The second is affine in A at both $s=lU(A),hU(A)$, and affine in s at each A. The four corners suffice. The same test ensures the supplied positive x cap covers $\sqrt{2(A+1-s)}$.

On each of 48 equal x intervals per leaf, the first inequality uses a fixed convex combination of $(P,Q,J,O)$. After subtracting the right side, it suffices to test both endpoints in A and the three vertices $(w,d)=(0,0),(hU(A),0),(hU(A),hU(A))$. Indeed, for fixed x the difference is affine in these three coordinates. At each such vertex the difference is quadratic in x. For endpoints $x_0,x_1$ and midpoint $x_m$ the coefficients
$$
 f(x_0),\quad 2f(x_m)-(f(x_0)+f(x_1))/2,\quad f(x_1)
$$
are all positive. Their Bernstein weights $(1-v)^2,2v(1-v),v^2$ sum to one on the unit interval. This includes every boundary.

[Replay](replay.log) verified 28,512 positive coefficients and 132 strict average tests. The least margins respectively are
$$
 \frac{29552669012052451}{384000000000000000000},\qquad
 \frac{112763}{1464843750}.
$$
Both occur on $121/18\le A\le4075/576$, $3/4\le s/U(A)\le1$. An [independent calculation](crosscheck.log) flattens the partition, checks area and disjoint interiors, eliminates the triangle by minimizing its linear slopes directly and obtains the identical least margin by endpoint minimization. The residual quadratic has nonnegative linear term, so on $x\ge0$ it either increases or is concave.

The JSON branches have form $[\text{axis},\text{cut},\text{left},\text{right}]$ with axis A or s (the latter denotes the ratio). A leaf stores the four rational boundaries and $[D,[p,q,r,T(a),T(b)]D,10^4 x_{\max},D\cdot\text{mixtures}]$ as integers for the proof data. [Discovery](discover.py) uses floating linear programming to suggest coefficients. Only the supplied rational data and exact replay enter the proof. Run the following from this directory with Mathlib on the Lean search path.

~~~sh
python replay.py
python crosscheck.py
lean -j1 Probe.lean
~~~

The first uses only the Python standard library and regenerates [ledger.csv](ledger.csv). The second requires SymPy. The [Lean checks](lean.log) cover the scalar spectral implications, sign combination, caps, contact interval, growth, Bernstein positivity and final weak-neighborhood comparison. The matrix lemmas, certificate traversal and measure argument are not formalized in Lean.

## 4. What this excludes for one common law

First, let a normalized law $\nu$ have support containing an oriented copy of all ten words, and potential equal to its own cost c at each of these words. Then
$$
 c=\int\Phi_W(Y)\,d\nu(Y)\ge C_* .
$$
Equality forces support in W. Within W all off-diagonal prices equal $.14$ and each diagonal price is $8.14$, so the ten equal potentials force uniform weights. This applies in particular to the stationary finite alternative of [Report 19](../../support/rank/README.md) when its positive-weight points contain W. No assertion about a law merely permitted to use those points is needed.

For insertion of a physical atom of trace $t>0$ and normalized shape Y, restore mean trace by common scaling. Half the derivative of cost at W is
$$
 t^2(\Phi_W(Y)-C_*)+(t-1)^2 C_* .
$$
At nonpositive trace the same expansion before normalization gives the nonnegative raw cross cost plus $(1-2t)C_*>0$. Thus only existing trace-one words have zero first derivative. The integrated form also applies to finite-price admixtures with finite cross cost. Strict local minimality requires more because insertion into the support itself can have zero derivative.

To prove the weak statement, suppose physical laws tend weakly to W in physical units with cost at most $C_*$. On positive traces reweight each law by $t^2$ and project to trace-four shapes. Denote the resulting **unnormalized** masses in and outside fixed small shape balls around W by m and f. Take the balls within the neighborhood of [Report 17, Theorem 1](../../support/split/README.md#precise-statements). Nonpositive trace terms can be discarded for lower bounds. Then $m+f\ge1$ by Jensen and the mean trace. In fact both masses are finite. For any normalized-shape probability with bounded support, independent samples give
$$
 \mathbb E C(X,Y)\ \ge\ .14\,\mathbb E\tau(XY)^2
 \ \ge\ .14\,\tau((\mathbb E X)^2)^2\ \ge\ .14 .
$$
Apply this bound to truncations of the weighted law on bounded shapes and bounded original traces, then use monotonicity of the nonnegative pair integral. The same estimate controls remote self cost by $.14 f^2$.

The near self cost is at least $C_*m^2$ by Report 17. Weak convergence of physical measures gives $\liminf m\ge1$ by restricting to trace close to one and shapes near each word, then shrinking the trace interval. Consequently $m\to1$, $f\to0$ by the two self bounds. The normalized near laws converge weakly to W by the same lower bound on every smaller ball around each word and convergence of the total near mass.

Their potentials on the remote set are eventually at least $C_*+\eta$ for some fixed $\eta>0$. On every bounded closed remote set this follows by continuity on compact products and the strict insertion inequality above. At infinity use $.14(L+4H^2)/5$. Its near-law average is a quadratic form in Y whose coefficients tend to those at W. The latter bound grows with a strictly positive quadratic coefficient in $\|Y-I\|^2$, as in Section 2. This gives uniform coercivity.

For $f>0$, eventually $C_*f<2m\eta$, so the full cost is bounded below by
$$
 C_*m^2+2mf(C_*+\eta)=C_*(m+f)^2+f(2m\eta-C_*f)>C_* .
$$
If $f=0$ equality requires $m=1$, so equality in the trace bound forces trace one almost surely, and Report 17 gives the common unitary. This proves the weak local claim by the sequential characterization on the finite-dimensional physical space. The argument uses independent draws from the same law for both the self and cross terms.

## 5. Uniform growth against arbitrary normalized insertions

In the normalized Hilbert–Schmidt norm $\|Y\|^2=\tau(Y^2)$ the following nonsharp global bound holds, using the *same* rational dual
$$
 \operatorname{dist}(Y,W)^2\le 100000\,\Delta,\qquad \Delta=\Phi_W(Y)-.94.
$$
This is distance to the finite set of words in the **given** orientation. In particular the price of any independent admixture against the ten words controls its integrated squared distance to the support. It does not control the masses on the words.

Write $r=\max_i x_i$, so squared distance is $4+t-2r\le A+3$ for $t=A-1$. At $A\ge18$ the coercive bound in Section 2 gives $\Delta\ge (A+3)/100000$. In the middle interval if $\Delta\le(A+3)/100000$, the derivation of (4) gives $s\le U(A)+(A+3)/80000$. Indeed the second cap was rounded up by $1/280$ and the possible excess in price is at most $.00021$, less than $.14(1.6)/280$. The [second checker](crosscheck.py) run as `python crosscheck.py --growth` uses this enlarged cap for the same partition in A and the new ratio. At each endpoint in A it adds the smaller average margin for the two ratios to each polynomial minimum and subtracts $(A+3)/100000$. The [least result](growth.log) is strictly positive. Interpolating the sum before minimizing gives the contradiction on the entire interval, by the same affine argument as Section 3.

For $t\le.4$ we show the stronger constant 420. The O estimate gives $.8s\le\Delta+.46t$, so $t\ge-3\Delta$. We also have $t\le100\Delta$. This is automatic for $t<0$. For $0\le t\le.4$ and $s\le t/2$, use the first excess bound in Section 2. For $s>t/2$ use the second bound with $\mathbb E x^2\ge.8+.17t-1.25\Delta$ instead, giving $1.5\Delta\ge .0404t-.02754t^2$. Thus $s\le58.75\Delta$. Now J gives $.86\,\mathbb E x\le .344+\Delta+.202t+.228s$. Since $r\mathbb E x\ge\mathbb E x^2$,
$$
 .344(2-r)\le r(\Delta+.202t+.228s)-.344(t-s).
$$
If $r\ge2$ the conclusion follows from the bound on t. For $r\le2$ and $t\ge0$ the right side is at most $2\Delta+.06t+.8s\le55\Delta$. For $t<0$ it is bounded by $2\Delta-.344t+.8s<55\Delta$ when $\Delta>0$. This yields $4+t-2r\le(100+110/.344)\Delta<420\Delta$ away from equality, as claimed.
