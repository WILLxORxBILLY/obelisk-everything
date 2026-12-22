# Allowing the final Pauli list to depend on the transcript

This is a written argument with the kernel boundary described in the [report](README.md). The unrestricted constant remains open.

## State, observation, and target

Use one odd cube with $M=2^{r-1}$ even sites and $M$ odd centers. $A$ is the binary incidence matrix, symmetric after deleting a common coordinate. It squares to identity modulo two. Write $B_j$ for the neighbors of $j$, $Q_j=Z_{B_j}$, $R_j=Y_{B_j}$ and
$$
 P_{ij}=-\mathrm iY_i Q_j=X_i Z_{B_j\setminus\{i\}},\quad
 T=\frac1{M\sqrt r}\sum_{i\sim j}\sigma_{ij}P_{ij},\quad
 p_r=(1-1/r)^{(r-1)/2},\quad \alpha=e^{-1/2}.
$$
All signs are real and independently selectable. Use a norm-maximizing signing, $B=\|T\|=\sqrt r E_r$, and $\rho=T^{2Mr}/\operatorname{Tr} T^{2Mr}$. The [earlier conditioning result](../../../Prefix.md) identifies the maximum scaled absolute far-pair sum with $B^2+o(1)$. Specifically, for $e=(i,j),f=(h,l)$ the far indicator requires $i\notin B_l$ and $h\notin B_j$, and the sum uses $r\mathbb E_{e,f}1_F|\langle P_eP_f\rangle|$ for independent uniform edges. The target is $1/e$.

The observer makes at most $q$ binary projective reads of individual $Z_i$ or $R_j$, with adaptive choice and no free state preparation or corrective gates. Repeated and incompatible reads are allowed here. After the transcript the observer picks a set $I$ of sites and $J$ of centers with no incidence between them. The list $Z_I,R_J$ commutes. The observer forecasts the outcomes of measuring this list **on the resulting state**. A previously read value need not survive an incompatible read. Uniformly over leaves require $|I|+|J|=M-o(M)$. Let $P$ be the probability of at most $L=\lceil C M(\log r)^\gamma/r\rceil$ mistakes for fixed $C>0,0<\gamma<1/10$.

## 1. A channel estimate with no common list

Let $V$ stack the Kraus operators of the tree into the orthogonal sum of the output Hilbert spaces, one per leaf. It is an isometry. Lift output observables identically to each summand. For any unit vector $v$, use the following arrays in the realification:
$$
 L_i=VY_i v,\quad U_i=Y_i Vv,\quad D_j=-\mathrm iVQ_jv,\quad W_j=-\mathrm iQ_j Vv .
$$
Each vector is unit. Each of the two cross Gram matrices $\langle L_i,D_j\rangle_{\mathbb R}$ and $\langle U_i,W_j\rangle_{\mathbb R}$ is zero off the incidence support. That is because the product of the two Hermitian factors there is Hermitian before multiplication by $-\mathrm i$.

**First query of an endpoint.** For $Y_i$ every allowed probe commutes with it except $Z_i$. Leaves never querying $Z_i$ contribute zero to $\|L_i-U_i\|^2$. The total squared norms of $L_i$ and $U_i$ on the remaining leaves both equal the probability of ever querying $Z_i$ on $v$. Indeed the disjoint prefixes immediately before the first such query commute with $Y_i$, and each remaining subtree is trace preserving when outcomes are summed. The squared difference is at most four times that probability. For $Q_j$ the unique exception is $R_j$ by $A^TA=I$ over the binary field. Hence
$$
 \sum_i\|L_i-U_i\|^2+\sum_j\|D_j-W_j\|^2\le4q .
$$
This counts distinct queries in expectation, even if numerous repetitions follow. See `firstHit` and `branchCost` in [Lean](Probe.lean).

**Preserving the support while subtracting.** The cross terms involving only one perturbed endpoint may have entries outside the cube. For $a>0$ use the direct sum
$$
 X_i=(L_i-U_i,aU_i),\qquad Y'_j=(aD_j,D_j-W_j).
$$
Their real inner product equals $a(\langle L_i,D_j\rangle-\langle U_i,W_j\rangle)$ exactly. Thus the combined arrays satisfy the needed support constraint. Their total squared norms sum to at most $4q+2Ma^2$.

Apply the [matching sweep](../../../../../Walk.lean) with sine $\pm1/\sqrt r$ aligned to the difference and cosine $\sqrt{1-1/r}$. Pad the unused parity component by zero. The sweep preserves squared norm and its projection extracts precisely the incident sum. Twice the inner product is bounded by the sum of squared norms. For $T'=V^*TV$ this gives
$$
 2a p_r M |\langle v,(T-T')v\rangle|\le4q+2Ma^2 .
$$
Take $a=\sqrt{2q/M}$, or let $a$ tend to zero if $q=0$. The result is
$$
 \boxed{\|T-T'\|\le \Delta=\frac{2\sqrt{2q/M}}{p_r}.}
$$
The kernel proves the combined supported-array inequality `channel`, using the earlier sweep, and `tune`. The same conclusion holds for any isometry satisfying the displayed disturbance bound uniformly in $v$. The earlier fixed-list bound has a better constant for its narrower domain.

## 2. Transfer to actual prefix prediction

The [previous localized norm argument, §4b](../Proof.md) is uniform over all allowed final lists and all forecasts. For clarity, a state supported on a list ball of radius $2L+2$ contributes at most $(1-|J|/M)\alpha+o(1)$ on edges with $i\in I$, by conditioning the outside Z bits and applying the sparse star bound only to centers outside $J$. The transpose argument charges at most $(1-|I|/M)\alpha+o(1)$ on the edges with $j\in J$. The remaining edge fraction is $1-(|I|+|J|)/M=o(1)$ and the squared incident bound makes its contribution $o(1)$. Thus the compression has norm at most $g=\alpha+o(1)$. A term moves at most one measured bit, so $T$ restricted to a ball of radius $2L$ also has norm at most $g$, including leakage.

The [prefix power estimate](../../../Prefix.md) gives $\operatorname{Tr}\rho T^2\ge B^2-B^2/r$. Since $V^*T^2 V-(V^*TV)^2=V^*T(1-VV^*)TV\succeq0$, the output has second moment at least $B^2-B^2/r-2B\Delta$. On each leaf separately, split into near and far using the cosine and sine filters of [§4c](../Proof.md), with angle increasing from zero to $\pi/2$ between distances $L$ and $2L$. Each product in $T^2$ moves at most two bits and the sum of absolute coefficients is at most $r$. Therefore the loss is at most $\pi^2 r/(2L^2)$. The near filter has weight at least $P$. Combining, with the inequality automatic when $B\le g$, gives
$$
 \boxed{P(B^2-g^2)\le B^2/r+4B\sqrt{2q/M}/p_r+\pi^2 r/(2L^2).}
$$
Thus $q=o(M)$ and success bounded away from zero on a maximizing prefix in each sufficiently large odd dimension suffice for closure. The statement does not prove such success. The estimate controls disturbance of the actual tree, not the result of applying a separate hypothetical tree for each orientation.

### A weaker probability requirement at smaller budgets

Write $S=M(\log r)^\gamma/r$. Suppose $B\ge\alpha+\delta$ along a subsequence for fixed $\delta>0$. Fix **any constant** $D>0$, and take $h=\lceil DS\rceil$. For a projection $Q$ onto any one allowed ball of radius $L$, every power up to $h$ stays within the ball of radius $L+h$. The localized bound still applies for this fixed larger constant, so $\|T^h Q\|\le(\alpha+o(1))^h$. By the spectral theorem, for $H=1_{|T|\ge\alpha+\delta/2}$,
$$
 \|HQ\|\le[(\alpha+o(1))/(\alpha+\delta/2)]^h .
$$
Lean checks `confined` and `high`. Every Pauli translate of $Q$ is another such ball because conjugation only changes forecast signs. Each leaf Kraus operator is a linear combination of Pauli words with sum of absolute coefficients at most one by expanding the projectors. Hence $\|Q K_{\rm leaf} H\|$ has the same bound. Summing the squared bound over at most $2^q$ leaves controls the high spectral probability. The low spectral share of $\rho$ is at most $2^M((\alpha+\delta/2)/B)^{2Mr}$ by retaining one top eigenvalue in the denominator. These two shares add since $\rho$ commutes with $H$.

In particular, if $q\le cS$, **for every fixed $A_0>0$**, eventually $P\le e^{-A_0 S}$ on that subsequence. Choose $D$ after $A_0,c,\delta$, then let $r$ grow. Consequently even $P\ge e^{-O(S)}$ at this budget would suffice. This argument uses an actual spectral prefix. A generic state with the same Rayleigh quotient need not have the same spectral tail.

At this smaller budget one can even remove the reads in the sufficient condition. For any state, let $p_{\max}$ be the largest probability of a single list ball before measurement with the same allowed coverage and radius. For every leaf expand its Kraus operator into Pauli words as above. By the triangle inequality on a purification, $\|Q K_{\rm leaf}\sqrt\rho\|_F\le\sqrt{p_{\max}}$, since each summand translates the ball. Thus $P\le2^q p_{\max}$. Conversely any single ball is a zero-query strategy. At $q=O(S)$ the existence of an $e^{-O(S)}$ success is therefore equivalent to a **single** such ball having mass $e^{-O(S)}$. This equivalence concerns the sufficient test, not necessity of that test for the limiting constant.

## 3. A coherent example requiring a growing number of final lists

We show a threshold at the benchmark. A fixed final list fails on the example even with sublinear incompatible probes. The example does not disprove the rare-success test, or assert anything about which signings are maximal.

Let $b=\lfloor\log_2 r\rfloor$, $n=2^b$. Partition the first $r-1$ directions into $b$ disjoint groups of the same largest possible odd length $t$ (leave unused coordinates aside). Color a vertex by the $b$ group majorities. Each of the $n$ regions has exactly $M/n$ sites and the same number of centers, since the last direction fixes parity. Within every region the proportion within a fixed distance of its boundary is $O(b/\sqrt t)=o(1)$, by the central binomial bound for each group, also conditional on its majority. Reserve one site per region as an orientation bit. Omit centers adjacent to these markers and omit all centers whose neighbors are not in their own region. Denote the remaining centers in region $h$ by $J_h$ and the nonmarker sites there by $I_h$. Each list has $(1-o(1))M/n$ entries uniformly. Almost all sites have all neighbors in their own $J_h$, by the same boundary estimate and at most $O(n r^2)$ additional losses.

Use $\theta=\tfrac12\arcsin(1/\sqrt r)$. On $I_h$ let $u_h$ be the tensor power of $(\cos\theta,\sin\theta)$, and put
$$
 v_h(z)=2^{-|I_h|/2}\,\mathrm i^{|z|}
 \exp\left(\mathrm i\theta\sum_{j\in J_h}(-1)^{\sum_{i\sim j}z_i}\right).
$$
Form the pure state
$$
 \Psi=\bigotimes_{h=1}^n \frac{|0\rangle u_h + |1\rangle v_h}{\sqrt2}
$$
where the normalization $1/\sqrt2$ applies **inside each factor**. The markers are physical sites of the original cube. This is a coherent sum over $2^n$ orthogonal words of orientations.

**Energy.** For almost all incidences, $\langle P_{ij}\rangle=p_r/\sqrt r$ in every orientation word, by the real product and independent-character calculations of [§3 of the preceding proof](../Proof.md). For the second calculation all stars through $i$ are retained, and their character vectors remain independent on $I_h$ because their entire supports lie there. Off-diagonal orientation terms are zero for any word not flipping marker bits. The discarded fraction of edges contributes $o(1)$ after scaling by the earlier incident energy bound and Cauchy–Schwarz. Thus both the flat signed score and absolute one-edge score tend to $\alpha$. For pairs, within each orientation word the phase gates pull each term back to distance at most two from its flipped site. At distance greater than four the means factor. The exceptional fraction $O((r^4+n)/M)$ from distance and marker flips is negligible even after scaling by $r$. The uniform absolute far sum is at most the average over orientation words plus this loss. Its lower bound follows from the square of the signed mean and the excluded fraction $O(r^2/M)$. Thus $W(\Psi)\to1/e$.

**Attainment.** Read the $n$ marker Z bits. In region $h$ forecast zero on $Z_{I_h}$ if its marker is zero, and zero on $R_{J_h}$ otherwise. These lists commute across regions. All selected means equal $\cos(2\theta)$, by the same calculation as in the preceding proof. Thus expected mistakes are at most $M/(2r)$ and the chance of exceeding $L$ tends to zero. The input is pure, so free convex decomposition labels do not identify its orientation word.

**Lower bound.** Fix $\epsilon>0$. Suppose the tree may use at most $2^{(1-\epsilon)n}$ different final lists, even with $q=o(M)$ queries. Assign to each such list the orientation string obtained by taking its majority type in each region after restricting to $Z_{I_h}$ and $R_{J_h}$. The removed coordinates total $o(M)$, and in each region the number of retained coordinates cannot exceed $M/n$ by matching along the unused last direction. The sum of the regional shortfalls from $M/n$ is $o(M)$ uniformly. Consequently, on a word differing in at least $\delta n$ regions from this majority, there are at least $\delta M/2-o(M)$ coordinates of the wrong type (Lean's `wrong`). These outcomes are jointly uniform in that word. The Z outcomes on $v_h$ are uniform, while the R outcomes on $u_h$ are uniform by independence of the masks and vanishing single-qubit Y means. Different regions factor.

Choose $0<\delta<1/2$ with $H_2(\delta)<\epsilon$. The fraction of orientation words close to any majority string is at most $2^{-n(\epsilon-H_2(\delta))}$ by the binary binomial bound and the union bound. Their coherent component has this upper bound on its squared norm. For every remaining word and every leaf, each Pauli translate of the success ball has probability $2^{-\Omega_\delta(M)}$ because $L=o(M)$ and a positive fraction of the coordinates are fair. Expanding the leaf Kraus operator as above preserves that amplitude bound. Summing coherently over words costs at most $2^{n/2}$ in amplitude. Summing over leaves costs at most $2^q$ in probability. The total for these words still tends to zero since $n+q=o(M)$. The success operator is a contraction, so the close component contributes at most its norm in amplitude. The triangle inequality finishes the proof.

Thus **$n-o(n)$ bits of list choice are necessary for nonvanishing success** and $n$ marker reads suffice for success tending to one. This is an asymptotic first-order result. For exact recovery of the entire orientation record, Lean's `lower` and `upper` separately show that exactly $n$ bits are necessary and sufficient. A fixed list may still have success of order $2^{-n}$ on this example, far above the smaller sufficient scale in §2.

## 4. Scattered outcomes and a logarithm more probes

Here is a stronger test. Keep $S=M(\log r)^\gamma/r$, $0<\gamma<1/10$. For **any** one allowed list of size $m=M-o(M)$, take any set $F$ of outcomes with
$$
 \log |F|\le C S\log r.
$$
No diameter, Hamming center, generating decoder or algebraic structure is required. Let $Q_F$ project onto these outcomes, retaining all hidden degrees of freedom. Then uniformly for every signing,
$$
 \|Q_F T Q_F\|\le \alpha+o(1).
$$
In particular on any subsequence with $B\ge\alpha+\delta$ the prefix satisfies
$$
 \boxed{\operatorname{Tr}\rho Q_F\le \exp(-A_0 S)\quad\text{eventually for every fixed }A_0>0.}
$$
The estimates are uniform for any prescribed vanishing coverage deficit and fixed $C,\gamma,\delta,A_0$. This gives an obstruction to an excess without needing likely outcomes to cluster at a single center.

**Entropy to a forecast.** Fix any unit vector in the range of $Q_F$. Its list outcome $X$ has entropy at most $\log |F|$ in nats. Choose $a>0$ with $\gamma+3a<1/10$ and $N=\lfloor M/(\log r)^a\rfloor$. Expose a uniformly random permutation of the list, independently of the outcome. The sum of the first $N$ expected conditional entropies is at most $H(X)$ by the finite chain rule, obtained by factoring each string probability into sequential conditional probabilities and summing its negative logarithm. Hence at some depth $s<N$, the expected entropy of the next bit given the prefix and permutation is at most $H(X)/N$. The next position is uniform among the remaining positions given the ordered prefix of positions. There is therefore a **deterministic** sequence of $s$ positions such that, averaged over their answers, the sum of the remaining marginal conditional entropies is at most $mH(X)/N$.

Measure precisely those positions. At each branch let $p_i$ be the smaller conditional probability for coordinate $i$. Use the more likely answer, dropping coordinates with $p_i\ge t=r^{-1/2}$. Keep measured answers. Binary entropy satisfies $h(p_i)\ge\min(p_i,t)\log(1/t)$ by monotonicity up to $1/2$ and the first term of entropy. Thus the expected sum over unmeasured positions of $\min(p_i,t)$ is $O(S(\log r)^a)$. The three finite steps are reflected in Lean's `cheapStage`, `entropyCap` and `trim`.

Except for branch weight $O((\log r)^{-a})$, this sum is at most $S(\log r)^{2a}$. Each such branch drops at most $\sqrt r S(\log r)^{2a}=o(M)$ positions and has expected remaining mistakes at most $S(\log r)^{2a}$. By Markov the branch vector lies within norm $O((\log r)^{-a/2})$ of its projection onto the forecast ball of radius $\lceil S(\log r)^{3a}\rceil$. The localized bound of §2 applies at exponent $\gamma+3a$. The operator norm is uniformly bounded, so the discarded amplitudes and the exceptional branches contribute $o(1)$ to the mean energy. The measured mean differs from the initial signed mean by $o(1)$ by §1 since $s=o(M)$. This bounds the absolute initial mean by $\alpha+o(1)$ on every such unit vector, proving the compression bound. In fact this part only needs the outcome entropy bound.

**Returning through a larger set.** For $h=\lceil DS\rceil$ the Hamming $h$-neighborhood $F^+$ satisfies
$$
 \log|F^+|\le\log|F|+ h\log(\mathrm e m/h)=O_D(S\log r)
$$
by the binomial bound for $h<m/2$. Through step $h$, the compressed evolution $(Q_{F^+}T Q_{F^+})^j Q_F$ equals $T^j Q_F$, since one term moves at most one list outcome bit. Apply the compression bound and then the high and low spectral split from §2. As $D$ is arbitrary this proves the boxed claim.

**Reads.** Allow $q=O(S\log r)$ adaptive, repeated or incompatible probes. Suppose there are at most $\exp(O(S))$ distinct final lists. Within each fixed list take the union over its leaves and the Pauli words of each leaf of the translated success balls. There are at most $4^q$ such contributions, each of log size $O(S\log r)$, so this union qualifies as $F$. The stacked success map for that list kills the complement of $Q_F$ by the word expansion and is a contraction by the tree isometry. Its squared output probability is bounded by $\operatorname{Tr}\rho Q_F$ **without a leaf factor**. Sum over the lists and increase $A_0$. Hence even at this larger query budget, success $\exp(-O(S))$ suffices under the stated list count. The restriction is on distinct measured lists, not on the number of different predicted strings.

**Scope.** In particular an upper bound $H(X)=O(S\log r)$ for one list on a maximizing prefix would suffice, by Markov applied to $-\log\Pr(X)$ or directly by the mean bound on an eigenvector ensemble with a little exponent slack. Entropy *of the density matrix* alone does not give this classical measurement entropy. Nothing above establishes the required upper bound for the maximizing state.
