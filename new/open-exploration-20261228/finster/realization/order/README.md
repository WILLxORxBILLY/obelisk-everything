# 75 · How much can disjoint reuse hide?

[Fixed-spectrum geometry](../../structure/planes/README.md) · [Four-slot test](../../consistency/law/README.md) · [Seventh-slot obstruction](../../consistency/extension/README.md) · [Finite bank](../../consistency/selector/README.md) · [Certificate](limits.csv)

At $\kappa=7/172$ the independent price target in trace-four units is $47/50$. Consider an extension test at depth n. It admits actual exchangeable n-tuples of admissible matrices and requires **independence of every common-unitary invariant reading on disjoint groups**, including joint independence of any number of such readings. Any one iid population passes. Even this test fails to certify the target at **every finite n**. There is a sharp solution in the following very small family. This example violates a pair PSD test. It is not a counterpopulation, and does not evade the stronger simultaneous tests of [76](../kernel/README.md).

## The sharp family

Take W, the ten signed axes at squared radius two. Let $A_i$ be iid uniform on the five axes and independent of an exchangeable vector of fair signs $s_i$. The i-th matrix is $I+\sqrt2\,s_i\Gamma_{A_i}$. Each slot is exactly W. Let $E s_1s_2=-r\le0$. A collision of signed atoms has probability $(1-r)/10$. Its price increment is eight, all other pairs cost $.14$. The apparent saving on distinct slots is therefore $.8r$.

Write $\theta=\arctan\sqrt r$. The disjoint test above allows exactly
$$
 0\le r\le \tan^2\!\frac{\pi}{2n},\qquad n\ge2.
$$
At each such r a matching sign law is
$$
 \Pr(s)=2^{-n}\Re\prod_i(1+i_{\mathbb C}\sqrt r\,s_i)
 =2^{-n}(1+r)^{n/2}\cos\left(\theta\sum_i s_i\right).
$$
Here $i_{\mathbb C}$ is the imaginary unit. Summing each slot gives normalization and consistency down to smaller depths. The formula is nonnegative throughout the range. At rational r the probabilities are rational, for example $r=1/n^2$.

**Necessity.** The observed cosine is $s_i s_j1_{A_i=A_j}$. Taking products on disjoint pairs gives $E s_1\ldots s_{2j}=(-r)^j$ by independence of the axes and the test. Symmetrize the sign distribution by common negation for this argument. Odd moments vanish, and Fourier inversion on the sign cube gives exactly the displayed real-part law. If $n\theta>\pi/2$, the first integer k with $k\theta>\pi/2$ is at most n and $k\theta\le3\pi/4$. The all-plus k-slot marginal would be negative.

**Sufficiency.** For any invariant reading of one block, average first over its independent axis labels. The resulting function of the signs is even under their common negation. Indeed, simultaneous negation of the five Clifford axes followed by one transposition has determinant +1 on the star. It is implemented by a unitary, explicitly conjugation by $(\Gamma_1-\Gamma_2)/\sqrt2$ since this fixes the difference axis and reverses its orthogonal complement. The label permutation preserves uniform draws. The complex product expectation of this even function is real by pairing opposite sign words. For disjoint groups the complex expectations multiply and hence so do their real parts. This proves the full assertion, including distributions by using indicators. The argument applies to volume-sensitive readings too.

## Exact frontier with just the four-slot test

For $n\ge4$ impose this independence only on two disjoint pair readings. It is equivalent in the family to $E s_1s_2s_3s_4=r^2$, by the same evenness argument. Put
$$
 B=(\sum s_i)^2,\quad m=n-n(n-1)r,\quad
 V=2n(n-1)(1+r)(1-(2n-3)r).
$$
Expansion by repeated indices gives $EB=m,\operatorname{Var}B=V$. Thus $r\le b=1/(2n-3)$. Let l be the last allowed square at or below $m(b)$ and u the next square, using $0,2,\ldots,n$ or $1,3,\ldots,n$ according to parity. The maximum is the largest root in $[0,b]$ with $l\le m\le u$ of
$$
 V=(m-l)(u-m).
$$
Indeed $(B-l)(B-u)\ge0$ on every multiset. At b the inequality on variances fails or is exact. Decrease r until $m=u$ or $r=0$. In the first case V is nonnegative, and in the second iid signs prove feasibility. At the largest root mix l and u to get mean m, take either sign of the sum with equal probability, and permute uniformly. This has the required fourth moment. Larger r violates the bound. In fact all smaller nonnegative r are obtained by multiplying the signs independently by fresh signs of a common appropriate mean. At fixed n this rescales the second and fourth moments by the square and fourth power of that mean. Thus even the exact zero disjoint covariance requirement can leave an order $1/n$ error. To see this order, the right side is at most $(u-l)^2/4=O(n)$ on the final segment, hence $b-r=O(n^{-2})$ at the maximum. The all-group error instead has leading term $\pi^2/(5n^2)$.

## Which tests notice?

* A single pair already has mean cosine $-r/5$. Every iid law and every mixture of iid laws must have nonnegative mean inner product. This eliminates the family with one PSD statistic.
* A rooted third reading of the collision price also works. For collision indicators $D_{ij}$ the covariance of $D_{12},D_{13}$ is $-r(1+r)/100$. The common-axis probability is $1/25$ and the all-equal-sign probability is $(1-3r)/4$. Under iid sampling this covariance is a variance, also under a shared directing law. In contrast the covariance of $D_{12},D_{34}$ vanishes in both constructions.
* The distinct three-angle law in Report 68 passes all pair PSD tests, but its exact last exchangeable order is six. There is no universal rule that the seventh slot always detects a false price. Even full disjoint factorization and exchangeability need additional shared-population constraints.

[Generator](check.py) and [independent binomial reader](replay.py) check rational endpoint brackets at 61 depths, with exhaustive interior witnesses through ten slots. The real part at all plus is strictly positive before the first cosine zero and negative immediately after. The bisection bracket uses $\pi/(2n)<\arctan(2/n)<2/n$ for $n\ge4$, by the first two terms of the alternating series. [Lean](Depth.lean) checks the scalar core. [Logs](check.log) · [Second reader](replay.log) · [Lean output](lean.log).
