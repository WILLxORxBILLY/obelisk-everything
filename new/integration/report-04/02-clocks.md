# 02 · One-way clocks and a support dichotomy

One letter $a$ takes $p$ to $q$ and holds $q$ forever. Start at $p$. A common stop channel must give $A$ at zero and $B$ at every positive time through $T$, for arbitrary distinct density matrices. If $q$ can also be prepared directly add a single stationary sector. This changes bounds by at most one. There are no intermediate readings. Set $\gamma=\tfrac12\|A-B\|_1$. The exact limiting tolerance for bounded memory is $\gamma/2$ by [01](01-collision.md), attained by returning the midpoint. For smaller error the profile transport fails because the $q$ self-loop exhausts its capacity. The collision paths are the empty word and $a$ followed by the formal inverse of the loop at $q$.

## Theorem 2 · Exact dimensions

With only root $p$, classical exact size is $T+1$ by interpolation on the repeated letter (if $T\ge d$, samples 1 through $d$ force time zero), attained by a cycle. For quantum dimension there is a sharp dichotomy.
$$
 D_Q(T,0)=
 \begin{cases}
 T+1 & \mathrm{supp}\,A\not\subseteq\mathrm{supp}\,B,\\
 (1+o(1))\sqrt T&\mathrm{supp}\,A\subseteq\mathrm{supp}\,B.
 \end{cases}
$$

In the first case pull the effect projecting onto the kernel of $B$ back to $E$ on memory. From the initial mixture select a pure component with positive $E$ expectation. Every component has zero expectation at times $1,\ldots,T$. Thus $E^{1/2}U^n\psi=0$ for all these times but not at zero. Cayley–Hamilton for $U$ itself forces $d>T$. A classical cycle works. This includes **distinct nonorthogonal pure targets**. Perfect discrimination of $A,B$ is unnecessary.

In the second case $d(d-1)\ge T$ by applying interpolation to the channel output at times 1 through $T$. For the matching construction take a prime power $q$ with $m=q^2+q+1>T$ and $d=q+1$. There exists a subset $D$ of the cyclic group of order $m$ of size $d$ such that every nonzero residue occurs precisely once among ordered differences. Indeed the multiplicative group of $\mathbb F_{q^3}$ modulo $\mathbb F_q^*$ is cyclic of this order. Take the one-dimensional points on a fixed two-dimensional vector plane. A nonscalar multiplier cannot preserve the plane, since it generates the whole degree-three field over the base. Two different planes intersect in a line. This is the cyclic projective plane construction of [Singer](https://doi.org/10.2307/2371047).

Start uniformly superposed on $D$, advance by the diagonal phases $\exp(2\pi i j/m)$ for $j\in D$, and test the initial ray only at stopping. Return probabilities are 1 at zero and
$$
 \alpha=(d-1)/d^2
$$
at every time from 1 through $m-1$ by summing the nontrivial character over the ordered differences. On yes prepare $A$, on no prepare $(B-\alpha A)/(1-\alpha)$. This is positive for all sufficiently large $q$ exactly under the stated support inclusion. A prime just above $\sqrt T$ exists with ratio tending to one by the prime number theorem. Along the horizons $T=q^2+q$ where positivity holds, the lower bound is met **exactly**.

**Matched noncommuting tests.** For $A=(I+Z/2)/2$ and $B=(I+X/2)/2$ one has $B\ge A/3$, so every displayed plane works. At $T=72$ the exact costs are 73 classical states and nine quantum dimensions ($q=8$). Replacing the two Bloch lengths by one gives nonorthogonal pure signals and costs 73 in either model. Even the same positive separation can be obtained with pure rays of overlap squared $1-\gamma^2$. The transport conflict, graph, rank two and exact tolerance threshold do not determine exact growth. Replacing the terminal request by a sharp refusal flag distinguishing $p$ from $q$ also forces $T+1$.

## Theorem 3 · Fixed positive error

For **every** pair above and $0<e<\gamma/2$,
$$
 D_Q(T,e)=\Theta_e(\log T),\qquad
 D_C(T,e)=\Theta_e((\log T)^2/\log\log T).
$$
Constants may depend on the pair. The classical device uses randomized preparation. A deterministic start requires $T+1$ classically, since an earlier return would violate the two disjoint error balls. The lower bounds for mixed preparation are those of 01.

Quantumly choose $d$ independent uniform phases among the $(T+1)$st roots, start uniformly on the $d$ coordinates and use the initial-ray test. For any $1\le n\le T$ the mean of each phase to that power is zero. Hoeffding on real and imaginary parts and a union bound give a deterministic choice with every squared overlap at most $e/\gamma$ whenever $4T\exp(-de/(4\gamma))<1$. Prepare $A,B$ on the two results. The phases are fixed in the design. No input word is sampled at run time.

Classically use disjoint prime cycles for every prime in $[x,2x]$, starting uniformly among their zero positions. Only those dividing $n$ return at time $n$. There are at most $\ln T/\ln x$ of these among $(1+o(1))x/\ln x$ primes. Choose $x=C\ln T$ with $C>\gamma/e$. The total size is $O_e((\ln T)^2/\ln\ln T)$ and the same two preparations suffice. The order matches Landau recurrence, not the deterministic period bound. These results are about **dimension**, so take another logarithm for bits.

### A general one-letter extension

For a finite unary path with a transient part of length $l$ and period $p$ thereafter, let $B_j$ be the eventual target at residue $j$ and $A_i$ the transient targets for $0\le i<l$. For one common channel the least bounded tolerance is the maximum of $D(A_i,B_{i\bmod p})/2$ over transient indices (zero for none), with $D$ trace distance. A cycle of period a multiple of $p$ exceeding $l$ suffices, centering each transient with its own eventual target. Necessity follows by recurring through multiples of $p$ and matching every earlier time along the same subsequence. At exact error, if any transient differs, classical dimension is $\Theta(T)$ and quantum dimension is $\Theta(T)$ if some $A_i$ has support outside $B_{i\bmod p}$, otherwise $\Theta(\sqrt T)$. Use the preceding lower bounds on the subsequence starting at that exceptional time with stride $p$ and skip a fixed number of initial powers before interpolation.

For the upper construction take a clock with $m>T+l$ and a separate $p$-cycle. The orbit rays at transient indices are not in general orthogonal. To avoid any unproved simultaneous test set $P$ to a multiple of $p$ exceeding $l$ and track time modulo $P$. Now each residue has at most one transient index. At that residue apply the corresponding shifted initial-ray test of the same clock and use its own two output preparations. At residues with no transient just prepare $B_j$. This proves the order claim with constant overhead. At fixed positive error, when the radius threshold fails, the same residue selection and the approximate clocks above give the orders of Theorem 3 by 01, using a sufficiently small common clock tolerance. A finite path ending with no legal letter is bounded trivially. No emitted outcome stream is being matched here.
