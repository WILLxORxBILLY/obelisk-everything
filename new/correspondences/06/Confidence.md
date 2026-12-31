# Optimal order at every confidence level

## Theorem D. One-sided discovery and refusal

Use exactly the stable calibrated binary scalar model of [Certification-gap](Certification-gap.md). No column bound or axis passes. Put $d=\binom{r-1}3$, $M=M_r$, and $0\le\delta<1$. A one-sided receiver must return the unique unordered frame with probability one on each valid input. On each invalid input its probability of returning any frame is at most $\delta$. Let Q be the minimum worst-input expected number of scalar calls, allowing adaptive randomized algorithms. For $r\ge 4$,

$$
\log_2\frac{M}{\delta+(1-\delta)M/2^d}
\quad\le Q\le\quad
\min\left\{d,\ r(r-1)+\left\lceil\frac{\log(1/\delta)}{\log(64/43)}\right\rceil\right\}.
$$

Use infinity in the second upper bound at zero error. In particular Q is of order

$$\min\{d,\ r^2+\log(1/\delta)\}$$

uniformly as r grows, including confidence targets depending on r. This improves the confidence term in the shared acquisition bound and proves its optimal order. It does not bound the number of calls required just to test validity, with no frame output.

### Lower bound by packing accepting transcripts

Fix the random tape outside the common null set of failures on the finite valid population. For each valid F let $q_F$ be its path length. As in the original affine argument, its leaf contains at least $2^{d-q_F}$ calibrated forms. The M leaves are disjoint because outputs differ. At most one valid input lands at each. For this tape the number of false accepts is at least

$$\sum_F 2^{d-q_F}-M.$$

Take expectations. At most $\delta(2^d-M)$ false accepts are allowed on average, by summing per-input bounds. Jensen on the uniform choice of F and the random tape gives $M2^{d-\bar q}\le M+\delta(2^d-M)$. This gives the stated lower bound even for expected cost averaged over genuine frames. It is at least $\min\{d,\log_2 M+\log_2(1/\delta)\}-1$. Use $\log_2 M=r^2/2-O(r\log r)$ from [quadratic acquisition](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6908bc54a24dec79622bbb145a50c59b1550a039/new/joint-acquisition-frontier/Quadratic-acquisition.md). At zero error the lower bound is exactly d.

### Upper bound by restricting before validating

The critical observation is that a successful projection preserves calibration **on each restriction**, even if the two children interact. This suffices for an expected-cost bound on completely invalid inputs.

1. In a calibrated s-dimensional cell, use its own restricted cubic and metric. For $s\le3$ return the orthonormal chart. Otherwise pick x uniformly excluding zero and its characteristic unit u. Read the symmetric local multiplier in $\binom s2$ scalar calls using the known diagonal. If it fails the projection equation, refuse. Recurse on the orthogonal image and kernel with their **restricted** cubics. No mixed tests are used at this stage.
2. Indeed $M_xu=x$. The two characteristic vectors are x and $u+x$, so both summands are nonzero, nondegenerate and nonalternating. Orthogonal charts exist by the usual binary line and hyperbolic-plane elimination. Symmetry and diagonal calibration restrict. For a,b in the image, $C(x,a,b)=g(a,b)$ by the projection equation. In the kernel, $C(u+x,a,b)=g(a,b)$. These give precisely the two new units. In a genuine frame the split is a partition of atoms, so recursion always returns that frame. In general a surviving proposal F is orthonormal, and may be wrong.
3. Charge potential $s(s-1)$. On valid cells the random selector in atom coordinates gives a uniformly random nontrivial subset. With unconditioned bits each ordered pair stays together with probability 1/2. Removing both extremes decreases this, so the expected sum of child potentials is at most half the parent. On invalid cells [Theorem A](Sharp.md) bounds the probability of any children by $7/16$, even before excluding the two automatic passes. Their total potential never exceeds the parent. Induction now bounds **all** expected proposal costs by $r(r-1)$, since reading the multiplier spends half the potential. Each run still has at most cubic cost.
4. Freeze F. Compare it with fresh independent triples from the same source, refusing on the first mismatch. Any invalid C differs from F by a nonzero alternating three-form on the quotient. The [distance bound](Sharp.md) gives rejection probability at least $21/64$ per fresh uniform triple, conditionally on the entire proposal transcript. This costs one scalar per triple. Sampling independent vectors modulo the unit within each triple improves the constant. The probability of all passes is at most $(43/64)^n$. For small d or exact work, query the d coefficients instead and decide locally.

This is an expected polynomial-time procedure. In particular, for $\delta=2^{-32}$ the unconditioned validation budget is only 56 scalar calls at every rank. The benefit over a preliminary reuse audit is most pronounced at very high confidence. To screen many invalid sources cheaply, [Theorem A](Sharp.md) still offers early refusal without constructing a chart.

### Executable boundary

[Calibrated in certify.py](certify.py) implements both branches. Call `Calibrated(r, scalar).compile()` for exact interpolation or supply `bits=32` for one-sided error at most $2^{-32}$. The latter switches to exact mode whenever its deterministic bill is smaller than the expected upper bound. A Reject exception means a witnessed failure under the stated input contract. Tests use fixed seeds for replay. Assurance assumes genuine fresh randomness independent of the fixed service. A deterministic public list with fewer than d constraints cannot be used as exact proof.

The [census](tests.txt) decides all 1,042 rank-four through rank-six calibrated products via the d-coordinate method, cross-checking against the reuse enumeration. As a negative control on the raw proposal branch, 287 of the 992 rank-six impostors generated a frame in their respective seeded runs. After **one** fresh test 165 still survived. These are concrete errors in an intentionally under-tested receiver. They demonstrate why even terminating recursion on well-formed charts needs its final check.
