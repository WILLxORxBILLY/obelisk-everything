# Error at the new deadlines

Use four independent Haar U(2) matrices drawn once and the maximally mixed hidden qubit. For the three versions of the specified [trace branch](README.md), the **unconditional** mean cat infidelity with at most eight further calls after the indicated cut is bounded below as follows. Other reports may use arbitrary strategies within the respective total cap.

| Calls through cut | Total cap N | Mean infidelity at least |
|---:|---:|---:|
|4|12|$1/247390116249600$|
|5|13|$1/1979120929996800$|
|6|14|$1/23749451159961600$|

These assume the prefix is used. An independent random choice to use it with probability p multiplies the floor by p. The Bell-input test also bounds mean half diamond error for comparators inducing such a preparation. The [earlier floors](../interval-phases/HAAR.md) remain stronger at their shorter deadlines for the six-call prefix.

## Including losses on discarded translates

A forbidden coordinate is active when its full memory polynomial is nonzero. At a simulation node let w be the common squared norm of the fixed-phase kets on the **whole actual** enlarged domain D. Count the sum of squared active amplitudes over all live phases and all future phase strings and refinements, with no sampling denominators. A rejection with k remaining calls forces this sum to be at least
$$w/(4\cdot 2^k).$$

For a direct capacity rejection take the sampled posterior or the actual translated posterior on which the test fails. A failed translate disjoint from D can simply be removed. If any removed translate meets D, take the first such removal and use its capacity rejection immediately, before using the smaller bound on D. Up to that point the allowed set contains D. The same argument covers an equation actually satisfied on D and the terminal implicit zeros.

Under the paired simulation on the chosen posterior the sum, over its points, of normalized total misses is at least half the number of points. The sum of the upper bounds for inactive misses falls strictly short of that threshold, in multiples of a quarter. There is thus at least a quarter unit of active loss. Multiplying by w and dropping the phase sampling probabilities can only increase that contribution. The unweighted sum includes every such extension. This reasoning allows the loss to occur outside the original sampled posterior.

For recursive rejections follow the actual move. At a deterministic split on the old phases the selected child's fixed-phase norm is unchanged. A forced raw report also keeps w. A pointwise fair raw report costs a factor two on one selected child and reduces k by one. A pointwise fair free read sums the bounds on both children at half weight each. Free deterministic steps with no sampled split keep w. The uniform submask test has the same induction with zero inactive allowance at its terminal failure. The equation screening induction uses the actual common equation on both arms. Ignoring an equation or using a larger domain weakens the estimate. This proves the displayed inequality by the same finite recursion as the exclusion.

At the cut each of the four labels has a fixed representative full phase history. Choose the first x phase one, the complemented phase zero, both optional Bell phases zero when present, and y,u as stated. Each representative has squared norm $1/4$ from the two fair openings. Up to common frame and phase it is the required visible input. For each inactive full coordinate the trace identity and cancellation of Q apply to its suffix vector, so the test on representatives is valid. Distinct representatives and continuations give distinct full phase strings within a record. The resulting sum over all active Walsh evaluations is at least $1/(16\cdot 2^8)$.

By [Parseval and the integral Haar bound](../haar-gap/README.md), divide by $2^N$ and then by $2^{N-1}D_N$, where
$$D_N=\max_{a\le b\le c\le d,\ a+b+c+d=N}2L(a)L(b)L(c),\qquad L(i)=\operatorname{lcm}(1,\ldots,i+1).$$
This gives $1/(2^{2N+11}D_N)$. [audit.py](audit.py) computes the maxima 7200, 14400 and 43200. Padding on isolated blanks preserves the infidelity. The bound holds for fixed coins using the designated prefix and hence also after averaging those coins.
