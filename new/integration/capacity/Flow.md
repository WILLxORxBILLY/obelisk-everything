# Balanced quantum flows and an equality theorem

Assume the finite strongly connected [hidden quantum model](HiddenQuantum.md), with readable current vertex $J$, old vertex $I$, whole command $A$, legal pairs $E_j$ and one requested quantum state $Q=\sigma_{ia}$ at the stop. All auxiliary systems below belong to the one-step optimization. There are no extra terminal requests. All logarithms are binary.

## A concave objective and its exact deficit

For a prior $p$ on $E_j$ let $c_j(p)$ be the limit, as tolerance decreases to zero, of the infimum of $\chi(p,\tau)$ over the one-step witnesses. Define
$$
 v_j(p)=H(I|A)+I(A;Q),\qquad g_j(p)=c_j(p)-v_j(p).
$$
At this fixed destination $m_a=\sum_i p(i|a)\sigma_{ia}$ and $I(A;Q)=\chi(p_A,m_a)$. Then
$$
 0\le g_j(p)\le I(I;A|Q),\qquad
 R=\max_{\mu_I=\mu_J}\sum_{j:\mu_j>0}\mu_j c_j(\mu(\cdot|j)). \tag{1}
$$
Flows are probability measures on legal pairs. In fact $g_j$ is the least limiting information loss about $A$ under a common decoder applied to the **origin-averaged** witness states. The chain rule gives exactly $H(I|A)$ for the origin part by same-letter orthogonality. Data processing and continuity give the lower inequality. The direct witness $|i\rangle\langle i|\otimes\sigma_{ia}$ gives the upper one. Thus at any given flow the objective is
$$
 H(I|J)+I(A;Q|I,J)-I(I;A|J,Q)+\sum_j\mu_j g_j(p_j).
$$
In particular the classical penalty remains **exactly** $I(I;A|J,Y)$ by [Transport](Transport.md). One must optimize the whole expression before comparing optima.

To prove (1), at fixed tolerance regard each family as its continuous Holevo function on the simplex. Their set is convex in the space of continuous functions, since a direct sum with input-independent probabilities mixes the functions and preserves feasibility. The flag is internal and charged. Sion minimax with the compact prior simplex exchanges the infimum over functions and maximum over priors, also with a linear potential. The functions are equicontinuous independently of output dimension by conditional entropy continuity on the finite classical label. Infima and limits retain that modulus. Thus convergence of the infima as tolerance decreases is uniform by a finite net. Each $c_j$ is concave as an infimum of concave functions followed by a pointwise limit. We obtain
$$
 F^0_{*,j}(h)=\max_p[c_j(p)+\mathbb E_p h_I].
$$
Take an eigenvector from [HiddenQuantum](HiddenQuantum.md). Average its inequalities against any balanced flow to bound (1) from above by the eigenvalue. Conversely choose a maximizing prior at each $j$, and a stationary distribution of the reverse transition $j\to i$ induced by these priors. This gives a balanced flow attaining the eigenvalue. The minimax and flow argument also applies to general menus with $c_j$ defined using their actual decoders. The formula using $Q$ here concerns one joint state.

## Exact solution under commutation within each incoming command

Assume $[\sigma_{ia},\sigma_{ka}]=0$ whenever both pairs belong to the same $E_j$ and use the same $a$. There is **no** commutation assumption across commands. Then $g_j=0$ everywhere, giving the finite concave formula (1) with $v_j$ alone. For output dimension $d$ and $r_a$ legal predecessors at this destination, the one-step optimization at **every** potential has an exact optimizer of dimension at most
$$
 d\left(1+d\sum_a(r_a-1)\right). \tag{2}
$$

For any interior prior use the common eigenbasis for each $a$ separately, with probabilities $\sigma_{ia}(x)$. At $(a,x)$ partition the unit interval into predecessor lengths $p(i|a)\sigma_{ia}(x)/m_a(x)$ in a fixed order. Omit zero-total cells. Refine **all** partitions together, recording each resulting interval $l$ with length $w_l$. This gives the count (2). In the basis for command $a$, put mass
$$
 m_a(x) w_l / p(i|a)
$$
at $(x,l)$ in $\tau_{ia}$ precisely when $l$ was assigned to $i$ at that cell. These are normalized, have the exact reduced outputs, and have orthogonal supports for distinct origins at fixed $a$. Their conditional average is $m_a\otimes\mathrm{diag}(w)$ for every $a$. The common decoder just traces out the interval label. This proves equality at interior priors and hence everywhere by continuity. No operational sampling from a continuous interval is needed.

To get a single witness against all priors without inflating dimension, maximize $v_j(p)+\mathbb E h_I+\epsilon H(p)$. A maximum is interior, since mixing toward uniform gains order $t\log(1/t)$ in entropy at a boundary and loses at most order $t$ in the other concave terms. At that prior the constructed Holevo function majorizes $v_j$ everywhere and touches it. Both functions are differentiable on the relative interior because all mixture supports are fixed there. Thus the tangent derivatives agree. The perturbed Holevo objective is concave and stationary there, hence maximal. Removing the perturbation costs at most $\epsilon\log |E_j|$. Pad to (2) and take a compact subsequence as $\epsilon$ decreases to zero. The marginals, orthogonality and objective persist. This proves (2), including boundary optima. The same construction applies to each full joint parallel product and yields additivity of the one-step maximum at additive potentials. Indeed product priors give the lower bound and the upper bound follows from $v=S(Q)+H(I|A,Q)-\sum p(i,a)S(\sigma_{ia})$ by subadditivity and strong subadditivity.

## When that hypothesis is necessary

Fix a prior. Ignore zero-mass letters and origins. Suppose the mean $B=\sum_a p(a)m_a$ and conditional means are faithful. For one $t>0$ solve
$$
 B X_a+t X_a m_a=m_a,\quad G_a=I-tX_a,\quad F_a=X_a G_a^* .
$$
Require the $G_a$ invertible and the simultaneous system $VF_a=F_a^*V$ to have only the line $\mathbb C B$ as solutions. Call this the rank condition. Then
$$
 g_j(p)=0\quad\Longrightarrow\quad [\sigma_{ia},m_a]=0\quad\text{on the support of }p.
$$
For **at most two origins per command** this is an equivalence with within-command commutation. Indeed for two positive weights the commutator with the mean is the other weight times the pair commutator. Sufficiency follows from the interval construction restricted to the prior support (use private orthogonal labels for unused inputs).

Here are the details for necessity with unequal weights. Dilate the decoder as in [Rigidity](Rigidity.md). If loss tends to zero, each positive-weight letter has vanishing integrated resolvent excess. On a compact neighborhood of $t$ the target residuals $G_a(s)M_a-K X_a(s)$ are uniformly Lipschitz in trace norm and differ from the actual residuals by $o(1)$. Here $M_a$ uses the given conditional weights and $K$ their weighted mean. The polar test in that proof forces each residual to vanish at $t$. The same identity for $KF_a-F_a^*K$ and any fixed left inverse after appending the trace imply
$$
 K=B\otimes\omega+o_1(1),\qquad M_a=m_a\otimes\omega+o_1(1)
$$
in trace norm, with $\omega=\mathrm{Tr}_Q K$. The finite block-norm estimate uses only output dimension. The support projection $P_{ia}$ of each signal satisfies $P_{ia}M_a=M_aP_{ia}=p(i|a)\tau_{ia}$. Contracting it against $\omega$ therefore gives a positive contraction $T$ with both $Tm_a$ and $m_a T$ within $o(1)$ of $p(i|a)\sigma_{ia}$. Taking their commutator consequence proves the claim.

In particular if even **one** flow maximizing the averaged objective uses a rank-condition row with a violating pair of positive conditional weights (binary case), then the true rate is strictly higher. If a maximizing flow uses every legal pair, has at most two origins per command per row and satisfies the rank condition throughout, equality of the two optimized rates holds **if and only if** there is within-command commutation. For [Bloch](Bloch.md) uniform is such a maximizing flow, the rank check uses $t=1/3$, and the commutation requirement fails. [Curvature](Curvature.md) gives a quantitative separation. This characterizes attainment of the proposed lower formula, not the numerical optimum when it fails.

**Countertest without rank.** Take two commands with the same two noncommuting states in opposite order, and fair origin. Both means coincide. Store the index of the state only, one bit, and prepare it at the stop. The command is unavailable, so this label does not identify the predecessor across commands. This attains the averaged optimum of one by same-letter orthogonality. The rank condition fails, since all $F_a$ are scalar. In contrast [Order](Order.md) has equal means too and requires strictly more. Neither noncommutation alone nor the conditional means alone decide the question.

## Faithful targets remove one limit, with a quantitative estimate

If all prescribed single-state outputs at a row satisfy $\sigma_e\ge\lambda I$ for a common $\lambda>0$, then at any potential the exact-output **infimum** equals $F^0_{*,j}$. More precisely it exceeds $F^\delta_j$ by at most $(2\delta/\lambda)\log_2|E_j|$ for $0<2\delta<\lambda$. Given a witness with actual outputs $\tilde\sigma_e$, take an independent flag of probability $p=2\delta/\lambda$. On that flag use orthogonal input labels with decoder preparing
$$
 \frac{\sigma_e-(1-p)\tilde\sigma_e}{p}.
$$
This is a state by the operator norm bound $\|\tilde\sigma_e-\sigma_e\|_\infty\le 2\delta$. The common flagged channel is exact, orthogonality survives and Holevo information rises by at most $p\log_2|E_j|$ for **every** prior. This argument also works with a fixed finite menu of faithful targets by using the corresponding decoder on each request.

For the [Bloch example](Bloch.md), $\lambda=(1-\sqrt{17}/5)(1-1/5)/4$ works. Thus the unresolved number has the exact form
$$
 R=1+\inf\left[S(\bar M)-\tfrac14\sum_z S(M_z)\right],
$$
over finite extensions on output times environment with exact marginals $\mathrm{Tr}_E\tau_{iz}=\sigma_{iz}$ and same-letter orthogonality, $M_z=(\tau_{0z}+\tau_{1z})/2$. Indeed sign flips and interchange of the two ports act transitively, and symmetrizing with an input-independent direct sum flag makes the uniform cost maximal without changing its value. Both destinations use the same row. There is no regularization over time or tolerance here. The remaining infimum over dimensions cannot be dropped on this evidence. At width $n$ the automatic eigenvalue floor becomes $\lambda^n$, so this correction alone cannot interchange the limits in [Parallel](Parallel.md).
