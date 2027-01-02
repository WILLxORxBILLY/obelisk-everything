# A quantitative cost of committing to the 1948 prefix

The [trace-input exclusion](../trace-rescue/README.md) has the following robust version. Use its six-call prefix exactly, retaining the specified frames and spectator convention on that branch. Remaining operations can be arbitrary within the stationary model. Average over four independent Haar U(2) matrices drawn once, maximally mixed initial memory and controller coins. The **unconditional** final cat infidelity is at least

| Total cap N | Further calls m | Lower bound |
|---:|---:|---:|
|12|6|$1/30923764531200$|
|13|7|$1/494780232499200$|

These are bounds on all runs of the controller, including the other raw reports. They assume the indicated prefix is used. If an independent coin selects this policy only with probability q multiply by q. They do not give a positive floor for arbitrary twelve-contact controllers using different operations at the start.

## Proof

Refine all flags and fix the coins. Use the [Haar argument](../haar-gap/README.md) with one change in its weighted-loss step. Call a miss coordinate active if its full N-call memory polynomial is nonzero. The elimination of the generically invertible right factor Q shows that for a polynomial identity its trace-input coefficient vector must be in the necessary kernel on this suffix. Therefore a prefix point omitted by R in the [continuation check](../trace-rescue/README.md#3-an-unrestricted-continuation-test) contributes only active misses for every simulated extension, even when the controller is inaccurate.

At a rejected node with a sampled labels and k calls remaining, the conditional expected active miss weighted by two per future open contact is at least $1/(2a2^k)$. At a density rejection more than half the labels have only active misses. The paired bound gives at least $1/(2a)$ total active miss after averaging the future simulation, and the weights can only increase it. Otherwise follow the rejected child. A free split has half probability and halves a. A forced contact decrements k. A fair open child has half probability, doubles a and multiplies weight by two. A raw split has half probability, keeps a and also multiplies weight by two. Free randomness common to all phases can be averaged. These facts prove the induction including all earlier pruning steps.

At the six-call cut use the four initial words with $t_{10}=1$, $t_8=0$, $t_9=y$, $t_6=u$ and the two earlier Bell bits zero. The fixed-phase kets have amplitude magnitude $1/2$ from the two fair block openings. Each has squared norm $1/4$, exactly its initial sampling weight. The other phase histories accounted for in the trace identity are unnecessary in this lower estimate. The weights cancel future phase sampling probabilities. Consequently for full fine-history coefficients $b$ and unnormalized Walsh evaluations,

$$\sum_{b\text{ active}}\sum_t |L_t(b)|^2\ge 1/(8\cdot2^m).$$

By Parseval the left side is $2^N\sum_b\|b\|_2^2$ on active coordinates. The [integral Haar denominator](../haar-gap/README.md#2-denominator-of-an-integral-qubit-word) gives at least $\|b\|_2^2/(2^{N-1}D_N)$ physical average miss per active coordinate. Thus the total floor is $1/(2^{3N-4}D_N)$ using $m=N-6$. The exact census in [interval.py](interval.py) gives $D_{12}=7200$ and $D_{13}=14400$. Averaging over coins proves the claim. Padding on isolated blanks preserves error. The same cat test on Bell inputs bounds half diamond error for any comparator whose induced cat-preparation tree has the prescribed prefix.
