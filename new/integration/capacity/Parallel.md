# Parallel inputs do not tensorize the hidden one-step cost

Fix one destination, a finite legal alphabet of pairs $(i,a)$ and a single output state $\sigma_{ia}$ in fixed dimension. Consider $n$ independent **ports** with arbitrary joint inputs from the product alphabet. The target is the entire product state at the one common terminal request. Two distinct origin strings must have orthogonal memory supports whenever their entire command string agrees. Define $C_n(\delta)$ as the infimum at worst joint trace distance $\delta$, over those witnesses, of the maximum input Holevo information. Use arbitrary finite common dimension. This is the zero-potential one-step problem of [HiddenQuantum](HiddenQuantum.md). No decoder gets the command string. This parallel task is distinct from $n$ consecutive times at which stopping is allowed.

## Theorem

For a law $p(i,a)$ write $m_a=\sum_i p(i|a)\sigma_{ia}$ and $B=\sum_a p(a)m_a$. Then
$$
 \boxed{\lim_{\delta\downarrow0}\limsup_{n\to\infty} C_n(\delta)/n=\max_p[H(I|A)+\chi(p_A,m_a)] =: V.}
$$
The same value holds with liminf, or infimum of limsup rates over sequences of errors tending to zero. One may add a bounded single-letter potential $\sum p(i,a)h_i$ to the right and its additive extension inside the worst prior on the left. The support orthogonality constraint is always exact. Error is on the output only. The order of limits matters.

**Lower bound.** Give the witness an iid prior. For each fixed string of commands the origin is perfectly distinguishable. The chain rule gives $nH(I|A)$ plus the information about the command string. Decoding the latter to the mixture of product outputs gives at least $n\chi(p_A,m_a)-o(1)$ at fixed $n$ as tolerance tends to zero. More precisely the loss is $O(\delta n\log|A|+h_2(\delta))$ by conditional entropy continuity for the bounded classical label. This is sufficient in the order of limits displayed. Optimize the prior.

**Upper bound.** We construct witnesses with vanishing joint error as $n$ increases.

For a joint type $p$ of length $n$ write
$$
 s=\sum p(i,a) S(\sigma_{ia}),\qquad u=\sum p(a) S(m_a),\qquad r=H(I|A)+s-u\ge0 .
$$
At a fixed command string of the correct marginal type, let $\mathcal T$ be its compatible origin strings of the joint type. Set $\rho_i=\bigotimes_t\sigma_{i_t a_t}$, suppressing string superscripts, and $M=\bigotimes_t m_{a_t}$. We first show how to distinguish the strings given the command **inside the orthogonality proof**, using their quantum outputs and a bin index with at most $\lceil 2^{n(r+4\epsilon)}\rceil$ values. Here $\epsilon=n^{-1/4}$.

* Pin the spectral interval of $\rho_i$ to $2^{-n(s\pm\epsilon)}$ with projector $P_i$ and of $M$ to $2^{-n(u\pm\epsilon)}$ with projector $Q$. Eigenvalues zero are excluded. Each typical projector succeeds with probability $1-o(1)$ on $\rho_i$, uniformly over types. For $Q$, measuring in the product eigenbasis of $M$ gives independent log eigenvalues of total mean $nu$ since the empirical pair counts are fixed. The total variance is $O(n)$ because the type-averaged second moment is bounded by $\sup_\omega \sum_k \lambda_k(\omega)\log^2\lambda_k(\omega)$ in the fixed output dimension. This argument also applies to $P_i$.
* Put $T_i=QP_iQ$. It succeeds on $\rho_i$ with probability $1-o(1)$ by the gentle projection bound. Since $P_i\le 2^{n(s+\epsilon)}\rho_i$ and every compatible string has probability $2^{-nH(I|A)}$ in the conditional product distribution,
$$
 \sum_{i\in\mathcal T} T_i
 \le 2^{n(s+\epsilon+H(I|A))} Q M Q
 \le 2^{n(r+2\epsilon)} I .
$$
* Hash the strings independently into the indicated number of bins. Within a bin use the square-root measurement of the $T_i$ (complete on the kernel). The Hayashi–Nagaoka inequality bounds the decoding error on $i$ by $2\operatorname{Tr}\rho_i(I-T_i)+4\sum_{k\ne i\text{ in bin}}\operatorname{Tr}\rho_i T_k$. Taking expectation makes the second term at most $4\cdot2^{-2n\epsilon}$. Thus one partition has $o(1)$ mean error. Markov expurgation removes an $o(1)$ fraction with large error. Assign each exceptional word an additional private bin if needed.

**Handling exact supports.** For good strings use a common dilation of the distinguishing measurement on the output and bin, and normalized projection onto the correct outcome as in [HiddenQuantum](HiddenQuantum.md). This changes the state by $o(1)$ uniformly and gives exactly orthogonal supports. The embedding is common, only the projection depends on the command. The terminal decoder forgets the auxiliary labels and undoes the common embedding, with a TP extension. Exceptional strings use a separate flag and labels with exact outputs. All strings of a joint type have the same mean-error guarantee after mixing uniformly over simultaneous permutations of the positions, recording the permutation as an input-independent flag and undoing the output permutation at readout. Each permutation separately preserves the orthogonality rule. Equivalently keep the expurgation and average over these permutations to equalize its small cost.

**Information accounting.** At uniform joint type before projection, use output plus bin. The average output entropy is at most $nS(B)$ by subadditivity and concavity on the empirical average. Bin entropy is at most $n(r+4\epsilon)+O(1)+o(n)$, including the exceptional flag and its exponentially many labels with total probability $o(1)$. Each signal has entropy $ns$. Projection changes Holevo information by $o(n)$ by conditional entropy continuity with the classical input alphabet of size at most $|E|^n$. Thus the total is at most
$$
 n[S(B)+r-s]+o(n)=n[H(I|A)+\chi(p_A,m_a)]+o(n).
$$
The permutation mixture is covariant and the uniform input achieves its maximum within this type by concavity. Store the joint type in a direct sum. This provides orthogonality even across types and adds only $O(\log n)$ bits. The potential is constant on each type. The permutation flag is independent of the input. Its size need not be optimized in a one-step Holevo objective. Operationally one first treats each fixed parallel width as a one-step alphabet and applies the charged coding theorem with its stated tolerance.

## A strict test of tensorization

In the [Bloch experiment](Bloch.md) the maximum $V$ is attained at the uniform prior. The objective is concave since it equals $S(B)+H(I|A,\text{output})-\sum p(i,a)S(\sigma_{ia})$ for the classical-quantum state. Local sign flips and exchange of the two qubits act transitively. Consequently $V=L=1.270422092220095\ldots$.

[The resolvent obstruction](Rigidity.md) shows $\lim_{\delta\downarrow0} C_1(\delta)\ge L+10^{-27}$. Thus for **every sufficiently small fixed positive tolerance** and sufficiently large parallel width, $C_n(\delta)<n C_1(\delta)$. The saving also persists along suitable sequences of vanishing joint errors. The conjecture that the parallel asymptotic value equals the one-step sequential value is false. Collective quantum encodings attain $L$ in this parallel sense. The terminal decoder simply uses the common embedding inverse and forgets the auxiliary registers. The bin measurement depends on the command and is used only to build the encoding and certify its orthogonality.

This separation shows why regularizing across grouped inputs would give the wrong sequential answer. It is illegal to wait for the next command before answering a permitted stop. Under the actual strongly connected finite control hypotheses, [HiddenQuantum](HiddenQuantum.md) already removes regularization in time. The auxiliary dimension limit in that theorem is a separate issue.

## Limits of the argument

[An explicit pure qubit counterexample](Order.md) proves that the two limit orders really can differ.

The proof does not interchange $n\to\infty$ and $\delta\downarrow0$. In particular it leaves open whether $\lim_{\delta\downarrow0}C_n(\delta)$ is additive for every fixed $n$ with the whole product demanded. Projection onto a correct outcome changes the decoded output. Replacing it by an isometry appending a perfect outcome and then inverting the coherent measurement also generally changes that output. For a concrete obstruction, a tilted projective measurement on $|0\rangle$ can succeed with probability $1-\epsilon$, yet projecting on success rotates the state and introduces positive mass on $|1\rangle$. No positive weight of that resulting density can be subtracted from $|0\rangle\langle0|$. With faithful product targets, the smallest eigenvalue can itself be exponentially small. Trace closeness alone does not justify an exact positive correction at negligible rate.

If only **one selected coordinate** may be requested, faithful one-letter targets do admit such a correction uniformly. Given approximate marginals $\tilde\sigma$ within trace distance $\epsilon$, use a flag of probability $p=2\epsilon/\lambda_{\min}$ where $\lambda_{\min}>0$ bounds all single-target eigenvalues below and $\epsilon$ is small. On that flag store the whole input label and prepare the requested $(\sigma-(1-p)\tilde\sigma)/p$. This is positive by the operator norm bound, and the extra Holevo cost is at most $p n\log|E|$. This gives a strict finite-width saving even at exact output for that weaker menu. It supplies no right to relax the joint-output target.

The packing argument uses the square-root measurement inequality of [Hayashi and Nagaoka, Lemma 2](https://arxiv.org/abs/quant-ph/0206186), related to [classical data compression with quantum side information](https://arxiv.org/abs/quant-ph/0209029). The same-letter support construction and the minimax accounting are needed here in addition to an average decoding guarantee.
