# Audit of the latest-command theorem

For a fixed finite alphabet and fixed finite-dimensional states $\rho_x$, all words legal, stop at every nonempty prefix with the same output channel, use the closed model in [A](Principle.md). Write $C=\max_p\chi(p,\rho)$ in bits. The rate at vanishing error equals $C$. This audits the construction in the archived rate.md, with a larger initial register for a relative error estimate. In particular the machine never looks up a partition depending on the unseen history.

## Converse and exact pure exception

For iid commands with law $p$ let $M$ be the previous average memory. The new entropy minus the old equals $\chi(p,(U_x M U_x^*)_x)$, by unitary invariance. Decoding gives at least $\chi(p,\tau)$ with $\Delta(\tau_x,\rho_x)\le e$ by convexity of distance. Sum over time and use $S\le\log_2 D$. Maximize in $p$ and minimize in $\tau$. These extrema interchange by compact convex minimax, using concavity in $p$ and joint convexity of relative entropy in the expression $\sum p_x D(\tau_x\|\sum p_y\tau_y)$. Continuity gives the converse at vanishing error.

For exact pure signals let $r$ be their span dimension. At depth $t$ span all memory supports in $V_t$. For any independent subfamily of $r$ signals, a decoder dilation sends the entire $U_x V_t$ into $|\psi_x\rangle\otimes E$ since each reached marginal is pure. Those subspaces form a direct sum by linear independence. Thus $\dim V_{t+1}\ge r\dim V_t$. Conversely rotate the last of $T$ initially blank $r$-slots to the front and unitarily write the signal there. The rotated slot is blank during these $T$ writes. This achieves $D_T=r^T$ exactly. The exact rate is $\log_2 r$. Two distinct nearly parallel pure states illustrate the discontinuity.

## Simultaneous upper bound for mixed states

Restrict to the joint support of dimension $d$. An optimal average $\sigma$ is faithful there and $D(\rho_x\|\sigma)\le C$ for every $x$ by the Schumacher–Westmoreland information-radius condition (equivalently, differentiate $\chi$ towards a point mass, with infinite right derivative for support enlargement). Use its eigenbasis with probabilities $s_j$. Write the positive eigenpairs of $\rho_x$ as $(\lambda_{xi},v_{xi})$, with smallest positive probability across the family $\lambda_*$. All logarithms here are base two.

Set block size $m=\lceil\sqrt T\rceil$, slack $\eta=m^{-1/4}$ and initial active dimension $N_0=\lceil 2^{m(2-\log\lambda_*)}\rceil$. Start uniformly mixed on that register. In block $b$ use $N=N_b$ and allow $m$ temporary $d$-slots. At a full boundary set $N_{b+1}=\lceil N 2^{m(C+\eta)}\rceil$. Only the first $N_0$ costs an initial exponential in $m$.

**Write rule.** For each letter separately sort the infinite list $(l/\lambda_{xi},i)$, $l=1,2,\ldots$, breaking ties by $i$. On index $k$ starting at 1 write $v_{xi}$ and replace the index by $l$ from entry $k$. This is an isometry on the index tensored with previously written slots, since pairs are distinct and $l\le k$. Among the first $n$ entries the count of each label differs from $n\lambda_{xi}$ by at most $d+1$. Indeed the threshold of entry $n$ lies between $n$ and $n+d$, by summing floors, and equality ties lose at most one per label. The residual indices for that label are exactly an initial segment.

Consequently for a fixed length-$r$ block prefix and uniform incoming index the tape is diagonal in its letter eigenbases. Given an eigenword $i^r$ the remaining index runs once through $1,\dots,n_{i^r}$, where
$$
 |n_{i^r}-N\Lambda|\le r(d+1),\qquad
 \Lambda=\prod_{a=1}^r\lambda_{x_a i_a}.
$$
This follows by induction on the initial-segment counts. Every relative error is at most $\gamma=m(d+1)2^{-2m}$ since $N\Lambda\ge2^{2m}$. In particular the latest marginal has trace error at most $\gamma$. No count, hidden label history or word-dependent change of basis is consulted by the next operation.

**Common compression.** After the last possible stop of this block, keep the span in the index and $\sigma$ tape basis satisfying
$$
 k\le N 2^{m(C+\eta)}\prod_{a=1}^m s_{j_a}.
$$
Summing over $j^m$ bounds its rank by $N_{b+1}$. For uniform input, sample the eigenword as above and then the $j_a$ by squared eigenbasis overlaps. Under ideal weights $\Lambda$ the independent variables $\log\lambda_{x_a i_a}-\log s_{j_a}$ are bounded by constants of this family and have means $D(\rho_{x_a}\|\sigma)\le C$. Since $k\le N\Lambda(1+\gamma)$, rejection implies their sum exceeds $m(C+\eta)-\log(1+\gamma)$. Hoeffding bounds rejection by $(1+\gamma)\exp(-c m\eta^2)$ for some $c>0$ and all large $m$, uniformly in the word. Constant variables pose no issue. This uses diagonal probabilities of a projector. No physical measurement of the eigenword is needed.

**Closed implementation.** Isometrically embed the kept range into the next index space and its orthogonal complement into a separate frozen space of size at most $Nd^m$. Retain every old failure and never recombine it. Combine this boundary map with the first write of the next block, so stops on boundaries still see the last signal. Just before that write twirl the new index by a planned unitary. First analyze independent uniform Weyl shifts and phases per boundary, acting trivially elsewhere. Their average sends any live block to its trace times the maximally mixed index. The live diagonal block evolves independently of cross terms with failures. By induction on blocks the **averaged** live input is always uniform up to its surviving weight and total failure weight is bounded by the sum of the uniform rejection bounds. At any stop read the latest slot, ignoring coherences with failures and giving a fixed state on those. The averaged worst error is at most $\gamma+\lceil T/m\rceil(1+\gamma)e^{-c m\eta^2}=o(1)$, meaning worst distance of the averaged outputs.

Choose $T^4$ independent entire plans. For a fixed prefix and real or imaginary entry of its output, Hoeffding bounds deviation of the empirical mean by more than $1/T$ with probability at most $2\exp(-T^2/2)$. Union over $O(d^2(T+1)\max(1,|X|)^T)$ entries works for large $T$. Fixed output dimension turns entry error into $o(1)$ trace error. Hardwire one good list and initialize a uniform mixed seed indexing it. The seed persists. No randomization occurs during execution. The small initial mixture can also be purified at subexponential cost.

Take orthogonal levels by time and seed. For each command the prescribed maps on nonfinal levels are isometries into distinct next levels, hence extend together to a single fixed unitary. Readout uses the same time decomposition. Including frozen sectors the dimension is at most
$$
 T^4 (T+1)(2+\lceil T/m\rceil)d^m \max_b N_b .
$$
Its logarithm is at most $T(C+\eta)+O(m+T/m+\log T)$, including rounding. This proves the upper bound without commuting the signals or sacrificing any prefix.

For fixed $e>0$ use an optimizer of $\min_{\Delta(\tau_x,\rho_x)\le e}\max_p\chi(p,\tau)$ and mix each signal slightly toward its original target for strict slack. Apply the construction, then take the mixing weight to zero. This attains the converse as an infimum of rates. Substitution of $e=0$ into that expression describes vanishing error only.

## Antecedents

[Nayak, Theorem 2.3](https://arxiv.org/abs/quant-ph/9904093) supplies the serial encoding precedent. [Schumacher and Westmoreland](https://arxiv.org/abs/quant-ph/9912122) supply the center. The rank splitting, retained failures and finite plan idea are already in the December 21 source, including the sorted events. The proof above spells out one implementation and its quantifiers.
