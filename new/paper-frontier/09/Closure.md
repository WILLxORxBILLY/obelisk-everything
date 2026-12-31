# What has to assemble across a matching?

There are three different questions. Can positive weights on complete assignments be realized by multiplying edge weights? Are the row entropies jointly attainable? Can the same compressed output serve all possible partners? They share the row-to-assignment incidence map. Their costs differ.

## An exact entropy accounting

For a law $\mu$ on permutations let $p_i$ be its one-row marginals, p the whole doubly stochastic table, and $\nu_p$ the maximum entropy law with these marginals. Define
$$
 H^*(p)=H(\nu_p),\quad J(p)=\sum_i\Lambda(p_i)-H^*(p),\qquad
 C(\mu)=D_{\rm KL}(\mu\Vert\nu_p).
$$
Both costs are nonnegative by [Nguyen Prop. 2.1](https://arxiv.org/pdf/2612.40351v1#page=6) and Gibbs' inequality. On the supported matchings $\log\nu_p$ is edge-additive. Indeed every matching on positive entries can occur with positive probability by subtracting a sufficiently small multiple of it from p and using Birkhoff–von Neumann. Averaging gives a law positive on all of them. Entropy maximization is then interior on that face and its first variation annihilates the kernel of the incidence matrix. Thus
$$
 \boxed{\sum_i\Lambda(p_i)-H(\mu)=J(p)+C(\mu).}
$$
The proof uses that the two laws have the same expectation of every edge sum. C is also the minimum KL loss to the family of edge-product laws on that support by the same calculation.

For a given list of k marked rows x and arbitrary ordinary rows at unit R, the maximum log permanent equals
$$
 \max_{p}\left\{\sum_{i\ {\rm marked}}\left(\Lambda(p_i)+p_i\cdot\log x_i\right)-J(p)\right\}.
$$
Use p supported on the marked entries where required, allowing all ordinary slots. For an empty matching set the value is minus infinity. This follows by Gibbs maximization, first fixing the marginals and then choosing ordinary rows $u_{ij}=p_{ij}e^{-B_j(p_i)}$ on their positive faces, exactly attaining $p_i\cdot\log u_i=-\Lambda(p_i)$. This is an exact assembly criterion for any proposed log prices. It accounts for joint matching compatibility beyond enforcing the column sums. In particular [Global](Global.md) bounds the expression by the sum of its marked log prices uniformly in dimension. The aligned block attains the bound. A Gibbs law already has $C=0$. Optimizing rows independently drops J.

For example a table assigning probability one half to identity edges and one half to a single cyclic shift on three sites admits only two matchings. Its maximum entropy is $\log2$, its sum of random-order allowances is $3\log2/2$. Here $C=0$ and $J=\log2/2$. For a uniform table the uniform law has $C=J=0$. The next example fixes that uniform table while varying C. Thus there is no decomposition of these two costs from the row margins alone.

## The Papers result, and a quantitative transfer

Use the [peer M1 smooth test and integration](https://github.com/WILLxORxBILLY/obelisk-everything/blob/67f68000d6088970c96bf4922165ff18a8dcf913/new/correspondences/01/Matching.md#L1-L39), [M2 residual count](https://github.com/WILLxORxBILLY/obelisk-everything/blob/67f68000d6088970c96bf4922165ff18a8dcf913/new/correspondences/01/Matching.md#L41-L53) and [M4 quadratic separation](https://github.com/WILLxORxBILLY/obelisk-everything/blob/67f68000d6088970c96bf4922165ff18a8dcf913/new/correspondences/01/Matching.md#L63-L74). For $n\ge3$ and positive $d_\sigma$ on all permutations form
$$
 P_d(X)=\sum_\sigma\operatorname{sgn}(\sigma)d_\sigma\prod_i X_{i,\sigma(i)}.
$$
Under the peer conventions of complex affine pencils and Zariski border closure, border size n, exact size n, and edge realization of d are equivalent. Taking absolute values of any complex realization suffices for positive d. Thus **border size n is equivalent to $C(d/\sum d)=0$**. The sign twist and full support are essential for the stated determinant test. This does not bound the determinantal complexity of the ordinary unsigned permanent.

The peer proof uses smooth zeros with a single singular two-row block. The quadratic term at a smooth size-m determinant has Hessian rank at most $2m$, a minor bound that persists on the border by following a simple zero on a transverse line. At the specified point each failed disjoint-swap square contributes a separate rank-two block, over the base rank $2n$. Conversely disjoint-swap consistency makes swap ratios independent of the remaining assignments, and the cubic products make the ratios integrate to edge labels. The [peer source ledger](https://github.com/WILLxORxBILLY/obelisk-everything/blob/67f68000d6088970c96bf4922165ff18a8dcf913/new/correspondences/01/Sources.md) distinguishes these deductions from Sheshadri and Lempers. We use no size-15 or border-15 assertion.

### Disjoint squares measure the infinitesimal entropy gap

Here is a quantitative deduction. Let $f=\log d$ pass all alternating three-position tests and take $n\ge4$. For uniform $\sigma$ and a uniform ordered pair of disjoint transpositions s,t on positions put
$$
 \Delta f=f(\sigma)-f(\sigma s)-f(\sigma t)+f(\sigma st),\qquad
 \mu_\tau(\sigma)\propto \exp(\tau f(\sigma)).
$$
Use uniform $L^2$, let $f_\perp$ remove the orthogonal projection onto edge sums including constants, and put $r=\lfloor n/2\rfloor$. Then
$$
 \lim_{\tau\to0}\frac{2C(\mu_\tau)}{\tau^2}=\|f_\perp\|_2^2,\qquad
 \mathbb E|\Delta f|^2=\sum_{j=2}^r
 \frac{16j(j-1)(n-j)(n+1-j)}{n(n-1)(n-2)(n-3)}\|f_j\|_2^2 .
$$
Here $f_j$ is the orthogonal component in the matrix coefficients of shape $(n-j,j)$. In particular the first limit is at most $n(n-3)\mathbb E|\Delta f|^2/32$, sharply. For the peer family $f=(\sum a_i b_{\sigma(i)})^2$ this is equality. Its cubic slices are determinants, but if each list has pairwise distinct real entries and $\tau\ne0$ the peer lower bound is $n+\binom{n-2}{2}$ even as the KL gap tends to zero.

**Proof of the limit.** Work in centered coordinates for the edge-sum exponential family. Its log partition has Hessian the uniform covariance at zero, positive definite after removing redundant coordinates. The implicit function theorem for the marginal equations gives first derivative of the fitted log density equal to the orthogonal projection of centered f. Taylor expansion of KL at the uniform law gives half the squared norm of the difference times $\tau^2$, with $O_f(\tau^3)$ remainder at fixed n. Equivalently the projection itself is
$$
 \mathbb E f+\frac{n-1}{n}\sum_i(\mathbb E[f\mid \sigma(i)]-\mathbb E f).
$$
Conditioning on one more fixed row verifies the residual has zero conditional means, since the centered conditional-mean array has zero row and column sums.

**Proof of the multiplier.** By Young's rule the action on j-subsets for $j\le n/2$ contains each two-row shape up to j once, of dimension $\binom nj-\binom n{j-1}$ at its last shape. These are standard representation facts, as in Sagan, *The Symmetric Group*, 2nd ed., ch. 2. Each subset matrix coefficient passes the cubic tests by pigeonhole. Their matrix-coefficient spaces exhaust the kernel by orthogonality and the Catalan dimension in peer M2, since the sum of the squared dimensions is Catalan. The first two spaces are exactly edge sums. The operator $(I-s)(I-t)$ acting by right translation is four times an orthogonal projection onto the joint minus space. Its square is four times itself. Averaging the squared operator gives a central element. The joint minus space on j-subsets has dimension $\binom{n-4}{j-2}$, since one element must be selected from each swapped pair and the other elements are fixed. Subtract the previous subset representation and divide the resulting trace by the dimension to get
$$
 16\,\frac{\binom{n-4}{j-2}-\binom{n-4}{j-3}}{\binom nj-\binom n{j-1}} .
$$
This simplifies to the multiplier displayed above, increasing from $32/[n(n-3)]$ at $j=2$. The squared score uses only singletons and unordered pairs, hence only $j\le2$. Its mixed difference is twice the product of the two nonzero swap increments. [Exact enumeration](assembly.json) checks the identity through seven, including 1,058,400 ordered squares at seven.

### A finite-strength estimate and its obstruction

Take arbitrary real f and $\mu\propto e^f$. Write $w=n!\mu$ for density relative to uniform, $r_0=f_\perp$, $V=\mathbb E_{\rm unif} r_0^2$, $L=\|r_0\|_\infty$, $m=\min w$, $M=\max w$. Then
$$
 \boxed{\frac{m V}{2(1+L)}\le C(\mu)\le \frac{M e^L V}{2}.}
$$
For the upper bound, compare to the edge law with log score $f-r_0$. Its KL cost is
$\log\mathbb E_\mu e^{-r_0}+\mathbb E_\mu r_0$. Use $\log z\le z-1$ and Taylor's bound $e^{-x}-1+x\le e^L x^2/2$.

For the lower bound set $t=m/(1+L)$. The trial density $w-tr_0$ has exactly the same edge marginals and total mass by orthogonality. Along $w-sr_0$, $0\le s\le t$, all densities are at least $m-tL=t$. Entropy has initial derivative $\mathbb E_{\rm unif} r_0\log w=V$ and second derivative at least $-V/t$. Hence the entropy gain at t is at least $tV/2$. The maximum entropy law gains at least as much. This proof also yields the local limit directly by squeezing.

If every cubic passes, let $\lambda_j$ denote the displayed spectral multipliers. For $W=\mathbb E|\Delta f|^2$, one may substitute $W/\lambda_{\lfloor n/2\rfloor}$ for V on the left and $W/\lambda_2$ on the right. The leading constants at uniform are attained in the respective pure components. At finite strength these estimates depend on the law. Indeed add $T\sum_i 1_{\sigma(i)=i}$ to a fixed score with nonzero squares. Every mixed difference and cubic test is unchanged, even in magnitude. Yet the law tends to the point mass at identity as T grows, and $0\le C\le H^*\le\sum H(p_i)\to0$. No strictly positive lower bound from the entire square array alone can hold. This also explains why a persistent border obstruction need not cost a persistent amount of entropy.

## A fixed-margin witness and a continuation test

On four sites put $f=1$ when the first two images are either $\{1,2\}$ or $\{3,4\}$, and zero otherwise. Among any three free positions two lie in the same half. Swapping their images preserves f and reverses parity, so every cubic passes. Every one-row marginal of $\mu_\tau$ is uniform by symmetry, so $J=0$. At identity the swaps (13) and (24) give mixed difference 2. Hence border size is at least five for $\tau\ne0$, while at zero the polynomial is a determinant. Here
$$
 C=\frac{\tau e^\tau}{e^\tau+2}-\log\frac{e^\tau+2}3,\quad
 \|f_\perp\|^2=2/9,\qquad \mathbb E|\Delta f|^2=16/9.
$$
This is a counterexample to recovery of the cheapest signed edge realization from cubic verdicts plus endpoint marginals. Even knowing which squares fail does not fix the size of the entropy gap. The group of tested relations controls vanishing. Quantitative cost needs the weights.

For a different failure, take the marked row on columns 1,2,3 of a five-square. Two other marks have a 3 in slot 1 or 2, a 1 in slot 3, and a 3 in their respective exterior columns 4,5. With the first mark the local three-row coefficient is 18 if the chosen slots coincide and 27 otherwise. Replacing both local rows by $(3,1)$ gives $J=6$ in the two-column notation of Global. Even the sharp price times six is below 27. The admissible blend $(2.9,1.1)$ gives $J=6.38$ and $4.41J>27$. This is a failed compression choice, not a violating square. It isolates exactly one exterior minor. The full transport must satisfy all its partner inequalities at the same time.

[Assembly.obl](Assembly.obl) takes the product of this experiment with the two determinant settings $\tau=0,\log2$. This is an explicit independent control model. A continuation may flip the second slot any number of times. Its output records failure of the specified local comparison and the disjoint-square bit. The residual state is the triple of current failure, flipped failure and square bit. The first two have three possible pairs, exchanged by the flip. Both square bits occur independently. Thus **six states are necessary and sufficient**. Any different residuals are separated by the empty word or one flip. A state using only today's failure and the square bit is insufficient. See [F15 and F22 in the source map](../MAP.md). The native checks concern these supplied labels and continuations. They make no claim of a device run or of measuring arbitrary determinants.

In summary, the incidence kernel gives an exact law for additive edge realization and its entropy loss. A common permanent price needs the extra matching budget J and, for the constructive reduction, a common two-slot output valid against every partner. Disjoint squares alone cannot price that budget.
