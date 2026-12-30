# 05 · Finite collective separation and a rate-sensitive counterexample

Keep the [parallel definition](../capacity/Parallel.md). $C_n(\delta)$ is a one-step minimum information cost (infimum) with $n$ simultaneous ports, worst **joint** trace distance at most $\delta$ and exact same-command-string orthogonality. It accepts arbitrary priors including correlated ones. It is not an execution of $n$ sequential updates. No terminal decoder in these proofs receives the command string.

## A concrete width and tolerance for the Bloch row

Set $n=2^{48}$ and $\delta=2^{-32}$. The following bounds are analytic, not a simulation of a device of this size.
$$
 C_n(\delta)/n < 1.270434 < 1.270450 < C_1(\delta).
$$
For the right inequality apply [04](04-coupling.md) and [the faithful correction](../capacity/Flow.md). The eigenvalue floor exceeds $1/32$ and there are eight inputs. The loss from tolerance is at most $192\delta$.

Here is a direct finite upper proof. Take the uniform independent prior. Write $s=S(\sigma_{0,++}),u=S(m_{++}),r=1+s-u\ge0$, $t=2^{-18}$ and $L=1+S(B)-u$. All conditional spectra have log range at most six bits, since the smallest eigenvalues exceed $1/32$. Fix a command string. Let $\rho_i$ be the requested product for origin string $i$ and $\omega=2^{-n}\sum_i\rho_i$. Define $P_i,Q$ by the spectral windows of surprise per site $s\pm t$ for $\rho_i$ and $u\pm t$ for $\omega$. Local sign conjugations and swap ensure the entropy values at every site. Hoeffding bounds each failure under the matrix defining that window by
$$
 b=2\exp(-2nt^2/36)<2^{-320}.
$$
For $Q$ this bounds the average failure over origins. For $T_i=QP_iQ$, gentle projection and Cauchy–Schwarz give mean miss at most $b+2\sqrt b$. Also
$$
 \sum_i T_i\le 2^{n(s+t)}2^n Q\omega Q\le 2^{n(r+2t)}I .
$$
Assign each origin independently to a bin among $\lceil2^{n(r+3t)}\rceil$ bins. Use the square-root measurement of the $T_i$ inside a bin. By [Hayashi–Nagaoka, Lemma 2](https://arxiv.org/abs/quant-ph/0206186), averaging the error over assignments and uniform origins gives at most $2(b+2\sqrt b)+4\cdot 2^{-nt}<2^{-156}$. Choose a good assignment for each command string.

Begin with output plus the bin label. Embed in a common space and dilate the distinguishing POVM separately for each command as in [HiddenQuantum](../capacity/HiddenQuantum.md). Project onto the correct outcome and normalize. If its probability is zero, use a unit vector in an extra reserved subspace for that outcome. Thus the signals have exactly orthogonal supports at fixed command and their mean trace distance from the common embedding is at most the square root of the mean error, below $\epsilon=2^{-78}$. The common output channel undoes the embedding on its image, extends trace preservingly and forgets the bin. The distinguishing POVM is never a terminal input.

Before projection the uniform Holevo cost is at most $n S(B)+n(r+3t)+1-ns=n(L+3t)+1$ by subadditivity and the bin count. Conditional entropy continuity on the $8^n$ classical labels increases this by at most $6n\epsilon+2$ bits. Twirl the **whole family** by independent local sign flips and exchanges, storing the group element as an input-independent direct sum label and undoing its output action. This transitive group preserves same-command orthogonality, equalizes errors to at most the uniform mean, and makes the uniform prior worst by concavity. Its flag is part of the witness and contributes no label information. The per-port cost is at most $L+3t+3/n+6\epsilon<1.270434$. This fixed-width claim does not take tolerance to zero at that width. The same argument with $t=n^{-1/4}$ recovers the vanishing-error upper asymptote $L$. The independent-prior data-processing lower bound loses at most $4\delta+2/n$ per port. Thus the collective value is exact in the [specified limit order](../capacity/Parallel.md).

## Quantitative version of the pure-output counterexample

Use [Order](../capacity/Order.md), a different experiment. The Bloch vectors are $(\pm4,3,0)/5$ and $(0,3,\pm4)/5$. The two source states of each command have overlap amplitude $3/5$ and every cross-command squared overlap is $17/25$. For width $n$ and joint trace tolerance $\delta<1$ set
$$
 a=1-\sqrt\delta\,[2(8/3)^n-1],\qquad b=(21/25)^n+\sqrt\delta .
$$
Then
$$
 C_n(\delta)/n\ \ge\ 1+\begin{cases}D_2(\mathrm{Bern}(a)\Vert\mathrm{Bern}(b))/n & a>b,\\0 & a\le b,\end{cases}
$$
where $D_2$ here means ordinary relative entropy in bits.

To prove it, dilate the common decoder. Project each signal onto its requested pure output and normalize, leaving a product of this output with a tag. Projection probability is at least $1-\delta$, hence the replacement has trace distance at most $\sqrt\delta$. On each replacement the original distinguishing test at that fixed command string still succeeds with probability at least $1-\delta$. Indeed the normalized projected state has a purification with overlap at least $\sqrt{1-\delta}$ with a purification of the original signal in the correct support. Testing a pair by the original support projection therefore bounds its root fidelity by $2\sqrt\delta$. Dividing by the pure output overlap gives tag root fidelity at most $2\sqrt\delta(5/3)^{d_H(i,j)}$ for distinct origins at the same command string.

Use the tag square-root measurement from Order. The Gram off-diagonal bound there gives mean tag error at most $2\sqrt\delta[(8/3)^n-1]$ by summing over all other strings at each origin. With that measurement $F_{zi}$, use the binary effect $\sum_i\psi_{zi}\otimes F_{zi}$ for the candidate command string $z$, where $\psi$ is the pure product projector. It accepts the actual conditional average at least with probability $a$, transferring from the replacements. On the overall mean it accepts with probability at most $b$, by the product cross-overlap bound summed over command strings and the trace distance. Binary data processing gives the displayed result when $a>b$. The origin term is always exactly $n$ bits for the uniform prior.

**Even along $\delta_n=9^{-n}$**, $a\to1$ and $b^{1/n}\to21/25$. The liminf is at least $1+\log_2(25/21)$. In contrast a slower vanishing joint error suffices for rate one by Parallel (both command means coincide). This shows why an unspecified decaying error cannot justify an exchange of limits. Neither example establishes strict subadditivity of the exact-output infimum at fixed width for the faithful row.

[Data](data/parallel.csv) contain evaluations of the bound, not estimates of the optimum. [Frame.lean](Frame.lean) verifies the integer sum $8^n$ before division by $3^n$. [Order.lean](../capacity/Order.lean) covers the other envelope and qubit dot products.
