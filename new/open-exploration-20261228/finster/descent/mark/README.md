# 29 · A collision separates three ways to share F18

[December 21 experiment](../../../beal/Experiment.md) · [Frames](../../frames/README.md) · [Prices](../../structure/transport/README.md) · [Comparison records](../../support/mark/README.md) · [Marked histories](../../joint/mark/README.md) · [Native checks](check.py) · [Independent reader](replay.py) · [Lean](Filtration.lean)

**A sharp separation with unknown selection law.** Start from one fixed two-pair star, use independent uniform actors including zero and require the exact Beal intersection target. The probability that two unsigned axes agree distinguishes the three experiments below, **even when each is allowed a different exact selector of unbounded finite length**. Let $E$ denote that probability and $\omega=(15E-1)/2$. Square and round brackets indicate included and excluded endpoints.

| Experiment | Exact range of $\omega$ | Exact range of E |
|---|---|---|
| Independent counts and histories | $(1/49,16/169]$ | $(17/245,67/845]$ |
| One count, conditionally fresh histories | $(7/64,3301/28672]$ | $(13/160,5879/71680]$ |
| One retained transported frame | $\{1\}$ | $\{1/5\}$ |

The intervals have a strict gap. This strengthens the [ordering for a fixed count law](../../structure/transport/README.md#2-exactly-two-available-modes). It would be invalid to apply this conclusion to arbitrary couplings or to infer a physical implementation just from E. The same starting frame is used throughout each experiment. The two draws inside any given pair use identical selection laws and independent uniform choices of an axis in their respective frames. No extra distribution on initial stars or additional physical assumption is used.

A second result gives the exact information available as we increase the number of **labelled** histories, in every binary rank. A third result gives a converse under observational extendibility, with an optimal finite obstruction. The obstruction has five alternatives, one per edge colour, using only unsigned axes.

## 1. The complete scalar moment filtration in two pairs

Use $x=3/8,\ y=-1/8,\ z=5/8$ and $F(t)=\mathbb E t^N$. The [native transition](../../frames/Stars.obl) and [frame calculation](../../frames/README.md#exact-bias-range-under-exact-beal-selection) give
$$
 F(x)=3/28,\qquad F(y)=1/28,\qquad
 v_n(e)=\Pr(e\mid N=n)=
 \begin{cases}(1+2z^n)/15 & e\text{ in the initial star},\\
 (1-z^n)/15&\text{otherwise}.\end{cases}
$$
Here $N\ge0$ is finite almost surely and independent of the actors. These are necessary and sufficient constraints for the exact intersection law, with the indicated axis marginal in the stated experiment. For an axis e let $T(e)=(3\mathbf1_{\rm initial}(e)-1)/2$. Then $\mathbb E[T(e)\mid n]=z^n$. On k histories with a shared count the mean product of T is $F(z^k)$. On independently selected histories it is $F(z)^k$. For either experiment at $k=2$ this mean product is exactly $\omega$ by summing equal-edge probabilities. For one retained frame E is $1/5$ directly. The T-product formula need not hold in that case.

Put
$$
 U(t)=(3+8t)/56,\quad V(t)=3/112+4t^2/7,\quad
 A(t)=(3+24t^2+64t^3)/91,\quad
 B(t)=(15+268t^2+256t^4)/539 .
$$
For every positive integer k and $t=z^k$ the **full range** of $F(t)$ is

| k | Range of the shared-count moment | Support attaining the closed endpoint |
|---|---|---|
| 1,2 | $(U(t), A(t)]$ | $0,2,3$ |
| 3 | $[A(t),U(t))$ | $0,2,3$ |
| 4 | $[B(t),U(t))$ | $0,2,4$ |
| $\ge5$ | $(V(t),U(t))$ | None |

Every independent interval is $(7^{-k},(4/13)^k]$. From order two onward it lies strictly below the corresponding shared-count interval. Check orders two and three by substitution. For $k\ge4$ use $(4/13)^4<3/112$ and the displayed lower endpoints. [Exact table](moments.csv) through 32.

**Proof of the open U bound.** Interpolate the function $s^n$ in s at x,y and evaluate at t. At $n=0,1$ it is exact. For $n\ge2$ the error is
$$
 t^n-\frac{(t-y)x^n+(x-t)y^n}{x-y}
 =(t-x)(t-y)[q^{n-2}]\frac{1}{(1-xq)(1-yq)(1-tq)} .
$$
Sum the geometric series to verify the identity. The coefficient is strictly positive since $(x^{j+1}-y^{j+1})/(x-y)>0$. Exact selection needs some $n\ge2$ since on counts zero and one the mean of the interpolation polynomial would give $F(1)=U(1)<1$. Taking expectations yields U with the asserted strict signs. The selector on $0,1,\infty$ in the limiting interpolation has weights $3/56,1/7,45/56$. Replace infinity by M and solve the two moments and normalization. The limiting three columns are independent and all three weights are positive. Hence all sufficiently large finite M give positive exact laws approaching U.

**Proof of the open V bound.** For $k\ge5$, $0<t<|y|$. Put $a=(t^2-y^2)/(x^2-y^2)<0$. Then $t^n\ge a x^n+(1-a)y^n$ with equality only at zero and two. For odd n the right side is negative, and for even $n\ge4$ use strict convexity of $s^{n/2}$ beyond the extrapolated secant on $[y^2,x^2]$ at $s=t^2$. The limiting exact law on $0,2,\infty$ has weights $3/112,4/7,45/112$, giving V. The same continuity argument gives finite exact approximants. The two finite counts alone have total required mass less than one.

**Proof of the closed bounds.** With $\epsilon=+1$ for $k=1,2$ and $-1$ for $k=3,4$, interpolate $a+bx^n+cy^n=t^n$ on the displayed three counts. The [four rational triples](duals.csv) satisfy
$$
 \epsilon(a+bx^n+cy^n-t^n)\ge0\quad(0\le n\le6),\qquad
 \epsilon a>|b|x^7+|c||y|^7+t^7 .
$$
Both [direct solution](check.log) and [independent substitution](replay.log) check the inequalities, the primal masses and equality only at the required counts. This proves the bound at every integer n by monotonicity of the absolute powers from seven onward. Taking expectations gives A or B as stated. Equality fixes the selector uniquely. Convex mixing gives every interior value. The [Lean controls](lean.log) include both infinite pointwise dual bounds at $k=2$ and the gap $7/64-16/169=159/10816$.

**Pricing the contradiction.** Let $h$ be the probability of unequal resulting frames. Two distinct stars have exactly one common axis, so $E=(1-h)/5+h/25$, or $h=5(1-\omega)/6$. With independent fair signs and squared radius two the [pair expectations](../../structure/transport/README.md#1-exact-comparison-for-arbitrary-paired-frames) are
$$
 S_{\rm pair}=1/80+11h/400,\qquad T_{\rm pair}=9/80+h/20 .
$$
The [endpoint data](regimes.csv) give both costs and the price at $\kappa=7/172$. Only the independent case computes the variational objective of the averaged point measure. The second averages prices conditional on count, and the third averages prices conditional on the retained frame. Both the first and second exceed the W costs, even though the third is exactly W in each realization. The number of requests required for a fresh history is N including silent turns. These pair statistics do not count executed changes, specify how long any frame is held, or measure selector entropy.

## 2. Exact ranks with an arbitrary marked history

Now use $m\ge2$, $D=2^m$ in the original [independent-length experiment](../../support/mark/README.md#1-two-spectra-and-a-full-dimensional-exact-family). A single count N feeds conditionally independent histories for J and r additional visible axes, each started uniformly in the fixed maximum frame. Record **labelled axes**. This differs from the earlier hierarchy retaining just the relation of each pair. Optionally retain a tag B from one further conditionally independent history, for instance a joint axis and radius bin as in Report 24. B may depend on N and that last history, including auxiliary randomness, independently of the probes given N. For the tagged table the unknown coefficients are the joint masses $\Pr(N=n,B)$. For the untagged table use the count masses.

**Theorem.** At supplied finite cap M the rank of the linear observation map for the untagged table, or for the unknown coefficients of a tag cell before imposing its other equations, is $\min(M+1,d_r)$, where
$$
 d_r=
 \begin{cases}
  3(r+1),&m=2,\\
  (m+1)\binom{r+2}{2}-\binom{r+1}{2},&m\ge3.
 \end{cases}
$$
The data without any cap promise detect support through $d_r-2$ exactly. With a supplied cap through $d_r-1$ they identify all coefficients. The earliest undetectable larger cap and the first failure of guaranteed identification occur one step later in each case. For exact selectors the sharpness argument below applies when $d_r-1\ge2m$.

**Proof.** Put
$$
 \lambda_j=(2D/2^j-2^j+1)/(2D),\qquad
 z=(D+1)/(2D),\quad w=(D-1)/(2D)=\lambda_1.
$$
By the cyclic dimension row and two-mode projection in [Report 18](../../support/mark/README.md), the J rows span the exponentials $\lambda_j^n$ and the labelled axis rows span $1,z^n,w^n$, dropping $w^n$ only for $m=2$. The latter uses nonzero orthogonal projection components of the initial uniform-frame vector. Tensoring the probes yields the evaluations
$$
 \lambda_j z^a w^b,\quad a,b\ge0,\ a+b\le r,
$$
with $b=0$ in two pairs. These powers span exactly the observation rows since one may take arbitrary linear combinations.

All numerators for $j>0$ are odd, nonzero, of magnitude at most $D-1$. The reduced denominator is $(2D)^{a+b+\mathbf1_{j>0}}$. At a common positive j-status, distinct exponent pairs at equal degree would require $D+1$ to divide a nonzero numerator of magnitude at most $D-1$, since $D+1,D-1$ are coprime. Hence exponents coincide and the distinct $\lambda_j$ fix j. When the two statuses differ, cancel common powers from
$$
 (D+1)^a(D-1)^b=(2D\lambda_j)(D+1)^{a'}(D-1)^{b'},\qquad j>0.
$$
Coprimality forces $a\ge a',b\ge b'$. The total degree difference is one. Only $2D\lambda_j=D-1$ is possible, giving precisely the overlaps of the j-zero nodes with $b\ge1$ and the $\lambda_1$ nodes. This proves the distinct count and hence the rank by Vandermonde. [Rank checks](hierarchy.csv) and an independent [discrete replay](replay.py) using actual actor enumeration in ranks two through four verify small cases.

Write $\mathcal V$ for the distinct nodes and $d=d_r$. In the Vandermonde basis of columns zero through $d-1$ the last coordinate of column n is zero before $d-1$, then $[s^{n-d+1}]\prod_{v\in\mathcal V}(1-vs)^{-1}$. This follows by multiplying its generating series by the common recurrence denominator, as in [Report 24](../../joint/mark/README.md#1-a-recorded-mark-and-an-unobserved-count). These coefficients are **strictly positive**. Remove only the redundant j-zero nodes. At each scale $z^a w^b$ retain the complete list for $1\le j\le m$. Pair j with $m+1-j$ whose eigenvalue sums with $\lambda_j$ to $1/D$. The positive member exceeds the modulus of any negative partner. A middle singleton is positive. Each such inverse pair contributes strictly positive coefficients by the preceding geometric-series argument. All remaining nodes are positive. Consequently the observed last coordinate vanishes exactly for the stated support bound. This works with arbitrary tails because the coordinates are bounded linear combinations of bounded observed probabilities. If it vanishes on the whole law, invert for every tag cell. If that extra history includes a labelled axis and we suppress the tag distinctions, we may instead count it as probe $r+1$ for detecting and recovering the **unmarked** marginal.

To see sharpness, start with a probability positive on zero through $d-1$. Express column d in that basis and subtract a sufficiently small positive multiple of its coordinates while adding the same mass at d. The whole table and normalization are unchanged. One law has support through $d-1$ and the other does not. The same examples use exact Beal laws when $d-1\ge2m$ by the interior theorem in Report 18. For tag ambiguity at fixed count law positive through d, transfer this signed null vector between two arbitrary tags. Even with a further fixed axis recorded, choose one initial-frame axis of strictly positive mass at every n and split its tags oppositely there. The conditional mark laws can implement any such sufficiently small transfers. These statements are uniform, allowing arbitrary mark dependence of the stated kind.

In two pairs three visible axes give rank twelve. The triple of labelled axes can then be compressed to one labelled axis and an equality bit for the other two, retaining rank twelve by Report 24. That same compression need not preserve the coefficients of arbitrary tags on the labelled axis. When an inclusive-hit return clock is supplied, [Report 24 §2](../../joint/mark/README.md#2-from-lag-two-to-a-support-obstruction) explains exactly which lag-two summaries recover those compressed tables. Extra conditioning on attempt time cannot be inferred from the present block protocol.

## 3. An exact observable converse without a count supplied

Here and in §4 return to two pairs. A shared context does not by itself tell us **which** variable was shared. The following test distinguishes the observational laws. Assume a consistent family at every length k, exchangeable in the labelled probe positions $Y_1,\ldots,Y_k$, with a single J and optional finite B held fixed when permuting the probes. If B is recorded, it consists of an unsigned axis e and a finite mark R from the extra history of §2. Omit the axis and mark together if no extra history is used.

First there is a latent probability vector P on the fifteen axes, jointly distributed with J and B, giving the k-probe laws as mixtures of $P^{\otimes k}$ for every k. Indeed in a long batch of size M take the empirical frequency vector and keep J,B. Sampling k distinct positions preserves the law by exchangeability. Sampling positions independently instead changes it in total variation by at most $\binom{k}{2}/M$ by coupling until a repeat. Pass to a weakly convergent subsequence on the compact simplex times the finite set of J,B values. Each fixed joint probability is an integral of a monomial times a tag indicator in that limit. The same subsequence works for all k, and polynomial density gives uniqueness. This argument uses **extendibility**, exactly the distinction in observer-composition [03](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bfbe412e398fa48826a77db516bc1d669752fdf8/new/observer-composition/REPORT-03.md), [04](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bfbe412e398fa48826a77db516bc1d669752fdf8/new/observer-composition/REPORT-04.md) and especially [05](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bfbe412e398fa48826a77db516bc1d669752fdf8/new/observer-composition/REPORT-05.md). We use different observations and prove the support tests here.

**Step 1, a pair test.** Let $v_e(t)$ be the affine function in §1 with $t$ replacing $z^n$, and $t=\sum_e P_e T(e)$. Then $t\in[-1/2,1]$ and for $g_e(Y)=\mathbf1_{Y=e}-v_e(T(Y))$,
$$
 \mathbb E g_e(Y_1)g_e(Y_2)=\mathbb E(P_e-v_e(t))^2 .
$$
Require all fifteen expectations to vanish. This is equivalent to P lying almost surely on the specified affine line. Every joint polynomial moment of t with J,B is observed by linear combination of
$$
 \mathbb E\left[\mathbf1_{J=j,B=b}\prod_{i=1}^k T(Y_i)\right]
 =\mathbb E[\mathbf1_{J=j,B=b}t^k]\qquad(k\ge0).
$$

**Step 2, a discrete support test.** Require for every real polynomial p and integer $n\ge0$
$$
 \mathbb E[t p(t)^2]\ge0,\qquad
 \mathbb E[(t-z^n)(t-z^{n+1})p(t)^2]\ge0,\qquad
 \lim_{k\to\infty}\mathbb E(1-t)^k=0 .
$$
The inequalities remove the negative interval and every open gap between consecutive powers. Indeed, if the multiplier is negative on a set of positive mass, some continuous bump supported there has strictly negative weighted square integral. Approximate the bump uniformly by polynomials to contradict the test. The final limit removes the atom at zero by bounded convergence on $[0,1]$. Conversely every finite-count law passes, even for unbounded counts. This is a countable support test since rational polynomial coefficients suffice by continuity.

**Step 3, the common-law test.** Recover
$$
 p_{njb}=\lim_{k\to\infty}\mathbb E[\mathbf1_{J=j,B=b}(1-(t-z^n)^2)^k],
 \quad a_{nb}=\sum_j p_{njb},\quad p_n=\sum_b a_{nb}.
$$
The limit isolates precisely $t=z^n$. Require $p_{njb}=L_n(j)a_{nb}$ and, when B is present, $\sum_R a_{n,(e,R)}=p_n v_e(z^n)$. Here $L_n$ starts at $(0,0,1)$ and advances by rows $(10,6,0),(8,6,2),(0,12,4)$ divided by sixteen as in [Report 24](../../joint/mark/README.md). For exact selection require additionally the observed J marginal $(3,3,1)/7$.

These tests are **necessary and sufficient**. Necessity follows by conditioning on N. For sufficiency sample the recovered $p_n$, run the independent histories given n and on the extra axis e assign the mark by the conditional ratios from $a_{n,(e,R)}$ where the denominator is positive. This realizes every joint law, by the representation and the three tests. Thus no arbitrary prior on counts enters the reconstruction. The test uses all orders and exact data. A finite collection of low moments alone need not identify a long or unbounded count law.

## 4. Retained frames forced in law, with five incompatible completions

Use labelled unsigned axes and no J or B. Suppose an extendible exchangeable source has collision probability $1/5$ and disjoint-edge probability zero, where the six native stars are the vertices of $K_6$ and each axis is the edge joining its two stars. Then the source at **all** orders is a unique mixture of uniform retained stars with independent draws inside the chosen star.

**Proof.** Use the same representation as in §3. Almost surely the support of P consists of pairwise meeting edges because all disjoint pair probabilities vanish. Such a family is contained in a star or a triangle. Indeed, once two edges meet at i any edge avoiding i must join their other endpoints, and then there is no fourth distinct edge meeting all three. Thus $\sum_e P_e^2\ge1/5$ by Cauchy. The collision probability is the expectation of this quantity. Equality forces the uniform law on a star almost surely. If $d_i$ is its mixing mass and $p_{ij}$ the marginal of edge ij, then
$$
 p_{ij}=(d_i+d_j)/5,\qquad d_i=(5\sum_{j\ne i}p_{ij}-1)/4 .
$$
The converse holds by construction. For a retained frame from the original exact F18 experiment the additional marginal test is $d_0=(1+5\lambda)/6$, $d_i=(1-\lambda)/6$ for $i\ne0$, with $\lambda\in(1/7,4/13]$. It is sufficient by §1 for these axis observations alone. The conclusion is a representation of the observables. No claim about an instrument storing a literal frame follows.

**Sharp finite obstruction.** For every length $M\ge3$ and any mixing masses d, there are five mutually singular exchangeable laws that have all the proper subbatches of the retained source. Label the vertices $0,\ldots,4,\infty$ and colour edges modulo five by
$$
 c(i,\infty)=i,\qquad c(i,j)=3(i+j)\pmod5 .
$$
Each star sees each colour once since $2\cdot3=1$ modulo five. See the [native edge map](colours.csv). In the retained source condition on the sum of all M colours equalling a chosen residue. Even given the star and any proper subbatch the sum is uniform because one independent uniform colour remains. The conditioning therefore preserves every such subbatch, even jointly with the star. The five full laws are disjoint and permutation invariant. None extends to arbitrary length by the preceding uniqueness proof.

Five is the **maximum** for $M\ge4$ and also for $M=3$ whenever d is nonuniform, in particular for every exact F18 selector here. For $M\ge4$, take any common positive prefix of length $M-1$ containing three distinct spokes in one star. Only the five edges of that star can meet them all. Disjoint completions must use disjoint nonempty sets of final edges. For $M=3$ choose $d_i>d_j$ and $k\notin\{i,j\}$. The prefix $ij,ik$ has mass $d_i/25$. Its only possible final edge outside the star at i is $jk$. Such completions have mass at most $d_j/25$ by the two-position marginal of $ij,jk$. Every candidate must still use at least one of the five spokes. This proves the bound without assuming any latent stars in the competing finite laws.

The argument explains a precise limitation of finite joint consistency. A batch can pass every lower-order condition yet violate the representation at its final order. The result concerns the native edge alphabet. It does not restrict arbitrary Grassmannian supports to these edges or carry the Beal cost across experiments.

## 5. Replay and scope

Run in this directory with Python 3, SymPy, the repository Obelisk executable in B and Lean 4.36 with Mathlib on the search path.

~~~sh
python3 -B check.py
python3 -B replay.py
lean -j1 Filtration.lean
~~~

[check.py](check.py) reads the 240 actor-axis outputs from [Stars.obl](../../frames/Stars.obl), checks dimension, star and collision identities, constructs the four exact duals, checks ranks and tests the finite completions through length five. It compares the CSVs byte for byte in normal mode. The optional --write flag regenerates them. [replay.py](replay.py) independently enumerates binary actors and uses modular rank lower bounds, rational substitutions and pair costs. The [Lean file](Filtration.lean) checks selected algebra and infinite dual inequalities. The all-order classification and sharpness proofs are given above. [Native and exact log](check.log) · [Separate replay](replay.log) · [Lean log](lean.log).
