# Testing the maximizing power by two-copy Pauli measurements

This is a written proof. [Probe.lean](Probe.lean) checks the finite pieces identified below. We do not know whether the new test succeeds on all large maximizing prefixes.

## 1. Record and conclusion

Use an odd incidence cube, $M=2^{r-1}$ sites and $M$ centers. Denote its incidence matrix by $A$, and the star of center $j$ by $B_j$. Binary arithmetic gives $A^t A=AA^t=I$, since the diagonal is odd and two distinct vertices on the same side share either zero or two neighbors. Put
$$
 Q_j=Z_{B_j},\quad R_j=Y_{B_j},\quad P_{ij}=-\mathrm iY_i Q_j=X_i Z_{B_j\setminus i},\qquad
 T=\frac1{M\sqrt r}\sum_{i\sim j}\sigma_{ij}P_{ij}.
$$
Use arbitrary real signs. Write $B=\|T\|$, $\alpha=e^{-1/2}$, $S=M(\log r)^\gamma/r$, $0<\gamma<1/10$, and $\rho=T^{2Mr}/\operatorname{Tr}(T^{2Mr})$. The [established reduction](../../../../Prefix.md) gives the unrestricted scaled far-pair maximum $\max_\sigma B^2+o(1)$, and the tilted product supplies $\max B\ge (1-1/r)^{(r-1)/2}$. We use the inherited uniform $B=O(1)$.

Take an independently supplied density matrix $\tau$ and input $\rho\otimes\tau^t$. Measure the simultaneous signs of
$$
 Z_i\otimes Z_i^t,\qquad R_j\otimes R_j^t.
$$
Each pair commutes because its two commutation signs cancel. Transpose matters for an odd Y product. The outcome $F$ is the set of negative signs on the $2M$ vertices. Fix a graph $G$ obtained by deleting $o(Mr)$ incidences **before** the outcome. Let $d(F)$ count retained edges with both endpoints in $F$.

**Theorem.** Along any subsequence with $B\ge\alpha+\delta$ for a fixed $\delta>0$, for every fixed $C,D>0$, eventually
$$
 \boxed{\max_\tau \Pr\{d(F)\le C r S\}\le e^{-D S}.}
$$
The graph may depend on the signing and the dimension. The estimate is uniform for any fixed vanishing bound on the deleted fraction. The reference may depend on all parameters but is independent of the first input. A correlated or entangled input is a different hypothesis. This measurement is a mathematical test, with no change to what is achievable in the original game.

## 2. Three equal descriptions

Write $F=(a,b)$ as binary masks on the two sides and take $W_F=Y^a Q^b$, up to scalar phase. The vectorization $|W_F\rangle/\sqrt{2^M}$ is the joint eigenvector for this outcome, since $Y_i$ anticommutes only with the corresponding $Z_i$ among the measured one-copy observables, and $Q_j$ only with $R_j$. These $2^{2M}$ Paulis are distinct up to phase and form an orthogonal basis. For any event $\mathcal F$,
$$
 \max_\tau \Pr(F\in\mathcal F)
 =2^{-M}\max_{\|u\|=1}\sum_{F\in\mathcal F}
       \langle W_F u,\rho W_F u\rangle
 =\left\|2^{-M}\sum_{F\in\mathcal F}W_F^*\rho W_F\right\|.
$$
Indeed, each probability is $2^{-M}\operatorname{Tr}(W_F^*\rho W_F\tau)$. In particular every atom has probability at most $2^{-M}$. Diagonalize the positive sum to optimize over the reference, as in Lean's `eigenMaximum`.

For $G$ the entire graph, $d=0$ and reference $|x\rangle$ in the computational basis, summing the allowed $b$ for each $a$ gives the exact expression
$$
 \Pr(d=0)=\sum_a 2^{-|N(a)|}\rho_{x\oplus a,x\oplus a}.
$$
There are $2^{M-|N(a)|}$ choices for $b$ and $W_F$ translates by $a$. This dominates the individual diagonal weight (`xorPeak`). More generally let $I,J$ be nonincident with $|I|+|J|=M-o(M)$. Remove edges with neither end selected, exactly $r(M-|I|-|J|)$ edges. Choose $\tau$ in a joint eigenspace of the prescribed list $Z_I,R_J$. The number of disagreements on the list has the same law as the original forecast errors. At most $CS$ such disagreements imply $d(F)\le CrS$. The test also accepts other outcomes and allows entangled references within the second register.

## 3. A diffuse vector supported on low conflict has small signed mean

Allow an arbitrary ancilla. Write $L=T\otimes 1$ on the two registers and ancilla. Suppose a sequence of unit vectors has outcome law $\mu$ supported on $d(F)\le C' rS$ for fixed $C'$, with
$$
 \max_F\mu(F)\le 2^{-M}\exp(o(M)).
$$
We prove $|\langle L\rangle|\le\alpha+o(1)$. Purity between the two registers, independence and the prefix condition are unnecessary here. All estimates are uniform at given bounds on the two small errors.

**Sampling.** Write $f_v=1_{v\in F}$, $d_v=\sum_{u\sim_G v}f_u$. Take a fixed small $a>0$ with $\gamma+3a<1/10$ and $t=\beta=(\log r)^{-a}$. Read a random Bernoulli $\beta$ subset of the joint signs. For each transcript put vertex $v$ in $H$ if the sampled active neighbor count is at least $\beta tr$, and in $L_0$ otherwise. The mask is independent of $F$. These are projective measurements of a common classical label. Conditional outcome distributions on the remaining signs are ordinary conditional probabilities.

For a fixed $F$, the sampled count at $v$ has mean $\beta d_v$ and is a binomial random variable. The probability of classifying a vertex of $d_v<tr/2$ as high, or of $d_v>2tr$ as low, is at most $\exp(-c\beta tr)$ for some absolute $c>0$. For example apply Markov with multiplier $2^X$ in the former case and $2^{-X}$ in the latter, using $1+x\le e^x$. No independence between vertices is needed. Since $\sum_v f_v d_v=2d(F)$, we get
$$
 \mathbb E|F\cap H|\le 4 C' S/t+2M e^{-c\beta tr},\qquad
 \mathbb E\sum_{v\in L_0}d_v\le 4Mtr+2Mr e^{-c\beta tr}.
$$
The first count uses the charging inequality `conflict`.

**Why the cut is balanced.** Define $C_0\subset L_0$ by requiring at most $\sqrt t\,r$ neighbors in $L_0$ in the retained graph. Reversing the edges,
$$
 \sqrt t\,r |F\cap(L_0\setminus C_0)|
 \le\sum_{u\in F}\deg_{L_0}(u)=\sum_{v\in L_0}d_v.
$$
See `reverseHit` and `discard`. Therefore $\mathbb E |F\setminus C_0|=o(M)$. In bits, the initial entropy is at least $M-o(M)$ by the atom bound. Conditioning on the mask and its answers costs at most $2\beta M$ bits by independence of the mask and the chain rule. On each transcript encode the restriction to $C_0$ in $|C_0|$ bits. For the remaining part consider its full $2M$-bit indicator, zero inside $C_0$. Subadditivity and concavity bound its average conditional entropy by
$2M h_2(\mathbb E|F\setminus C_0|/(2M))=o(M)$.
Thus $\mathbb E |C_0|\ge M-o(M)$ (`entropyCount`).

In the full regular graph $C_0$ spans $o(Mr)$ edges, counting also the originally deleted ones. The complementary set spans
$e(C_0^c)=e(C_0)+r(M-|C_0|)$
by regularity (`regularCut`, `thinCut`). Hence $|C_0|\le M+o(M)$ uniformly and $\mathbb E e(C_0^c)=o(Mr)$. The sum of degrees of $L_0\setminus C_0$ is bounded by $2e(C_0^c)+|C_0|\sqrt t\,r$ plus the deleted count. Indeed its edges to $C_0$ are counted from the $C_0$ side. Consequently $\mathbb E |L_0\setminus C_0|=o(M)$ and both $H$ and $L_0$ span $o(Mr)$ edges in expectation. In particular $|H|=M+o(M)$ in mean absolute deviation. We have used the revealed bits to choose a cut without enumerating or guessing a list.

**Energy.** On all but vanishing branch weight both internal edge fractions are $o(1)$, the size discrepancy is $o(M)$ and the conditional mean of $|F\cap H|$ is at most $S(\log r)^{2a}$ by Markov. For the vanishing thresholds on the fractions one may take square roots of their respective mean bounds. Put $I=H\cap\mathrm{sites}$, $J=H\cap\mathrm{centers}$.

On edges $i\in I,j\notin J$, measure the reference Z bits on $I$. This leaves first-register energy unchanged on average. The expected number of disagreements with these Z answers on the first register is at most $S(\log r)^{2a}$. Use the [sparse estimate](../../../Proof.md) in the [restricted center form](../../Proof.md#4b-localized-operator-norm-in-the-mixed-menu). Specifically, condition on all first-register Z bits off $I$, absorb their signs, replace them by zeros, and flip the forecast on $I$ to zero. Apply Markov once across the combined reference and outside-Z outcomes at the same cutoff, since only the average defect count on $I$ matters. The restricted signed contribution in absolute value is at most $(1-|J|/M)\alpha+o(1)$. The exceptional outcomes cost $o(1)$ by the uniform absolute edge bound.

For edges $i\notin I,j\in J$ do the transpose calculation with reference $R_j^t$ and first-register $R_j$. This gives $(1-|I|/M)\alpha+o(1)$. These are **two separate estimates of means in the same branch**, so no simultaneous measurement of incompatible one-copy lists has been assumed. Internal edges cost $o(1)$ by Cauchy–Schwarz and the [uniform squared incident estimate](../../../../../../../../../Energy.lean). Summing gives $\alpha+o(1)$ by the size estimate (`splitEnergy`).

Finally, the channel averaging over the sampled signs multiplies each $P_{ij}$ on the first register by $(1-\beta)^2$ exactly. Only the two endpoint probes anticommute with that term. Thus the unmeasured signed mean has the same asymptotic upper bound. This completes the diffuse-vector estimate.

## 4. Propagation through the actual maximizing power

Let $x$ purify $\rho\otimes\tau^t$ and let $P$ project onto the event of the theorem. Suppose on a further subsequence $p=\|Px\|^2\ge e^{-DS}$. Let $Q$ be the spectral projection of $L$ onto $|L|\ge b=\alpha+\delta/2$. Retaining one top eigenvalue in the normalization gives
$$
 \|(1-Q)x\|^2\le 2^M(b/B)^{2Mr}=e^{-\Omega(Mr)}.
$$
In particular $\|QPx\|\ge p-\|(1-Q)x\|\sqrt p\ge p/2$ eventually by the projection identity and Cauchy–Schwarz. Consequently $z_j=L^jPx$ satisfies
$\|z_j\|\ge b^j p/2$ for all $j$ (`throughPower`).

Take any fixed $K>0$, $h=\lceil KS\rceil$. Each step toggles exactly the two endpoint flags, changing $d$ by at most $2r$ (`flipCost`). In the Bell basis each Pauli summand is a signed or phased permutation. Its action does not increase the largest ancilla block norm. The absolute coefficients in $L$ sum to $\sqrt r$. Through $h+1$ steps the normalized vectors therefore have

* support on $d\le CrS+2r(h+1)=O_K(rS)$,
* maximum atom at most $2^{-M}(2/p)^2 (\sqrt r/b)^{2j}=2^{-M}\exp(o(M))$ as $S\log r=o(M)$.

We upgrade §3 to $\|Lz_j\|\le(\alpha+o(1))\|z_j\|$ uniformly for $0\le j<h$. Put $u=z_j/\|z_j\|$, $v=z_{j+1}/\|z_{j+1}\|$. The vectors $u\pm v$ still have the support bound. If their norms exceed $1/r$, normalization costs at most a polynomial factor in the atom bound, so §3 gives absolute energy at most $(\alpha+o(1))\|u\pm v\|^2$. Otherwise absolute energy is $O(1/r^2)$ by the uniform operator bound. Subtracting the two quadratic forms gives $4\|Lu\|$ and the sum of squared norms is four. This proves the upgrade. Uniformity follows also by taking any contradicting sequence of indices. Lean's `polar` is the multiplicative calculation. The $O(1/r^2)$ additive error for tiny sums or differences is absorbed in the uniform $o(1)$ term in the written norm estimate.

Now apply the finite estimate `spectralTest`, with $g=\alpha+o(1)$. Indeed,
$$
 b^h\|QPx\|\le\|L^h Px\|\le g^h\sqrt p,\qquad
 \sqrt p\le(g/b)^h+\|(1-Q)x\|.
$$
Choose $K$ so $K\log(b/\alpha)>D/2$. The last right side is $o(e^{-DS/2})$, a contradiction. The assumption of a norm-maximizing signing is needed only when converting the test back to the unrestricted optimum. The propagation proof works for any signed prefix with excess norm.

## 5. A smooth version and its limitations

Let $U$ be the positive reference operator in §2 with each summand given weight $\exp(-d(F)/r)$. This removes the threshold. Equivalently, draw a Poisson number of uniform retained edges of mean $|E(G)|/r$ with replacement and require no doubly negative edge in the sample. Conditional success is exactly the exponential weight by the Poisson generating function. The reference is chosen before the sample.

For each $C>0$ and $U_C$ the reference operator for $d\le CrS$,
$$
 e^{-CS}\|U_C\|\le \|U\|\le \|U_C\|+e^{-CS}.
$$
Thus the existence of fixed constants giving an $e^{-O(S)}$ lower bound is equivalent for the hard and smooth tests, by taking $C$ larger than the lower-bound exponent in the reverse direction. Either sufficient test would settle the unrestricted bound if proved for one maximizing signing in every large odd dimension. The proof does not show that equality of the limiting constant would force either test.

There is no universal lower bound at this scale using only the Bell atom cap and positivity. With the first input maximally mixed, every reference produces uniform independent flags. On the full graph the expected conflict count is $Mr/4$. Exposing the $2M$ independent flags one at a time gives a martingale with differences in conditional intervals of length at most $r$. Centering each difference gives conditional exponential moment at most $\exp(\lambda^2 r^2/8)$ by the elementary two-point convexity bound (the centered log moment's second derivative is at most $r^2/4$). Multiply and optimize to obtain $\Pr(d\le Mr/8)\le e^{-M/64}$. This defeats the test. The maximally mixed state is a control, not a candidate maximizing prefix.
