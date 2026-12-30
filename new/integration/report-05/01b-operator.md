# 01b · Independent construction using uniform operator estimates

## Alternative proof of the reset case of Theorem 1

Let a finite alphabet specify arbitrary density matrices $\rho_x$ on a fixed finite space. Assume all are faithful on **one common support**. After any nonempty word the sole stopping request asks for $\rho_x$ with $x$ its last letter. The controller supplies only the next command. The decoder sees only the device. There are no released outputs, updates with disposal, fresh coins or external clock. Count all memory including the initial state and temporary registers. Let $D_T$ be the minimum Hilbert dimension with **exact** responses through horizon $T$. Then
$$
 \boxed{\lim_{T\to\infty} T^{-1}\log_2 D_T
      = C(\rho):=\max_p\left[S(\sum_xp_x\rho_x)-\sum_x p_x S(\rho_x)\right].}
$$
A pure initial state suffices. The result includes noncommuting targets. A separate root answer can be given at time zero. The same law holds with additional partial identity holds preserving the answer when all reset words are still available. No inverse equation on a reset is assumed.

**Converse.** Take independent commands of law $p$. The conditional states of the new memory given the latest command are unitary images of the previous mean. Thus its entropy increases by their Holevo information, at least the output Holevo information by the common decoder. Sum over all steps. More precisely $\log_2 D_T\ge S(M_0)+TC(\rho)$, where $S(M_0)$ is the entropy initially present in the counted memory.

### Why an exact code needs a different argument

The [December command code](../capacity/Commands.md) approximates its marginals and freezes a small rejected component. Its error can depend on the entire past. Simply making that error small does not suffice. We will control the defect as a **linear map on every incoming block state**. A direct sum of additional branches pays once for each possible earlier defect and each current block. Each branch stores at most two short command blocks inside the device. The compensation is implemented by a positive terminal channel on each branch. No branch is selected by an outcome.

## Lemma 1 · A block with uniform operator estimates

Fix a target family $\sigma$, an integer $m$ and an incoming register of dimension $N\ge1$. Let $f=I/d$ on the common $d$-dimensional support and $\mathcal R_\omega(Y)=\operatorname{Tr}(Y)\omega$. For all sufficiently large $m$ there is an $m$-step block whose prefix stopping channels $\Phi_w$ on the incoming register and whose end rejection effects $E_w$ satisfy
$$
 \|J(\Phi_w-\mathcal R_{\sigma_{x}})\|_\infty\le m^{-8},
 \qquad 0\le E_w\le m^{-8}I .
$$
Here $w$ is any nonempty block prefix ending at $x$ in the first estimate, and a full block in the second. $J$ is the **unnormalized** Choi matrix, input first. At the boundary the surviving register has dimension at most
$$
 \left\lceil N m^{24} 2^{m(C(\sigma)+m^{-1/4})}\right\rceil
$$
when $N\ge 2^{m(2-\log_2\lambda_*)}$, with $\lambda_*$ the smallest signal eigenvalue. For smaller inputs first pad to that minimum. Temporary space and a fresh frozen summand each have dimension at most $N m^{24} d^m$ after padding. The boundary follows the last available stop and is folded into the next update.

**Proof.** Put $L=N m^{24}$. First use the sorted-index write and common spectral compression of the [command proof](../capacity/Commands.md) with initial index $L$. For clarity, in an eigenbasis of the current signal sort the pairs $(l/\lambda_i,i)$ for $l\ge1$, breaking ties deterministically. Map index $k$ to the residual $l$ and eigenvector of its $k$th pair. This is isometric. The first $n$ entries for any label have residuals forming an initial interval of length within $d+1$ of $n\lambda_i$, by summing floors. Hence under maximally mixed input every eigenword of length $r\le m$ has count within $r(d+1)$ of $L$ times its product probability. Relative errors are at most $m(d+1)2^{-2m}$.

Use a Holevo maximizing average with eigenvalues $s_j$ as center. Its support is full, and differentiation toward each point mass gives $D(\sigma_x\Vert\mathrm{center})\le C(\sigma)$ in bits. Keep the common index and center-basis words obeying $l\le L\,2^{m(C(\sigma)+m^{-1/4})}\prod s_{j_a}$. Its rank is bounded by the stated ceiling. Rejected mass on uniform input is $\exp(-\Omega(\sqrt m))$ or smaller. Indeed under ideal product eigenword probabilities followed by squared eigenbasis overlaps the sum of the independent bounded log ratios $\log_2(\lambda_i/s_j)$ has mean at most $mC(\sigma)$. Rejection requires exceeding this by at least $m^{3/4}-o(1)$, so Hoeffding and the relative count estimate apply. This computation only evaluates the projector. No eigenword is read during execution.

Now embed the actual input by one isometry $V:\mathbb C^N\to\mathbb C^L$ chosen **before** the block. For every Hermitian contraction $A$ in a fixed list of size $\exp(O(m))$, simultaneously require
$$
 \|V^*AV-(\operatorname{Tr}A/L)I\|_\infty\le m^{-9}.
$$
A Haar isometry works with positive probability. For a fixed unit vector the quadratic form is that of a uniform sphere point. In an eigenbasis it is a weighted sum of $L$ independent mean-one exponentials divided by their sum (equivalently the ratio of the weighted sum to the sum). For weights $|a_i|\le1$ the centered weighted sum has log moment generating function at most $2Lt^2$ for $|t|\le1/2$ by $-u-\log(1-u)\le2u^2$. Apply this also with weights one. Both sums concentrate within $\delta L$ of their means except with probability at most $4\exp(-c L\delta^2)$ for $0<\delta<1/2$ and an absolute $c>0$. The ratio changes by at most $4\delta$. Take $\delta=m^{-9}/8$. A $1/4$-net of at most $9^{2N}$ unit vectors costs a factor two in the Hermitian norm estimate by the triangle inequality. The union bound works since $L m^{-18}=Nm^6$.

Use all uncompressed prefix adjoints of the real and imaginary parts of the $d^2$ output matrix units and all full-block rejection effects. These are contractions. The normalized traces are exactly the uniform-input estimates above. Each of the $d^2$ Choi blocks when indexed by output coordinates is the transpose of one pulled-back matrix unit difference, up to the ordering of the two indices. Their norms are $O(m^{-9})$, so the full Choi norm is at most $m^{-8}$ for large $m$ with fixed $d$. This avoids a factor of $N$. The effect estimate follows by positivity. Keep and complement are embedded isometrically in separate summands. This proves the lemma.

## Exact cancellation

Fix $0<\beta<1$ small enough that
$$
 \sigma_x=(\rho_x-\beta f)/(1-\beta)
$$
is faithful for every letter. Take $m=\lceil\sqrt T\rceil$, $B=\lceil T/m\rceil$, padding the design to full blocks. Start the principal branch of weight $1-\beta$ in one **pure** state of the minimum padded input. Apply Lemma 1 successively. Frozen summands persist forever and output $f$. Ignore cross terms between frozen and live summands in the terminal channel. No live step ever mixes them back. Let $Y_j$ be the subnormalized live input to block $j$ for a fixed word. Write $p_j=\operatorname{Tr}(E_{w_j}Y_j)$ for a completed block and $A_w=\Phi_w-\mathcal R_{\sigma_x}$ for a current prefix. At a stop in block $k$ the principal output is exactly
$$
 \sigma_x+A_w(Y_k)+\sum_{j<k}p_j(f-\sigma_x).
$$
Indeed the surviving trace is $1-\sum_{j<k}p_j$. Coherences have no effect on this formula. The input matrices $Y_j$ need never be computed by the actual decoder.

Add one branch for each $1\le j\le k\le B$, all of weight $p=\beta/[B(B+1)/2]$. Each runs the same principal evolution up to the entrance to block $j$, **including all earlier frozen summands**. At that point leave its whole state intact. Store the incoming letters of blocks $j$ and $k$ in separate blank internal registers as they arrive (once for $j=k$). Ignore other later letters apart from the clock. Before or after target block $k$ the branch always answers $f$. During block $k$ answer $f$ on the part already frozen before $j$. On its live-at-$j$ register, conditional on the internally written words, use the following map with $a=(1-\beta)/p$.
$$
 \begin{array}{ll}
 j=k:&\mathcal R_f-a A_w,\\
 j<k:&Y\longmapsto (\operatorname{Tr}Y) f+
                  a\operatorname{Tr}(E_{w_j}Y)(\sigma_x-f).
 \end{array}
$$
Both maps are trace preserving. The Choi matrix of the baseline is $I\otimes f$ with minimum eigenvalue $1/d$. The perturbation norm is at most $a m^{-8}$ in each case, since the earlier-block term has Choi matrix $a E_{w_j}^{\mathsf T}\otimes(\sigma_x-f)$. This tends to zero as $B\le m$. Hence both are CP for large $T$, uniformly for every register size and all words. Off prescribed record sectors choose any channel. These are positive physical readouts, even though the algebra of cancellation uses signs.

At this stop the aggregate correction to the baseline $\beta f$ is
$$
 -(1-\beta)\left[A_w(Y_k)+\sum_{j<k}p_j(f-\sigma_x)\right].
$$
Every incoming state used here is identical on its branch to the corresponding principal state when it was saved. The resulting total is $(1-\beta)\sigma_x+\beta f=\rho_x$ exactly. Neither the command history nor an earlier measurement result is passed to the decoder. The extra internal records are charged even on the rare branches.

### Dimension and entropy ledger

All branches can be prepared in coherent superposition with amplitudes equal to square roots of the weights. Block-diagonal updates preserve them and the terminal channel ignores off-diagonal branch terms. Thus initial von Neumann entropy is zero. Using an incoherent branch choice instead costs at most $\log_2(1+B(B+1)/2)$ bits of preparation entropy. The random choice of embedding in the lemma is a design existence proof, with no runtime randomness.

Each update is an isometry on an entire clock level for each fixed letter, including frozen states. Appending a specified letter to a blank position is an injection. Orthogonal time levels allow simultaneous completion to one unitary per letter, and one fixed channel reads the internal time and branch. The polynomial number of levels, branches and frozen spaces, the factor $|\mathcal X|^{2m}$ for short internal words, and the growth of $N$ give
$$
 \log_2 D_T\le T C(\sigma)+O(Tm^{-1/4}+m+B\log m+\log(T+1)).
$$
The extra padded commands cost $O(m)$. First let $T$ tend to infinity at fixed $\beta$, then let $\beta$ decrease to zero by continuity of $C$. This proves Theorem 1.

**Boundary.** For any fixed positive terminal tolerance, minimization of $C$ over the output balls gives the previous minimax law. If the original targets are jointly faithful, a minimizer can be moved toward them and the exact theorem applied. The limit at zero now agrees with exact cost. The jointly faithful hypothesis cannot simply be deleted. Distinct nonorthogonal pure targets have exact rate one for two letters by the direct-sum support argument in Report 04, even when their Holevo capacity is arbitrarily small. No conclusion here replaces the hidden-predecessor constraints by independent reset letters.
