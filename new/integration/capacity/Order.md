# A strict order-of-limits counterexample

Use the [parallel convention](Parallel.md), including the whole joint output. Two vertices, two command choices $a$ per destination, both origins legal, one terminal qubit. For predecessor sign $i=\pm1$, use pure states with Bloch vectors
$$
 v_{0i}=(4i,3,0)/5,\qquad v_{1i}=(0,3,4i)/5 .
$$
At a given destination no predecessor or command is supplied to the decoder. Put $C_n^*=\lim_{\delta\downarrow0}C_n(\delta)$. Then
$$
 \lim_{\delta\downarrow0}\lim_{n\to\infty}C_n(\delta)/n=1,\qquad
 \lim_{n\to\infty}C_n^*/n\ \ge\ 1+\log_2(25/21)>1 .
$$
For the first limit the lower bound one holds at **every** tolerance by same-command orthogonality. In the parallel formula the uniform law maximizes by concavity and transitivity under rotations about the second axis through multiples of a quarter turn. Both conditional means are identical. For the second limit, subadditivity follows by tensoring witnesses at half tolerance and using entropy subadditivity for arbitrary correlated priors.

## A fixed-width reduction for pure outputs

Write $\psi_{ai}$ for the rank-one output projection. At width $n$ use the same notation for products, with $a,i$ now strings. Suppose for every fixed $a$ all same-command pairs have nonzero inner product. This property is required only at each fixed width. Then $C_n^*$ equals the infimum for **exact** signals
$$
 \psi_{ai}\otimes\eta_{ai},\qquad
 \eta_{ai}\perp\eta_{aj}\quad (i\ne j).
$$

Indeed dilate the common decoder to output times environment. Project onto the requested pure output and normalize. These replacements are product states and uniformly $o(1)$ away in trace distance by gentle projection. Since the original signals have orthogonal supports for a fixed command, these products have pairwise root fidelities $o(1)$ by applying the old distinguishing test. Divide by the positive pure-state overlaps to obtain pairwise root fidelities $o(1)$ on the environment alone. This division need not be uniform in width.

For clarity, the environment states admit a measurement with uniformly vanishing error. At one command let $W$ be the row of square roots of the states $\eta_i$ and $G=W^*W$, with block diagonal $D$. Then $\|G-D\|_1=o(1)$ by summing the off-diagonal trace norms. The square-root measurement on the environment has total error summed over the inputs equal to the sum of squared Hilbert–Schmidt norms of off-diagonal blocks of $\sqrt G$, since $W^*(WW^*)^{-1/2}W=\sqrt G$ on support. This is at most $\|\sqrt G-\sqrt D\|_2^2\le\|G-D\|_1$ by Powers–Størmer. Complete the measurement on the kernel. As in [HiddenQuantum](HiddenQuantum.md), use a single embedding for all commands and normalize the projections onto the appropriate dilated outcomes. This time only the environment changes. Thus the output stays exact and the tags become orthogonal at each command. Holevo information changes uniformly by $o(1)$ by conditional entropy continuity on the fixed classical input alphabet. The reverse inequality holds by feasibility.

## A tensor lower certificate

The squared overlaps at one site are 1 on identical labels, $9/25$ for opposite origins with identical command and $17/25$ across commands. Let $P_{ai}$ be the support of the exact tag, and set
$$
 P_a=\sum_i\psi_{ai}\otimes P_{ai},\quad
 M_a=2^{-n}\sum_i\psi_{ai}\otimes\eta_{ai},\qquad K=2^{-n}\sum_b M_b.
$$
This is a projection supporting $M_a$. For each $b,j$, its acceptance on $\psi_{bj}\otimes\eta_{bj}$ is at most $(17/25)^{d_H(a,b)}$, since the tag projections in the sum are disjoint. Consequently $\mathrm{Tr}(P_a K)\le(21/25)^n$. Binary testing gives $D(M_a\|K)\ge n\log_2(25/21)$ in bits. Add the $n$ bits forced conditional on the command to obtain the result. These tests only certify an information lower bound. The operational decoder never receives $a$.

The same proof works for pure signals with arbitrary pairwise nonzero same-command overlaps. Replace $17/25$ by the largest cross-command squared overlap for the given pair of letters and average the resulting single-site envelope against the chosen command law before taking the negative log for each test. A small but nonzero same-command overlap can therefore matter at every fixed width. Faithful mixed states such as the [Bloch instance](Bloch.md) evade the pure-product step. This example separates the two limiting problems. It does not prove strict subadditivity of $C_n^*$.

## Scope of machine checks

[Lean](Order.lean) checks the integer dot products, means and the envelope sum $42^n$ before normalization by $50^n$. [Native controls](Order.obl) enumerate pairs $(a,i,b,j)$ of one-site labels with the ordinary two-port comparison. The shared readings mid and low classify overlap 17 and 9 in units of $1/25$. The same command difference gates the origin difference on all 16 rows. Coverage and Force check these dependencies and the missing origin. These rows are comparison cases, never extra state or an operational look at another history. [Replay](strong.sh) and [receipt](../logs/strong.txt) include the individual reversed judgments. All quantum arguments are written proofs.
