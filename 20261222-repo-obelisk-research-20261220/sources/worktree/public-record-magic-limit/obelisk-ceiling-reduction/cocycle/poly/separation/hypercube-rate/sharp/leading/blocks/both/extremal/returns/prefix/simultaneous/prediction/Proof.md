# What sparse prediction can and cannot prove

These are written deductions. [Probe.lean](Probe.lean) checks specific components. The unrestricted energy maximum is still open.

## 1. Two lists of bits and a transpose symmetry

Use odd $r$, $M=2^{r-1}$, and the site and center sides of one incidence cube, labeled by even and odd vertices. Deleting a common coordinate makes the incidence matrix $A$ symmetric with $A^2=I$ over the binary field. Each vertex has degree $r$ and distinct vertices in one part have zero or two common neighbors. Write $B_j$ for a star. In the [real gauge](../../../../README.md) use
$$
 Q_j=Z_{B_j},\quad R_j=Y_{B_j},\quad
 P_{ij}=X_i Z_{B_j\setminus\{i\}}=-\mathrm i Y_i Q_j,\qquad
 T_\sigma=\frac{1}{M\sqrt r}\sum_{i\sim j}\sigma_{ij}P_{ij}.
$$
The two measurement lists are $Z_i$ and $R_j$. Each list commutes internally. Across lists anticommutation occurs exactly on incidences. While $P_{ij}$ flips bit $i$ of the first list it flips bit $j$ of the second. All statements use a single physical state per experiment.

Put $D_{xx}=\mathrm i^{|x|}$ and $F_{yx}=2^{-M/2}(-1)^{y^TAx}$. The unitary involution $U=DFD^*$ interchanges $Z_i$ and $R_i$, and interchanges $Y_i$ and $Q_i$. Indeed $F$ interchanges a single Z with the opposite X star, and $DXD^*=Y$ locally. Consequently $UP_{ij}U^*=-P_{ji}$ and
$$
 U\rho_{\sigma,k}U^*=\rho_{\sigma^T,k},\qquad
 \rho_{\sigma,k}=T_\sigma^{2k}/\operatorname{Tr}(T_\sigma^{2k}).
$$
Hence transposition preserves the maximal norm. These are identities of the labeled laws, even when the signing has no symmetry. In particular, the dual bits use Y **products**. Treating them as individual Y bits would change the prediction experiment.

## 2. Sharp lower bound for two global predictors

For either list the experiment is to read at most $q=o(M)$ bits, possibly adaptively, and predict its entire bit string. Risk is the expected fraction of errors including the already read positions. No external state label is provided. Write $p_Z,p_R$ for the two minimum risks on separate copies of the same state. Then, uniformly over all states,
$$
 \boxed{p_Z+p_R\ge\tfrac12-o(1).}
$$
The result holds for any $o(M)$-bit classical encoding of the respective strings. The decoder can have only $\exp(o(M))$ output strings. Randomness can be fixed for each experiment. Expected sublinear query budgets also work by stopping at a larger sublinear depth and applying Markov's inequality.

### A fixed-field estimate

On a $d$-regular bipartite cube with $m$ vertices per side, consider arbitrary Hermitian involutions $Z_i,R_j$ with the stated commutations. We need only degree $d$ and at most two common stars for distinct sites. For all fixed signs, the sum of the two signed mean magnetizations is at most
$$
 1+\eta_d,\qquad \eta_d=t+\left(\frac{t+2}{td}\right)^{1/4},\qquad t=d^{-1/5}.
$$
Absorb signs into the involutions. Maximize $z+w+t u$ over states, where $z,w$ are the two signed means and $u=m^{-1}\sum_i\langle Z_i\rangle^2$. Measure one uniformly random Z, conditioning on its result. The expected $z$ is unchanged. The expected loss of $w$ is at most $d/m$ by the crossed incidences. For commuting Z observations the expected increase of $u$ is at least $V/m$ where
$$
 C_{ih}=\langle Z_iZ_h\rangle-\langle Z_i\rangle\langle Z_h\rangle,
 \quad V=m^{-1}\sum_{i,h} C_{ih}^2 .
$$
This follows by the two-outcome conditional variance identity in [Conditioning.lean](../../Conditioning.lean), including deterministic outcomes. Thus $tV\le d$ at the maximizer.

Put $L_j=d^{-1}\sum_{i\sim j} Z_i$, with mean $a_j$ and variance $v_j$. Write $b_j=\langle R_j\rangle$. Since $L_j$ anticommutes with $R_j$, taking real parts gives $|a_j b_j|\le\sqrt{v_j}$ by Cauchy–Schwarz on $L_j-a_j I$ and $R_j$. Also $a_j+b_j\le1+a_j b_j$. Jensen twice gives
$$
 (\mathbb E_j v_j)^2\le\mathbb E_j v_j^2
 \le\mathbb E_j d^{-2}\sum_{i,h\sim j} C_{ih}^2
 \le(d+2V)/d^2.
$$
The diagonal contributes at most $d$ and each distinct pair occurs at most twice. Averaging $a_j+b_j$ and paying at most $t$ for the reward proves the estimate. Lean checks `budget`, `incidenceSquares`, `trade`, `charge`, and `sumLimit`.

### Passing to subexponential lists of forecasts

This is where the specific cube geometry matters. Fix $d<r$ first. Partition both sides by the parity of the last $r-d$ coordinates. Within **one** such parity, the bipartite anticommutation graph splits into $n=2^{r-d-1}$ disjoint $d$-cubes, one per surviving suffix. Measurements in different blocks of this parity commute across both lists. The two parities will be estimated separately, with no simultaneous measurement of their incompatible observables.

Restrict both decoder lists to this parity. For either list and a fixed measured full string, let $f(c)$ be the mean signed agreement with codeword $c$ (one for correct, minus one for incorrect). The best possible score is at most $\mathbb E\max_c f(c)$. Select two disjoint uniform samples of $s$ whole blocks for Z and R, respectively. Choose $s=o(n)$ tending to infinity with $\log(2+|\mathcal C_Z|+|\mathcal C_R|)=o(s)$. Such a choice exists since $d$ is fixed. On each sample read the corresponding list, select the best empirical codeword, then assess its signed agreement on the untouched blocks.

For completeness the uniform approximation costs $o(1)$ in mean. For fixed block scores in $[-1,1]$, a uniform sample without replacement obeys
$\Pr(|g-f|>u)\le2\exp(-su^2/2)$.
Indeed, expose the random ordered sample. The Doob martingale for the sum has conditional increment range at most two, since the correction for future draws multiplies the centered observation at draw $k$ by $(n-s)/(n-k)$. The centered exponential moment at parameter $v$ is bounded by $\exp(v^2/2)$, by integrating the tilted variance bound of one twice. Multiply the conditional bounds and optimize. Take a union bound over codewords and $u=(\log(2+|\mathcal C_Z|+|\mathcal C_R|)/s)^{1/4}$. Selecting the empirical best loses at most $2u$ on the good event. Removing the two samples changes a bounded average by at most $4s/n$.

These estimates for each side use only the marginal experiment on that side. In the joint experiment the other sample commutes with all measurements on the untouched blocks and the first sample. Ignoring its outcomes gives the same marginal on those blocks. Conditional on **both** samples, both forecasts are fixed. Apply the fixed-field estimate to the remaining blocks, then average. This bounds the sum of the expected list maxima by $1+\eta_d+o(1)$ on this parity. Apply the argument on the other parity too. Maximizing separately on each parity only increases the scores. Let $r$ grow and then $d$ grow. Since a risk $p$ has signed score $1-2p$, the claimed result follows.

### Implication for maximizing prefixes

For every $k>0$, the two Z risks for $\sigma$ and $\sigma^T$ sum to at least $1/2-o(1)$. Thus for **at least one norm-maximizing signing** the optimal sparse Z risk is at least $1/4-o(1)$ at $k=Mr$. The same applies to each transpose-invariant signing, including flat signs, or one equivalent to its transpose under gauge and cube relabeling. This does not show that both risks are large for every maximizing signing. In particular a universal proof requiring the Z prediction cost $r p_Z$ to be polylogarithmic for every optimizer cannot work.

## 3. A pure benchmark state with both risks tending to one quarter

In original cube coordinates let $a$ be the largest even integer at most $(r-1)/2$. Take sites $I$ of weight at most $a$, and centers $J$ of weight at least $a+3$. No incidence joins these sets. Both have density $1/2+O(r^{-1/2})$ by binomial symmetry and the central coefficient bound. Write $B=I^c$ on the site side. Set $\theta=\tfrac12\arcsin(1/\sqrt r)$, $c=\cos(2\theta)$, and $\chi_j(z)=(-1)^{\sum_{i\sim j}z_i}$. Take the tensor product of the real qubit $(\cos\theta,\sin\theta)$ on each site of $I$ and the following pure state on $B$:
$$
 \psi_B(z)=2^{-|B|/2}\,\mathrm i^{|z|}\exp\left(\mathrm i\theta\sum_{j\in J}\chi_j(z)\right).
$$
1. Every site in $I$ has Z mean $c$. Each center in $J$ has R mean $c$. To see the second statement remove the diagonal $\mathrm i^{|z|}$, so R acts by flipping its star. This changes the sign of precisely its own character by the common-neighbor parities. Taking the mean gives $c$. The mixed list $Z_I,R_J$ therefore has defect cost $r(1-c)(|I|+|J|)/(2M)\to1/4$.
2. The Z bits on $B$ are uniform. The R bits on centers of weight at most $a-1$ are jointly uniform since their nonempty products are nontrivial Y products on real product qubits. Invertibility of $A$ rules out an empty support. Each uniform string has length $(1/2+o(1))M$. Even if other observations are correlated with it, a list of $\exp(o(M))$ strings has expected best agreement $o(1)$ on these bits by the same exponential moment estimate. Thus both global risks are at least $1/4-o(1)$. Predict zero on the respective biased portion and guess the others fairly to obtain matching upper bounds. This state is pure, so no convex decomposition can supply a different orientation label.
3. On centers of weight at most $a-1$ the real product formula gives $\langle P_{ij}\rangle=c^{r-1}/\sqrt r$. On sites of weight at least $a+4$ every incident center lies in $J$. The ratio of amplitudes on flipping $i$ is $\mathrm i(-1)^{z_i}\exp(-2\mathrm i\theta\sum_{l\sim i}\chi_l)$, and the Z mask of $P_{ij}$ cancels the site sign and adds $\chi_j$. The incident characters are independent fair signs because the columns are independent and supported in $B$. The expectation is again $c^{r-1}/\sqrt r$. Only an $O(r^{-1/2})$ fraction of edges remains. Their scaled absolute contribution tends to zero by Cauchy–Schwarz and the [incident energy bound](../../../../../../../Energy.lean), applied to one component by padding. Thus the scaled signed flat and absolute edge scores both tend to $e^{-1/2}$.
4. For the far-pair score $W$, pull the observables back through the commuting diagonal gates. Each support is now inside distance two of its flipped site, since only gates through that site affect it. Products at site distance greater than four factor on the input product. The remaining ordered pairs have probability $O(r^4/M)$, negligible even after scaling by $r$. All separated pairs are far. Hence $W\to1/e$.

This is a sharp obstruction to prediction in both global descriptions at the benchmark. The example is not claimed to be an eigenstate or a signed prefix.

## 4. Adaptive mixed measurements and a stronger sufficient condition

Choose $I,J$ with no edge joining them, and $|I|+|J|=(1-o(1))M$. The menu $Z_I,R_J$ commutes. Measure at most $q$ of these coordinates by a classical adaptive tree with no repeated query on a path. From the transcript forecast the whole menu. Score success by at most
$$
 L=\lceil C M (\log r)^\gamma/r\rceil
$$
actual wrong bits, with $0<\gamma<1/10$ and $C>0$ fixed. The input is now the actual maximizing prefix. Let $B_*=\|T_\sigma\|=\sqrt r E_r$ and $p_r=(1-1/r)^{(r-1)/2}$. Write $P$ for success probability. Then
$$
 \boxed{
 P\,[B_*^2-(e^{-1/2}+o(1))^2]
 \le B_*^2/r+2B_*\sqrt{2q/M}/p_r+O(r/L^2).
 }
$$
The small term inside the bracket is uniform at a given uncovered fraction tending to zero. In particular, **any probability bounded below by a positive constant suffices** at $q=o(M)$. The same conclusion follows from a positive probability of conditional mean mistakes $\le L$, by doubling the cutoff and applying Markov. These conditions are sufficient, and their necessity is open.

### 4a. Cost of the adaptive tree

Let $\mathcal D$ be dephasing between leaves. Each term flips at most one selected bit. For each $i\in I$ let $F_i$ project onto strings for which bit $i$ is ever requested. This depends only on the other coordinates, since two strings differing just there follow the same path until the first request of $i$. Thus $F_i$ commutes with $Y_i$ and every $Q_j$ with $j\notin J$. Similarly let $G_j$ mark requests of $R_j$. The exact dropped operator is
$$
 T-\mathcal D(T)=\frac{1}{M\sqrt r}
 \left(\sum_{i\in I,j\sim i}\sigma_{ij} F_i P_{ij}
 +\sum_{j\in J,i\sim j}\sigma_{ij}G_j P_{ij}\right).
$$
Indeed a bit flip changes leaf precisely when the original path queries it. This argument works on the joint eigenspaces and does not assume all bit assignments occur.

For any unit vector $v$, take the real Hilbert arrays $F_iY_i v$ on $I$ (zero elsewhere) and $-\mathrm i Q_jv$ off $J$ (zero on $J$). The cross inner product vanishes off incidences because the underlying Hermitian factors commute. The first array has total squared norm $m_Z=\sum_i\langle F_i\rangle$ and the second at most $M$. The [matching sweep](../../../../Walk.lean) with sine $1/\sqrt r$ and negative or positive signs yields a scaled absolute sum at most $\sqrt{m_Z/M}/p_r$. For the half cube pad the opposite component with zeros in both arrays. This weighted version is `adaptiveSweep` in Lean, with a zero array handled directly. Transpose for the second sum. Since $m_Z+m_R\le q$ pointwise in expectation,
$$
 \|T-\mathcal D(T)\|\le\sqrt{2q/M}/p_r=:\Delta .
$$
No bound on the probability of querying each specific coordinate is needed. Since $\mathcal D(T^2)\succeq\mathcal D(T)^2$ by block multiplication, postmeasurement mean square loses at most $2B_*\Delta$.

### 4b. Localized operator norm in the mixed menu

Compress to strings with at most $2L+2$ mistakes relative to any fixed menu forecast. In every unit vector of this subspace, the terms with $i\in I$ have scaled absolute sum at most
$(1-|J|/M)e^{-1/2}+o(1)$.
To prove it, condition on all outside Z bits. Each retained term commutes with that read. On each branch replace the outside by zero bits, absorbing any changed sign in the absolute value. Flip the forecast to zero on $I$ by local X gates. The resulting state has mean defect cost $O((\log r)^\gamma)$ and the terms run only over centers outside $J$.

Here the [previous sparse proof](../Proof.md) applies with the following explicit restriction. In its §2 maximize the same penalized objective with the first reward summed only on the retained edges, keeping denominator $Mr$. All estimates of the penalty and loss are unchanged because the reward is smaller and each term still has one flipped site. In §3 use weight zero on every deleted edge in the first covariance estimate. Bound the nonnegative main term by the full star envelope at each retained center, paying it only $M-|J|$ times. The absolute errors are bounded by the same all-star errors. This gives the claimed prefactor. Only Z sparsity is used on these conditional branches. Applying the same argument after transposition bounds the terms with $j\in J$ by $(1-|I|/M)e^{-1/2}+o(1)$. Those two calculations may use different auxiliary conditionings because they bound two separate sums of the original state. The remaining edge fraction is $1-(|I|+|J|)/M=o(1)$ by independence and regularity. The incident energy bound charges $o(1)$ there. This proves the compressed norm bound $g_r=e^{-1/2}+o(1)$.

### 4c. From a prefix to the probability of actual errors

At $k=Mr$ the [power bound](../../Prefix.md) gives $\operatorname{Tr}\rho T^2\ge(1-1/r)B_*^2$. After pinching, use on each leaf the fixed forecast for that leaf. On the whole Hilbert space set $f=\cos\theta(h),g=\sin\theta(h)$ for distance $h$ to this forecast, where $\theta$ is zero up to $L$, linear up to $2L$, and $\pi/2$ thereafter. The filtered near weight is at least the success probability. The two filters preserve total weight. The operator $T$ moves by at most one bit, so applying $T$ to the near part has norm at most $g_r$ times its norm by §4b with the extra shell.

The filters change $T^2$ by $O(r/L^2)$ in norm. Expand it as a sum of Pauli products of total absolute coefficient $r$. Each moves at most two bits, and the new coefficient multiplier is $\cos(\theta(h')-\theta(h))$, differing from one by at most $\pi^2/(2L^2)$. This bound uses the joint spectral projections and unitarity of each product. Apply it separately to each leaf and average. The far part costs at most $B_*^2$. Combining proves the displayed bound when $B_*>g_r$, and otherwise the inequality is automatic. The argument also permits a supplied convex decomposition label with a different menu and tree per component, provided the asymptotic bounds on uncovered fraction and depth are uniform. The initial lower bound is then used on average.

## 5. Remaining implication

The missing step is a positive lower bound for such a mixed prediction success probability on maximizing prefixes, or an independent witness of a fixed energy excess. The two-list uncertainty bound applies to incompatible **global** forecasts. It does not contradict joint prediction of a large independent set. The explicit pure state demonstrates why the distinction matters. The earlier equivalence between the unrestricted maximum of $W$ and $B_*^2+o(1)$ and the comparison with optimized $G_2$ are inherited from [the prefix reduction](../../README.md).
