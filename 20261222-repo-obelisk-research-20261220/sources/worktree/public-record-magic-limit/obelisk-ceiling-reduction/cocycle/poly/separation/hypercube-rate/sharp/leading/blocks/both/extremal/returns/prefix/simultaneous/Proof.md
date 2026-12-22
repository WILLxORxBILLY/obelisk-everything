# Absolute correlations with few computational defects

This is a written proof. [Probe.lean](Probe.lean) checks the lemmas identified by name below. All asymptotics concern odd r on one incidence component. All measurement and optimization steps are analytical devices, with a single unconditional state serving all the original questions.

## Statement

Let $M=2^{r-1}$, let the sites and centers be the two parts of the binary $r$-cube and write $B_j$ for the $r$ sites neighboring center $j$. Use the real gauge of the [component reduction](../../../README.md),
$$
 P_{ij}=X_i\prod_{h\in B_j\setminus i} Z_h,\qquad
 n_i=(1-Z_i)/2,\qquad D(\rho)=r\,\mathbb E_i\operatorname{Tr}(\rho n_i).
$$
Here and below a deleted index stands for its singleton. Each expectation over a site, a center, or an edge is uniform. For any fixed $0<\gamma<1/10$ and $C>0$ take **all** density matrices with $D\le C(\log r)^\gamma$. Write $m_e=\langle P_e\rangle$, $C_{ef}=\langle\{P_e,P_f\}/2\rangle$. Define $F$ on $e=(i,j),f=(h,l)$ by $i\notin B_l,h\notin B_j$. Then
$$
 \lim_{r\to\infty}\sup_{\rho}\sqrt r\,\mathbb E_e |m_e|=e^{-1/2},\quad
 \lim_{r\to\infty}\sup_{\rho} r\,\mathbb E_{e,f}1_F|C_{ef}|
 =\lim_{r\to\infty}\sup_{\rho}r\,\mathbb E_{e,f}|C_{ef}|=1/e .
$$
Each expression means the **limit of the dimensionwise supremum**, with $e,f$ independent before restricting. No restrictions on phases, mixing, support size, or entanglement are used. Changing the reference string by bit flips changes only signs. The same upper bounds hold for convex mixtures of states with different reference strings and the same cost cap, by convexity. One can also exchange the two Pauli descriptions by the earlier odd-dimensional duality, provided the cost is computed in the corresponding real gauge.

The inherited [uniform bound](../../../../README.md) gives $S=\sqrt r\,\mathbb E|m_e|\le2$ for every state. By the [preceding conditioning bound](../Prefix.md), $A=\mathbb E|C_{ef}|\le5/r$ for all sufficiently large dimensions uniformly over states. Only the boundedness of these scaled quantities is used.

## 1. Estimate many overlapping products from a small sample

Fix $i$. The $r$ branches $B_j\setminus i$ through $i$ are the vertex stars of a complete graph on $r$ directions. Each other site in their union lies in precisely two branches, corresponding to its two flipped directions. Distinct branches share exactly one site. Choose any subsets $U_j\subseteq B_j\setminus i$ and real weights $|w_j|\le1$. Both may depend on the state. Fix a classical configuration $z$ of the other bits. For $0<s<1$ put
$$
 H(z)=r^{-1}\sum_{j\sim i} w_j(-s)^{\sum_{h\in U_j}z_h}.
$$
Reveal each other bit independently with probability $0<\beta\le1/2$. There is a statistic $Y\in[-1,1]$ of these reads satisfying, uniformly in $z$,
$$
 |\mathbb E(Y\mid z)-H(z)|\le
 \epsilon=\frac{e^{-L\beta(1-s)/4}}{1-s}
       + \sqrt{2/r}\,L e^L,\qquad L>0 .
$$

Here is an explicit construction. Let $q=(1-\beta+s)/\beta\ge1$, and take the coefficients $g_k$ of
$$
 G(u)=\frac{1-e^{-L(u+1/q)}}{1+qu}
 = q^{-1}\int_0^L e^{-t/q}e^{-tu}\,dt .
$$
Thus $|g_k|\le L e^L$. In a branch with $n$ ones the count of revealed ones has law $K\sim\mathrm{Bin}(n,\beta)$. The generating function of $\mathbb E g_K$ indexed by $n$ is
$$
 \frac{G(u)}{1-(1-\beta)v}
 =\frac{1-e^{-L(u+1/q)}}{1+sv},\qquad
 u=\frac{\beta v}{1-(1-\beta)v}.
$$
This follows by summing the binomial coefficients. Lean checks the corresponding power test in `thinning`. On $|v|=1$, $\Re u\ge-\beta/(2-\beta)$ by direct multiplication. Thus $\Re(u+1/q)\ge\beta(1-s)/4$ by `gap`. The coefficient bound for the difference from $1/(1+sv)$ follows by integrating on the unit circle. Both functions are analytic on a neighborhood of the closed disk. This proves the first error term. The pole in the definition of $G$ is removable.

Use the same site mask across all branches. Conditional on the fixed configuration, let $V_j=w_j g_{K_j}$. If two branches intersect, their covariance equals the inner product of their centered conditional means given the single shared mask bit, by independence of the remaining masks. For each branch these projections onto separate mask bits are mutually orthogonal, so the sum of their squared norms is at most its variance. Applying $2ab\le a^2+b^2$ to pair costs shows
$$
 \operatorname{Var}(\sum_j V_j)\le 2\sum_j\operatorname{Var}(V_j)\le2r(L e^L)^2.
$$
The diagonal accounts for the first copy of the variance. Empty intersections cost zero. See `shared`, `orthogonalBudget` (finite uniform averages, or rational masks by replication), and `overlapBudget`. Clip the average to $[-1,1]$. Its expectation moves by at most the standard deviation relative to the desired bias bound, since the target belongs to that interval (`clipping`). This proves the claim. Independence across branches would give an incorrect variance calculation.

## 2. Pinning a sparse optimizer

Write $R=(\log r)^\gamma$, $p_i=\langle n_i\rangle$, $a_i=rp_i$, $x_i=\sqrt r\langle X_i\rangle$. Positivity gives $x_i^2\le4a_i(1-p_i)$. Set $h(a)=a^2/(1+a)$ and $U=\mathbb E_i(h(a_i)+x_i^2)\le5D$. Fix any $c>0$ and maximize over all density matrices the continuous functional
$$
 S-\lambda D+\lambda U/10,\qquad \lambda=c/R .
$$
It is nonnegative at the zero string. Hence the maximizer has $D\le4/\lambda=O_c(R)$. Bounding $S$ there suffices for every original input up to $cC$, since the extra terms are nonpositive and at least $-\lambda D$. All subsequent one-edge estimates concern this auxiliary maximizer.

Measure a random independent $\beta$ fraction of sites in the Z basis and condition on the outcomes. On average $D$ is unchanged, and convexity gives expected $S'\ge(1-\beta)S$ since each word is destroyed only if its flipped site is measured. For each $i$ separately let $a'_i,x'_i$ denote the posterior numbers when **only other sites** are eligible to be measured. They have means $a_i,x_i$. Including site $i$ can only increase the expected $h$ by convexity and sets its X response to zero. By optimality,
$$
 \mathbb E_{i,\mathrm{reads}}[h(a'_i)-h(a_i)+(1-\beta)(x'_i-x_i)^2]
 \le 10\beta S/\lambda+\beta\mathbb E_i x_i^2=O_c(\beta R).
$$
This is the loss computation in `pinning`, using $S\le2$. In particular $\mathbb E|x'_i-x_i|=O_c(\sqrt{\beta R})$. For light sites $a_i\le T$ the exact convexity remainder
$$
 h(y)-h(a)-h'(a)(y-a)=\frac{(y-a)^2}{(1+y)(1+a)^2}
$$
gives $\mathbb E 1_{a_i\le T}|a'_i-a_i|=O_c((1+T)R\sqrt\beta)$ by Cauchy–Schwarz. The denominator $1+y$ is important for rare large posterior jumps (`residual`, `posterior`, `potBound`).

## 3. Factor the damped parity

For diagonal $F$ off site $i$, use $\mathrm{cov}(B,F)=\langle BF\rangle-\langle B\rangle\langle F\rangle$. Apply step 1 to any branch functions $F_{ij}=(-s)^{\sum_{h\in U_{ij}}n_h}$, choosing weights to align each covariance. The read statistic has covariance with $B$ given by the expectation of its product with the change of the posterior mean of $B$. Indeed the read projections commute with $B$ on the omitted site, and averaging the statistic against the projections produces the diagonal function $\mathbb E(Y\mid z)$. The residual diagonal operator has norm at most $\epsilon$. For $B=rn_i$ its covariance error is at most $2a_i\epsilon$. For $B=\sqrt r X_i$ it is at most $4\sqrt{a_i}\epsilon$, by splitting at bit $i$ and applying Cauchy–Schwarz to the two components of a purification. It follows that
$$
 \mathbb E_e |\mathrm{cov}(\sqrt r X_i,F_{ij})|
 \le O_c(\sqrt{\beta R}+\sqrt R\epsilon),\qquad
 \mathbb E_e 1_{a_i\le T}|\mathrm{cov}(rn_i,F_{ij})|
 \le O_c((1+T)R\sqrt\beta+R\epsilon).
$$
These are bounds on **absolute** errors for independently chosen branch subsets and weights, all evaluated in one state.

Set $l=1+s$ and $F_j=\prod_{i\in B_j}(1-l n_i)$. Replacing the undamped parity off $i$ by $F_{ij}$ on the full deleted branch costs at most $2D\sqrt{1-s}$ in scaled average. In fact the squared difference on $k$ ones is $(1-s^k)^2\le (1-s)k$. Use $|\langle X_i H\rangle|\le2\sqrt{p_i\langle H^2\rangle}$ for diagonal $H$ off $i$ and average by Cauchy–Schwarz. The average branch count is at most $D$.

Discard heavy distinguished sites at cost $\le2D/\sqrt T$ by `heavy`. On light sites decouple $X_i$ by the first covariance bound, then replace $\langle F_{ij}\rangle$ by $\langle F_j\rangle$ at cost at most $4T^{3/2}/r$, since the difference is at most $l p_i$. For each center separately order the light sites. Starting with the heavy factors, append the light factors one by one. Each step replaces the expectation of the new product by the previous expectation times $1-lp_i$, with absolute error $l|\mathrm{cov}(n_i,F_{ij})|$ for exactly the previous subset. The factors are in $[0,1]$ for $2T\le r$. By `telescope`,
$$
 |\langle F_j\rangle|\le\prod_{i\in B_j\ \mathrm{light}}(1-lp_i)+e_j,
 \qquad \mathbb E_j e_j=O_c((1+T)R\sqrt\beta+R\epsilon).
$$
The $r$ terms per star cancel the factor $1/r$ in the second covariance bound. Heavy spectators may have arbitrary joint law. Their initial product has norm at most one.

Multiplying the error by $|x_i|\le2\sqrt T$ and using the sharp [star envelope](../../../../../../Star.lean) on the main term yields
$$
 S\le \sqrt{2/l}\,(1-1/r)^{(r-1)/2}
 +O_c\left(
 R/\sqrt T+R\sqrt{1-s}+T^{3/2}/r+
 \sqrt{\beta R}+\sqrt R\epsilon+
 \sqrt T((1+T)R\sqrt\beta+R\epsilon)\right).
$$
Indeed take the local coordinates $1-lp_i,\sqrt{l/2}\langle X_i\rangle$ on light sites and $1,0$ on others. Their squared sum is at most one by `dampedBloch`. Lean's `star` includes the whole product even at the distinguished site. This use of a scalar product does not assume a product state.

Take $H=\log r$, $T=H^{2\gamma+u}$, $\beta=H^{-8\gamma-4u}$, $1-s=H^{-2\gamma-u}$, $L=H/4$ with $0<u<(1-10\gamma)/5$. The estimation error is smaller than every negative power of $H$ and the largest displayed power error is $O_c(H^{-u/2})$. Let $r$ grow first and then $c$ decrease to zero. This proves the one-edge upper bound uniformly for every fixed $C$.

## 4. Transfer to simultaneous absolute pairs

For new $c>0$ maximize
$$
 A+t\mathbb E_e m_e^2-a D/r,\qquad t=r^{-2},\qquad a=c/R.
$$
Compare with the zero string. Since $A\le5/r$ uniformly, the maximizing state has $D\le6R/c$. Thus the single-edge result applies to it. Measuring a uniform $P_e$ increases $D/r$ on average by at most $1/M$, since the nonselective channel averages identity and conjugation and flips just one occupation. The previous [conditioning inequalities](../Prefix.md) retain absolute pairs up to $2\delta$ and increase mean square by at least $V-5\delta$, where $V=\mathbb E_{e,f}(C_{ef}-m_em_f)^2$ and $\delta\le2r/M$ is the anticommutation fraction. Therefore
$$
 tV\le (2+5t)\delta+a/M\le t^3
$$
eventually. For every input $u$ in the cap, denoting the new maximizer by $v$,
$$
 rA(u)\le S(v)^2+2rt+aD(u)\le 1/e+o(1)+cC .
$$
Here $A(v)\le(\mathbb E|m_e|)^2+\sqrt V$. Lean proves `sparseVariance` and `sparsePairs` on the abstract measurement menu. Send $c$ to zero. The far sum is smaller, and the number of excluded ordered partners per edge is at most $2r^2$.

For sharpness take the same real pure qubit at every site with $\langle X\rangle=1/\sqrt r$, $\langle Z\rangle=\sqrt{1-1/r}$. Then $D\to1/4$, $S=(1-1/r)^{(r-1)/2}$. For disjoint stars the pair factors exactly and is far. A star meets only $1+\binom r2$ stars including itself. This proves all three lower limits.

## Boundary

No argument here forces the diagonal cost to be small. In particular the even prefix $K^{2k}/\mathrm{Tr}(K^{2k})$ itself has $\langle Z_i\rangle=0$ for every site. Conjugation by the product of all X operators fixes each word when $r$ is odd and reverses every $Z_i$. Even changing the reference string leaves $D=r/2$. Convex mixtures of complement-related sparse states can share that same cost. A low-cost decomposition for the actual prefix is not supplied by symmetry. The logarithmic exponent is a sufficient range of the estimator proof. No necessity at exponent $1/10$ is asserted.

## 5. A necessary condition on unrestricted candidates

Here is a test that applies even to the unbiased signed prefix. Write $W(\rho)=r\mathbb E 1_F|C|$. Choose a mask independently of the state. Each site may be included with probability at most $b<1/2$, with arbitrary dependence across sites. Read the masked Z bits. For each resulting state $v$ define the best diagonal prediction cost
$$
 D_*(v)=\frac rM\sum_i\min\{\Pr_v(n_i=0),\Pr_v(n_i=1)\}.
$$
It is the best expected number of mistakes per star after the read. Each product $P_eP_f$ survives nonselective measurement unchanged unless the mask hits one of its two flipped sites, in which case its mean vanishes. Convexity over outcomes and the union bound yield $\mathbb E W(v)\ge(1-2b)W(\rho)$. The argument also works after first decomposing the input as any convex mixture and giving its component label to the predictor, by convexity of $W$. The mask law and choice of primal or dual coordinates can depend on that label. Use the same real gauge throughout each branch.

Put $q_r=\Pr(D_*(v)>C(\log r)^\gamma)$. The uniform bound $W\le5$ and the sparse result give
$$
 (1-2b)W(\rho)\le e^{-1}+o(1)+5 q_r .
$$
Thus if $b=o(1)$ and $q_r=o(1)$ the sharp upper bound holds. In the reverse direction, if $W\ge e^{-1}+\delta$, take $b\le\delta/20$. Since $W\le5$, necessarily $q_r\ge\delta/10-o(1)$ for **every** such prediction scheme and every fixed $C$. This is the scalar inequality `escape` in Lean. The probability requirement alone gives no lower bound on $W$.

For example, the equal mixture of the attaining product state and its all-bit complement has raw cost $r/2$ and the same far correlations as the product. Reading one uniformly chosen site predicts its orientation with error $p=(1-\sqrt{1-1/r})/2$, so predicting each unread bit by the observed bit has error $2p(1-p)=1/(2r)$. In contrast, the maximally mixed state has the same raw cost, vanishing far signal, and error $1/2$ on each unread bit. The actual prefix is not identified with either state by its raw cost.

## 6. Coherent unions and high eigenvalues

Fix $0<\gamma<1/10$, write $L_r=M(\log r)^\gamma/r$, and fix any positive constants $c_1,c_2$. Take a set $U$ of at most $\exp(c_1 L_r)$ reference strings. All states supported in their union of Hamming balls of radius $c_2L_r$ satisfy the same sharp upper bounds, **including arbitrary coherent cross terms**.

To see this, fix $\gamma<\gamma'<1/10$ and sample the Z bits independently at rate $b=(\log r)^{-(\gamma'-\gamma)/2}$. Pick the reference with the fewest sampled disagreements. For a fixed full string let $d_j$ be the distances to the references and $N_j$ the sampled distances. Since $\mathbb E e^{-N_j}\le\exp[-(1-e^{-1})bd_j]$, one has
$$
 \mathbb E\max_j\{(1-e^{-1})bd_j-N_j\}\le\log|U|
$$
by the sum bound on exponentials and Jensen. The selected reference has expected sampled distance at most $b\min d_j$. Thus its expected full distance is at most $(\min d_j+b^{-1}\log |U|)/(1-e^{-1})$. Average over the diagonal Born distribution. The posterior best predictor has at most this many expected errors. Markov's inequality gives $q_r=o(1)$ at exponent $\gamma'$. Apply §5, or its identical one-edge version with survival $1-b$. This also works if only the **expected distance to the nearest reference** is bounded by $c_2L_r$.

There is a consequence for unrestricted signed extremizers. Write $T$ for either of the Hermitian operators
$$
 T=\sqrt r\,\mathbb E_e\sigma_e P_e,
 \qquad
 T=r\,\mathbb E_{e,f}1_F\tau_{ef} P_eP_f,
$$
with arbitrary signs, and put $g=e^{-1/2}$ or $1/e$ respectively. Let $w=1$ or $2$ count the maximal number of flipped bits. For the diagonal projection $Q_j$ onto distance at most $j$ from $U$, the variational principle gives
$$
 \|Q_j T Q_j\|\le g+o(1)
$$
uniformly for $j\le c_2L_r$. These two bounds are sharp even for $U=\{0\}$ and all positive signs. Truncate the attaining product to that ball. Its lost squared mass is at most $D/(c_2(\log r)^\gamma)=o(1)$ by Markov, and the full operator norms are bounded by 2 and 5 respectively. Thus both Rayleigh quotients change by $o(1)$.

For $j+wk\le c_2L_r$, finite propagation gives
$$
 \|T^k Q_j\|\le(g+o(1))^k .
$$
Indeed every intermediate vector stays inside the largest ball union, so each step can use that compression (`walkBound`). In particular every **individual diagonal return** obeys $\langle z|T^{2k}|z\rangle^{1/(2k)}\le g+o(1)$ for $1\le k\le c_2 L_r/w$, taking $U=\{z\}$. The estimate on the root is uniform in this range.

For fixed $\delta>0$, let $P$ be the full spectral projection onto $|T|\ge g+\delta$. The spectral theorem gives $\|PQ_j\|\le[(g+o(1))/(g+\delta)]^k$ by the power bound. Equivalently, for one extremal eigenvector the recursion
$|\lambda|\,\|Q_j v\|\le(g+o(1))\|Q_{j+w}v\|$ gives the same conclusion (`confinement`). Taking $j=\lfloor c_2 L_r/2\rfloor$ and $k=\lfloor c_2 L_r/(2w)\rfloor$ shows that any fixed excess forces exponentially small mass in **every** such union. This argument uses original computational labels in the real gauge. It also holds after exchanging the two sides and redoing that gauge.

The diagonal return scale just reached is still much shorter than the $Mr$ prefix. Taking a trace over $2^M$ labels and a $2k$-th root costs $2^{M/(2k)}$, which diverges at $k=O(L_r)$. A bound on returns confined to these radii cannot by itself complete the unrestricted estimate.
