# 64 · The exact price of losing the third draw

[THIRTEEN §2](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/THIRTEEN.md) · [Its finite grid](https://github.com/WILLxORxBILLY/obelisk-everything/blob/b0e26f1e063d2b4ca9edaa0542a6c85f9ccc8c00/finster-20261230/thirteen/wall/equal_radii.py) · [14, corrected harmonic proof](../../support/triples/README.md) · [41, independent draws](../../triple/rooted/README.md) · [60, local sharp constant](../../closure/sharp/README.md) · [61, exact mixed slices](../slice/README.md)

**A pair can satisfy every spectral inequality, every continuous positive semidefinite kernel test and all conditional tensor identities through degree three, and still underprice both contenders.** This happens even for full-rank unequal spectra with arbitrary mixing of nearby spectral types. The following theorem optimizes the entire balanced conditional relaxation, gives all its minimizing angle statistics and determines the exact first degree that detects their failure on triples. It explains why refining exterior-cube bounds on individual pairs cannot finish the lower endpoint.

## 1. Two different minima with the same conditional moments

Use $\beta=4\kappa/(1+4\kappa)$ and the trace-four shape normalization in [16](../../support/codes/README.md). For moduli r of product eigenvalues the normalized price per pair is
$$
 C=(1-\beta)\overline{r^2}-(1-2\beta)\bar r^2,\qquad L=E C=64(S+\kappa T)/(1+4\kappa)
$$
on the corresponding physical trace-one representatives. Take balanced shapes $I+\sqrt a H(n)$, $a\ge1$, n a simple unit bivector. Use an exchangeable pair, with **independent radii** of the same arbitrary law. Conditional on the first shape and second radius require for $m=n\cdot n',d=|n\wedge n'|$
$$
 E m=E m^3=E md^2=0,\qquad E(m^2+d^2/3)=1/5 .\tag{1}
$$
One may also impose nonnegative expectation of every continuous PSD kernel (when integrable). A fixed Clifford star identifies n with a direction on $S^4$ and then $d=0$. Arbitrary planes and dependence of the angular distribution on radius are allowed subject to (1).

**Theorem.** For $7/50\le\beta\le2/5$ put
$$
 l_*=\begin{cases}
 (15\beta-\sqrt{15(8\beta-1)})/(15-45\beta)&\beta<1/5,\\
 0&\beta\ge1/5 ,
 \end{cases}\qquad
 F_\beta(l)=\beta\left(\frac{1+l}{1-l}\right)^2+
 \frac{4(1-5l^2)}{5(1-l)^2(1+3l)} .
$$
The relaxed minimum is $F_\beta(l_*)$. Except for the extra upper tie it forces $a=2/(1-l_*)$ constant, $d=0$, and the following conditional masses at $1,-v,l$ with $l=l_*$:
$$
 v=\frac{1+l}{1+5l},\qquad
 x=\frac{1-5l^2}{10(1-l)(1+3l)},\quad
 y=\frac{(1+5l)^3}{10(1+3l)(1+2l+5l^2)},\quad
 z=\frac4{5(1-l)(1+2l+5l^2)} .\tag{2}
$$
At $\beta=2/5$ also allow $a=1,d=0$ with (1). Within the stated relaxation these conditions are sufficient. Conversely with **independent shapes** under (1) the exact minimum on the whole interval is $.8+\beta$. W alone attains it up to common unitary, with D also at the left and centered isotropic star projection laws satisfying (1) also at the right. There is no mixture of the two radii in either equality statement. Outside the interval D or the radius-one signed axes undercut W, already in the independent class.

At $7/172$ the pair value is $(379-3\sqrt5)/400$, at $l_*=(7-2\sqrt5)/29$. The shortfall is $3(\sqrt5-1)/400$. It persists exactly up to $\kappa=1/16$ (strictly below that endpoint). At $\kappa=.06,l=1/200$ the shortfall is $88372/1246045465$. The radius coordinate $\sqrt{199/400}$ is absent from the finite equal-radii grid in THIRTEEN. A grid result there does not extend to the continuum. Near D from the left the pair envelope has slope $9/64$ in l at $1/5$, giving a **linear saving**, whereas Report 60 proves the sharp **positive quadratic penalty** $2027/1920$ in its shrinking band for independent draws, even allowing arbitrary balanced orientations and weights. The supplied action and the sampling assumption play different roles.

### Proof

For radii a,b write $w=\sqrt{(a-1)(b-1)}$, $D_0=\sqrt{ab}\ge1+w$ with equality only at equal radii. The two-block identity in 16 gives $\beta w^2$ plus the average of $f(c)=[(1+D_0 c)^2-w^2]_+$ at $m\pm d$, plus a nonnegative variance term. Convexity permits replacing this average by the synthetic distribution c with masses $2/3,1/6,1/6$ at $m,m+d,m-d$. Its conditional moments are $0,1/5,0$. When $w\le1$ dropping the clip gives at least
$$1+(1+w)^2/5-(1-\beta)w^2.$$
This strictly concave expression minimizes at an endpoint, with $w=0$ tied only at $2/5$. At equality the underlying quadratic Jensen gap forces $d=0$.

When $w\ge1$, the clipped function of $D_0 c$ is nondecreasing along either ray from zero. Set $D_0=1+w$ in the lower bound and put $l=(w-1)/(w+1)$. A positive mean of the resulting clip makes that reduction strict if radii differ. After dividing by $(1+w)^2$ use
$$
 (1+c)(c-l)_+\ge 2(c+v)^2(c-l)/(1+v)^2 .
$$
For $c\ge l$ the difference after factoring out $(c-l)/(1+v)^2$ is $(1-c)(1+2c+2v-v^2)$. Below l the sign suffices. Taking moments gives exactly $F_\beta(l)$ after restoring scale and baseline. Now
$$
 F_\beta(l)-(.8+\beta)=\frac{4l[5\beta(1+3l)-3l^2-1]}{5(1-l)^2(1+3l)} .
$$
The bracket is nonnegative on $[.2,.45]$ by concavity and the two endpoint tests at $.14$. For $l\ge.45$ the baseline $\beta w^2$ alone is strictly larger. On $[0,.2]$ the derivative has the sign of $5\beta(1+3l)^2-15l^2-1$. At $.2$ this is strictly positive. For $\beta<.2$ it is negative at zero and has the single indicated crossing in this interval. For larger $\beta$ compare with $\beta=.2$. This proves the minimum and excludes $l=.2$ even at the lower tie of the true problem.

The sharp cubic forces the three contacts in (2), with those masses by the first two moments. If $d>0$ the three synthetic values would form an arithmetic progression. This requires $2l=1-v$, possible only at 0 or $.2$, and the $w=1$ quadratic case already gives strictness at 0. All minimizing pairs therefore have equal radii. Independence of radii forces a constant by applying the condition to a set and its complement. For attainment choose a uniform star anchor and a uniform second direction at the chosen latitude (2). Exchangeability follows from rotational invariance. Nonnegativity on **all** continuous PSD kernels follows from the corrected harmonic proof in [14 §Pair](../../support/triples/README.md#where-the-order-count-comes-from), whose coefficients and tails are [replayed here](harmonic.log). At 0 and $.2$ one can also rotate the true W or D pair. The independent assertion now follows by [41](../../triple/rooted/README.md) at the lower endpoint, the equality classification of [11](../../structure/shell/README.md) on each remaining single radius at the upper endpoint, and affine interpolation. For physical trace factors apply the positive-trace reduction of [15](../../support/mixed/README.md) to independent draws, imposing (1) on the normalized law. Equality requires trace one.


## 2. A sharp degree theorem for the third draw

Fix $0<l<1/5$ and the rotational star pair (2). The conditional tensors through degree three of the second unit vector equal those for independent uniform sampling. Indeed in the orthogonal four-space the transverse component at latitude m has zero odd moments and covariance $(1-m^2)I/4$. Substitution of the three moments gives the assertion. At degree four, $E m^4=(1+l-4l^2)/(5(1+5l))>3/35$ by the positive [coefficient check](proof.csv). Higher harmonics can thus distinguish the two distributions but cannot rule the pair out by PSD positivity.

Ask for a triple of vectors with this exact pair marginal on all three edges, matching the joint polynomial moments of three independent uniform points. Degree refers to vector coordinates, with pair marginals imposed separately. Take exchangeable triples, which costs nothing by symmetrization.

* Matching through degree **two in each argument** is always possible. Matching through degree **three in each** is impossible.
* For a **total** degree cutoff the first impossible degree is exactly
$$
 \begin{cases}6,&0<l<(\sqrt{41}-4)/25,\\
 8,&(\sqrt{41}-4)/25\le l<1/5.
 \end{cases}
$$
At the relaxed minimum at $7/172$ it is six. At the rational split fixture below it is eight.

**Proof of impossibility.** Write A,B,C for the three cosines and $n=-v$. Edges with value one identify vertices. Three edges n are impossible since $v>1/2$. Matching $E[A^j B]=0$ and $E[A^j BC]=E[A^{j+1}]/5$ for $j=0,1,2$ is required by the degree-three-per-argument test, using the covariance of the third draw. Lagrange interpolation on the three angles gives
$$ E[B\mid A]=0,\qquad E[BC\mid A]=A/5. $$
When $A=1$ this forces the row masses (2) since $B=C$. In particular $P(B=1\mid A=n)=x$ by exchangeability. Now on $A=n$, $(B-l)(C-l)$ can be nonzero only for $(1,n)$ or $(n,1)$. Its mean must be both $-2x(1-l)(v+l)$ and $l^2-v/5$. But
$$
 l^2-v/5+2x(1-l)(v+l)=-\frac{2l(1-5l)(5l^2+4l+1)}{5(1+3l)(1+5l)}<0 .
$$
This is a degree-eight obstruction in total.

**Sharpness.** Use masses **per ordered pattern** as follows, with every distinct permutation included once.

| pattern | 111 | 1nn | 1ll | nnl | nll | lll |
|---|---:|---:|---:|---:|---:|---:|
| mass | p | q | r | t | h | g |

These exhaust the possible Gram matrices. The only doubtful one is nnl, whose determinant $(1-l)(1+l-2v^2)$ has sign $25l^2+8l-1$. For nll use $(1+v)(1-v-2l^2)>0$. Realize each feasible Gram in three dimensions, then apply a common uniform rotation in five dimensions. The pair marginal is fixed by the cosine distribution. To see why scalar matching suffices for all coordinate monomials, average over a uniform orthonormal basis. Integrate the last used axis conditionally on preceding ones. Odd moments vanish, even moments are sums over pairings of the complementary projector divided by $k(k+2)\cdots(k+2j-2)$ for order $2j$ in dimension k, by normalizing a spherical Gaussian. Expand that projector and continue. Each term contracts the original vectors in pairs, preserving the per-vector degrees. Diagonal contractions equal one.

Through degree two per argument, beyond edge moments the only independent requirements are $E AB=0,E ABC=1/25$. With $u=1-l,w=v+l$, center the edges at l. This gives
$$
 q=\frac{1/25-l^3-pu^3}{3uw^2},\quad r=x-p-q,\quad
 t=\frac{l^2-pu^2-q(w^2-2uw)}{w^2},\quad h=y-2q-2t,\quad g=z-2r-t-2h.
$$
Take the unique p giving $t=0$. All other masses are positive throughout the open interval. This also matches total degree five. For total degree six or seven the only new requirement beyond the marginal is $E A^2 B=0$, since odd degrees vanish under simultaneous negation. Together with the other conditions this is exactly $E[B\,1_{A=1}]=p-vq+lr=0$ by interpolation. Its unique solution has **all six masses positive**. Thus it is feasible exactly when nnl is. The closed-form rational solutions are in [laws.csv](laws.csv). [proof.csv](proof.csv) gives nonnegative ascending coefficients with at least one positive entry for every numerator and denominator under $l=T/(5+5T)$, $T>0$, including the two nonzero slopes with signs reversed for the decreasing one. This proves the sharp degree claims, including the rank-drop boundary.

This theorem concerns extensions of a specified false pair. It does not assert sufficiency of degree eight to optimize over all other pairs. No iid population is constructed by these triples.

## 3. Full-rank mixed spectra, exact pair geometry

Take $l=1/9$, $a=9/4$ in a fixed star. Use the five anticommuting involutions of [07](../../structure/planes/README.md), $\Gamma(n)=\sum n_i\Gamma_i$, $X_0=I+1.5\Gamma(n)$. The three masses are $19/240,343/1560,729/1040$, at $1,-5/7,1/9$. The price at $7/172$ is $149/160$.

Apply the same arbitrary random transformation separately at each endpoint, using fresh randomness given its own n, to a trace-four Hermitian X with
$$
 \|X-X_0\|_{\rm op}\le\eta=1/4500 .
$$
Then **every pair is an actual pair of nonsingular admissible matrices**. Every PSD kernel still has nonnegative expectation by averaging its feature vectors conditionally (or by finite approximation for continuous kernels on the compact matrix set). The price is **strictly below $18789/20000<.94$**. This includes correlated splitting and arbitrary mixing of spectral types within the tube.

**Proof of the uniform price estimate.** Write $Z_0=X_0Y_0$, $Z=XY$, $H=1+9m/4$, $h=5/4$, $\delta=(5+\eta)\eta$. Then $\|Z-Z_0\|\le\delta$. The Clifford relations give
$$
 (Z_0-HI)^2=(H^2-h^2)I,\qquad
 \|Z_0-HI\|\le N=1.5\sqrt{2+2m}+2.25\sqrt{1-m^2}.
$$
Indeed the traceless part is the sum of $1.5(\Gamma+\Gamma')$ and $2.25(\Gamma\Gamma'-mI)$, which anticommute. Evaluating the squared identity on a unit eigenvector of Z gives
$$
 |(\lambda-H)^2-(H^2-h^2)|\le(2N+\delta)\delta .
$$
No eigenbasis or condition number for Z is used.

* At 1 use $\overline{r^2}\le\|Z\|_{HS}^2/4$, equality for $Z_0=X_0^2$, and $\bar r\ge3.25-\delta$. The cost increase is at most $.86(12.5\delta+\delta^2)+.72\cdot6.5\delta$.
* At $-5/7$, $H=-17/28$, $N<3$. The two unperturbed roots are $H\pm i\sqrt{h^2-H^2}$ with imaginary part of modulus greater than one. The farther is at distance at least one from any complex number. Thus $|r_i-h|\le u=(6+\delta)\delta$. Writing $C=.14\bar r^2+.86\operatorname{Var}r$ bounds the increase by $.35u+u^2$.
* At $1/9$, $H=h$, $N=\sqrt{20}<4.48$. Put $t=\operatorname{Re}\operatorname{tr}Z/4-h$. Then $|t|\le\delta$, $\bar r\ge h+t$ and $\overline{r^2}\le h^2+2ht+(8.96+\delta)\delta$. The increase is at most $.35\delta+.86(8.96+\delta)\delta$. Retaining the signed mean avoids a square-root loss at this multiple root.

The weighted increase is less than $41/5000$ by [exact arithmetic](check.log).

### Simultaneous cubic and positivity obstruction

For the stronger claim let the mark $(R,p,q)$ have **any** law independent of n, with $|R-1.5|+\max(p,q)\le\eta$ and $p,q\ge0$. In each block $P_\pm=(I\pm\Gamma(n))/2$ use a fresh uniform complex unit vector $u_\pm$ in that block. Set
$$
 X=I+R\Gamma(n)+p(2u_+u_+^*-P_+)+q(2u_-u_-^*-P_-).
$$
These have exactly the sorted sign groups $1+R\pm p,1-R\pm q$. Both blocks may be genuinely split for every mark.

For fixed marks the conditional order-k tensor of X given n is a polynomial of degree at most k in n. Indeed $E(uu^*)^{\otimes j}$ for either block is $P^{\otimes j}$ times the symmetrizer divided by $j+1$, by complex Gaussian moments (sum over permutations divided by $2\cdot3\cdots(j+1)$). Therefore conditional on **the entire first endpoint** and both marks, the second endpoint's tensors through degree three match a fresh independent draw given its mark. The reverse statement holds too. This preserves every conditional expected characteristic coefficient of the product, including $e_3$ and even the fixed determinant, and any function of those expectations. Actual pair feasibility includes any sharp pointwise slice restriction. Nevertheless the cost comparison fails for this two-slot law.

Precisely, no lower certificate made from pointwise inequalities, marginal data, PSD expectation positivity and those conditional tensor identities alone can prove $.94$. This remains true for arbitrary combinations of the tests. It does **not** preclude a further condition using the distribution of a cubic statistic, an indefinite kernel justified by other information, or the iid cost itself. To see what survives on triples, compression gives $P_\pm\Gamma_i P_\pm=\pm n_iP_\pm$, so that $\operatorname{tr}(X\Gamma_i)/4=R n_i$. Thus the degree tests in §2 pull back linearly at fixed marks. Conversely the triple constructions lift by independent block choices without increasing conditional polynomial degrees. Both sharp thresholds persist for the lifted pairs with the stated conditional mark tests. No new measurement or occurrence law is assumed.

[Symbolic proof](check.py) · [Independent rational replay](replay.py) · [Log](replay.log) · [Lean scalar arguments](Orders.lean) · [Axioms](lean.log). The reader enumerates ordered patterns and checks 101 substitutions. The rational identities have degree below 101 after clearing denominators (six masses of degree at most 10 per row and at most four powers of angles, with at most 15 more for comparison rows). Interval signs are from the exact coefficients. The probability, rotation and matrix arguments are written proofs.
