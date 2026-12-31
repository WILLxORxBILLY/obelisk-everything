# 93 · A finite certificate criterion for the unrestricted equality statement

[26 · cap and index](../../joint/cutoff/README.md) · [34 · insertion](../../boundary/probe/README.md) · [72 · compact action and variance](../../consistency/charge/README.md) · [75 · false finite savings](../../realization/order/README.md) · [83 · approximation rate](../../survivors/adaptive/README.md) · [90 · strict denominator](../compression/README.md) · [92 · joint price](../adversary/README.md)

**Result.** At the lower crossing, *W and D alone minimize* iff one fixed finite exact test A passes and **some finite order** of the marked test B has a strictly positive lower value. A failure by strict saving has a finite witness. If neither strict outcome is certified in the limit, another equality population exists. No assumed separation in the unknown minimum is needed. This resolves the finite stopping issue for uniqueness in principle. Neither the large finite test A nor the positivity required in B has been established.

Previously even if W and D alone minimize, deleting diagonals gives spurious savings at every order and just taking limits cannot certify equality. Here the open neighborhood of their spectra is paid exactly, with all interactions with its complement retained. A single common probe separates the residual problem from both known zeroes. The gap used for this separation is explicit. It is **not** a lower bound for the unknown minimum of B.

## 1. Domain, sign and support

Use [72 §1](../../consistency/charge/README.md), including its transfer of equality. With $\tau=\operatorname{tr}/4$, let Z be all Hermitian $4\times4$ matrices of norm $\|z\|^2=\tau(z^2)=1$, inertia at most two each sign, $t_z=\tau(z)\ge0$. Each physical positive-trace shape is multiplied to trace four, giving X. For finite price reweight its squared-trace probability by $\ell=\tau(X^2)$ and normalize to give the law $\nu$ of $z=X/\sqrt\ell$. Then, using all four product moduli with multiplicity,
$$
 C(z,w)=.215\sum r_i^2-.045(\sum r_i)^2,\quad
 K(z,w)=C(z,w)-.94t_z^2t_w^2,\qquad
 I(\nu)=K(\nu,\nu)=(L-.94)/(E\ell)^2 .
$$
Bilinear notation denotes independent integration. Here L is the trace-four shape price. The physical normalized target is $64(S+(7/172)T)/(1+4(7/172))=.94$. Conversely multiply the compact law by $t_z^2$, renormalize and take $z/t_z$ on positive traces. Zero-trace contributions are nonnegative and strictly positive in aggregate for positive zero-trace mass. Thus negative I gives actual cheaper iid shapes and equality at global minimum zero uses no zero-trace mass. The original mean-trace-one equality requires trace one almost surely. W and D throughout denote the compact versions of the uniform signed five axes and uniform sixteen demicube points of [34](../../boundary/probe/README.md), including all common unitary changes of basis.

The compact minimum $\delta\le0$ is attained. At any minimizer, $K(z,\nu)=\delta$ on the support and K is positive semidefinite on signed masses of sum zero there, abbreviated below as the **support condition**. These follow by first and second variation, extending from bounded densities to atoms by continuity as in [72 §2](../../consistency/charge/README.md). Write $\sigma(q)=E_q K(z,z)-I(q)$. Then $\sigma(q)\ge0$ on such sets and universally $\sigma(q)\le68/25$, since $C\ge0$, $\sum r_i\le4$, $C\le.17(\sum r_i)^2$ and the $t^2$ variance is subtracted.

## 2. A single spectral cut

For descending eigenvalues write $a=\lambda_2$, $b=-\lambda_4$. These are nonnegative, with zero padding. Use the two closed sets
$$
 G=\{a\ge1/2,\ a\ge4b\},\qquad R=\{a\le1/2\ \text{or}\ a\le4b\}.
$$
They cover Z. Overlap causes no problem. A G point has positive trace. Each of its caps in 26 has Haar mass at least $10^{-4}$ because $(a-b)/(a+b)\ge3/5$.

**Uniform marked gap.** For $P=W,D$ in any orientation and every $y\in R$,
$$ K(y,P)\ \ge\ 1/7{,}000{,}000 . \tag{1} $$
In fact put $s=\sqrt2,\sqrt{5/2}$ respectively. On trace-four representatives $X\in P$ we have $\ell_P=1+s^2$. By homogeneity and 34,
$$K(y,P)\ge\min_X\|y-t_y X\|^2/(200\ell_P).$$
This extends to zero trace by approximation, increasing a positive eigenvalue and normalizing. If $t_y\le2/5$, the distance is at least $1-(2/5)\sqrt{7/2}>1/4$. Otherwise $v=t_y(1+s)>9/10$ and $w=t_y(s-1)$ have $v-4w=t_y(5-3s)>1/10$ since $s<19/12$. Each ordered eigenvalue moves by at most twice the normalized distance. Either test defining R thus forces distance at least $1/100$, proving (1).

## 3. Finite rank where it matters

On any support satisfying the support condition, fix an anchor o there. The kernel
$$ H(z,w)=K(z,w)-K(o,w)-K(z,o)+K(o,o) $$
is PSD with continuous Gram vectors h. On any affinely independent list of these vectors the K matrix is strictly positive on nonzero zero-sum vectors. This holds also for C by adding the rank-one term. For every reference plane the sublist whose caps contain it has only nonnegative real product roots, by 26 including rank defects. There C is $.17$ times the Gram of the symmetric squares minus $.26$ times the Gram of exterior squares. Its positive index is at most 100. Thus at most **101** of the affinely independent list can cover any reference plane. Integrating the count, any such list inside G has size at most
$$ M=101\cdot10^4=1{,}010{,}000. $$

For a probability on G supported there and an allowed anchor y, take $o=y$. Matching the means of $(h(z),K(z,y))$ by Carathéodory costs at most **M+1** representatives by the affine dimension bound and compactness of the closed supported G set. This preserves its entire row against **every point on the support including y**, by the formula for H. The same applies to a conditional law drawn from part of G by taking its closure. In particular it preserves its self price and all cross prices, with no accuracy parameter. If y need not be specially retained and the law is stationary at $\delta$, then $K(z,y)$ is affine in h on the support by integrating the identity for H against that law. Only M representatives are needed.

**Test A.** Every actual law on at most M points of G has $I>0$ or is W or D. This is a finite real-algebraic assertion, using unitary equivalence and summing weights at coincidences. To see why it suffices for a global minimizer supported in G, compress as above. Negative price survives. If a zero minimizer compresses to P, then $K(z,P)=0$ on its entire original support. By 34 only points of P can remain. On these points $K$ is a positive multiple of $I_{\rm mat}-\mathbf1\mathbf1^\top/|P|$ by 72, so the original weights too are uniform. This transfer is necessary for a uniqueness assertion about arbitrary measures.

## 4. The residual test with an actual common row

Minimize $I(\nu)$ to define $\gamma$ over laws on Z with one mark $y\in R$, with
$$
 K(y,\nu)\le0,\qquad
 K\ \text{positive semidefinite on zero-sum masses on }\operatorname{supp}\nu\cup\{y\}. \tag{2}
$$
Do not require y to have positive probability. This is compact. Under weak limits, finitely many support points are simultaneously approximated by support points by positivity on each of their open balls. Apply continuity to the signed tests. The example of orthogonal rank-one rays, taking one as y and the other as the sole atom, gives feasibility. Every global minimizer touching R qualifies with any such supported mark. By (1) neither W nor D qualifies, even with a mark of zero probability.

**Test B at order n.** For $n\ge1$ use finite laws with G part of size at most $M+1$ and R part of size at most $2n$, satisfying (2). Treat the two labelled masses separately, allowing either to vanish. Let p be the total R mass. Define
$$
 T_n=\min\left\{I(\nu)-\frac{68}{25n}p^2\right\},\qquad U_n=\min I(\nu)
$$
on this same class. All diagonals are included. The error is charged **only on R times R**. Then
$$
 T_n\ \le\ \gamma\ \le\ U_n\ \le\ T_n+\frac{68}{25n}. \tag{3}
$$
In particular $T_n>0$ rules out every global minimizer touching R. $U_n<0$ constructs a strict iid defeat. All these tests are finite semialgebraic, encoding eigenvalue and product-root multisets with real and imaginary coordinates and multiplicity as in 72. The support condition uses a matrix anchored at y. Unused zero-weight slots can be omitted by a finite union over list sizes. Alternatively keep exact feasibility and replace C in the objective alone by [92](../adversary/README.md)'s lower payment at depth $m\ge3$. The lower value then decreases by at most $(68/25)68/4^m$. This adds to the rightmost error for comparison with true $U_n$. Exact roots suffice in A.

**Proof of the first inequality.** Choose a minimizing pair for $\gamma$. Assign all G points to the first part and the remainder to R. Compress the first part by §3. For $p>0$ let q be the second conditional probability. Write $f(z)=K(y,z)-K(y,q)$, of mean zero. There is a random probability Q on at most two atoms of $\operatorname{supp}q$ with $E Q=q$ and $Qf=0$ in every realization. Use singleton mass on $f=0$. For $f(x)<0<f(z)$ use the packet
$$ Q=\frac{f(z)\delta_x-f(x)\delta_z}{f(z)-f(x)} $$
with mixing measure $(f(z)-f(x))dq(x)dq(z)/\int f_+dq$. Integrating its two coordinates recovers q on both halves, and the formula is unnecessary when the denominator vanishes.

Replace q by the average of n independent packets. The common marked row holds exactly. Every point is from the original closed support and mixed prices match in expectation. Counting repeated slots, the expected increment of I is
$$
 \frac{p^2}{n}\big(E I(Q)-I(q)\big)
 =\frac{p^2}{n}\big(\sigma(q)-E\sigma(Q)\big)
 \le\frac{68 p^2}{25n}.
$$
For $p=0$ the compression is exact. This proves the first inequality of (3) by averaging. The others follow by inclusion and $p\le1$. In particular this argument uses no continuity estimate on the roots at spectral collisions and no unproved independence between angular and spectral marks.

**A stronger computable subtraction.** In $T_n$ one may replace $68p^2/25$ by
$$ p\int_{\rm R\ part} C(z,z)\,d\nu(z). $$
Its expectation under the construction dominates $p^2\sigma(q)$ by nonnegativity of C and subtraction of a variance. It never increases the subtraction. With **three** atoms per packet instead, preserve also $g(z)=\sqrt{\det z}$. One can then subtract just
$$ p\int_{\rm R\ part} C(z,z)d\nu(z)-.14\left(\int_{\rm R\ part}g\,d\nu\right)^2 . $$
Indeed $C(z,w)\ge.14g(z)g(w)$ by AM–GM. To construct these packets, partition the compact support into sets of diameter tending to zero. In each closure match the two means by at most three points by Carathéodory, obtaining finite approximants with the exact global conditional means. Decompose each finite law into vertices of its two-mean weight polytope. Each vertex has at most three positive entries since there are only three linear equations. A weak limit of these laws of packets gives the required decomposition, by compactness, continuity of the constraints and convergence of the barycenters. Thus the determinant charge and the probe are enforced on the **same** draw. No separate relaxation of either pair statistic is used.

## 5. Stopping theorem

* If A passes and some $T_n>0$, any minimizer meeting R is impossible by (2)–(3). Otherwise it is supported in G and §3 gives exactly W or D. Conversely if W and D alone minimize, A passes and the attained $\gamma$ is strictly positive by (1)–(2). Any $n>68/(25\gamma)$ then works. The same result holds with the stronger subtractions and their stated sizes.
* If $\delta<0$, either A has a negative witness or $\gamma=\delta<0$ by stationarity at a residual mark. In the latter case $U_n<0$ for sufficiently large n. Conversely any such actual negative finite law suffices. Report 90 gives a different effective size test for any specified physical saving.
* If no finite negative exists but the first criterion fails, $\delta=0$ and a third equality law exists. If A passes in this situation, $\gamma=0$ is attained. A single failed lower bound at one order does **not** establish such a tie.

A further quantitative constraint follows without computing the minima. Any marked population obeying (2) must be at total variation distance at least $1/(7{,}000{,}000(68/25+47/200))$ from each P, using the convention $\sup_A|\nu(A)-P(A)|$. Indeed $t^2\le1/2$ by inertia and Cauchy, so the row oscillation is at most $68/25+47/200$. The spectral distance in §2 supplies the uniform row gap even when the marked point has arbitrarily small weight.

This route changes the logical role of finite tests. The faster rates of 83 concern approximation without separation of the exact zeros. A finite strict gap for B now follows **if** the claimed uniqueness is true. The unknown size of that gap and the hard finite sign problem A remain real obstructions. The normalized threshold $.94$ and its two attaining configurations are unchanged.

[Exact arithmetic and controls](check.py) · [Independent reconstruction](replay.py) · [Data](bounds.csv) · [Lean scalar checks](Door.lean) · [Proof dependencies](lean.log). The measure, cap and compression arguments are mathematical proofs. The executable controls do not solve A or minimize B.
