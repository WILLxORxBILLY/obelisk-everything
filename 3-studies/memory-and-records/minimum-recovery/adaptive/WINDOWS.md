# The Adaptive Window Theorem

Use N independent fresh windows, each drawn from the same arbitrary joint law on m binary defect indicators. Within a window the defects can be arbitrarily dependent. Each read has its own independent known flip probability \(0\le p<1/2\). We test \(T=\Pr(S=0)\le a\) against \(T\ge b\), where S counts defects. Risk is the larger worst-case error. A randomized observer may choose addresses, interleave the N windows, use all past reports and stop early. Each window has a hard cap of k reads of **distinct** addresses. No other information about hidden bits is available.

For every \(m,k,N,p,a,b\) in this model,
\[
\boxed{R^{\rm adaptive}_{m,k,N}=R^{\rm uniform\ count}_{m,k,N}.}
\]
This equality compares optimal risks. An individual policy can discard information. A fixed known structured law could make some addresses more valuable than others.

### Proof by simulating the full conversation

Let \(\pi\) be the law of S. Each uniform count Z has channel \(A\pi\). Conditional on \(S=s\), sample \(H\sim{\rm Hypergeom}(m,s,k)\), then sum independent \({\rm Bin}(H,1-p)\) and \({\rm Bin}(k-H,p)\). This works for every joint defect law because uniform address selection has the stated overlap with any fixed set of s defects. Thus the adaptive observer can implement the count test.

For the converse, realize every \(\pi\) by a hard law drawing S and distributing its defects uniformly over all subsets of that size. This is a subfamily for a lower bound. It imposes no exchangeability restriction on the upper bound.

1. Given just the N counts, independently form a uniformly random k-bit string of each specified weight.
2. Run the proposed observer with its actual randomization. Whenever it requests an unused address of a window, serve that window's next bit. Continue until the observer stops.
3. Return its decision, keeping all addresses, reports and stopping times in the simulation if needed.

For a fixed random seed, a specified path pins down each requested address before its report. Within a given window these addresses are distinct. Under the hard law their joint noisy bit probability on this path equals the corresponding prefix probability for sampling in a fixed order, by permutation invariance. Across windows the path probability factors because the specified path fixes the lists, and the inputs and instrument errors are independent across windows. Each fixed-order string is exchangeable given its weight, proving exactly the simulator law. This reasoning applies to every possible path, including paths of different lengths. Integrate over the seed.

Therefore any adaptive decision has a randomized count-only counterpart with the same errors on the realizing subfamily, which ranges over the full count simplex. Conversely every count test has the same errors on all laws with that count distribution. This proves equality of the achievable worst-case error constraints, including unequal error tolerances. [Lean](Adaptive.lean) checks the abstract transfer implications given simulation. The path argument is analytic. [Exhaustive check](windows.py) verifies all 576 deterministic full-depth address trees for m=4, k=3 at 10% noise and 23,040 path probabilities.

### Exact recoverability and sample exponent

By [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7), a common report law on the two promised classes makes the class bit undecodable. Every count collision lifts to the two uniform-placement laws and survives every adaptive transcript by the simulator. Conversely the uniform count law itself is available. Hence the **minimum** exact repair in the adaptive address model is still
\[
 k_{\min}=\min\{ k: b>a+(1-a)D_{m,k}\}.
\]
Here \(D_{m,k}\) is the maximum gap in zero mass among count laws with matching moments through degree k. See the [finite construction and both directions](../lifting/WINDOW-THRESHOLD.md#the-exact-window-collision-theorem). For the numerical value of T without a promise the minimum stays m.

For clarity put \(\rho=\max_{\pi_0\le a,\ \nu_0\ge b}\sum_z\sqrt{(A\pi)_z(A\nu)_z}\), where \(\pi,\nu\) range over probability vectors. At fixed \(0<\alpha<1/2\) and \(0<p<1/2\), on the identifiable side, the [matching finite bounds](../lifting/WINDOW-THRESHOLD.md#where-the-sample-bounds-meet) are
\[
\left\lceil\frac{\log(1/[4\alpha(1-\alpha)])}{-2\log\rho}\right\rceil
\le N_*^{\rm adaptive}\le
\left\lceil\frac{\log(1/\alpha)}{-\log\rho}\right\rceil.
\]
The lower bound takes the closest pair through N draws and uses \(\mathrm{TV}\le\sqrt{1-\rho^{2N}}\). The upper bound uses its likelihood ratio, whose square-root moments on the two classes are bounded by \(\rho\) by differentiation at the optimum.

Thus the [discrete cutoff](../lifting/WINDOW-LIMIT.md) and [disk exponent](../lifting/DISK-EXPONENT.md) carry over without loss. For \(0\le a<b<1,\ k/\sqrt m\to c\), define
\[
L(c)=\min\left\{\|w\|_1:\sum_{j\ge1} w_j\cos(t\sqrt j)=1\quad(|t|\le2c)\right\},
\qquad
c_*=L^{-1}\left(\frac{2-a-b}{b-a}\right).
\]
Below \(c_*\) the two classes eventually collide. At equality use the finite criterion. Above it
\[
\boxed{\log N_*^{\rm adaptive}=k\,\Gamma_{1-2p}(c_*/c)+o(k).}
\]
The linked analytical disk argument supplies the constant, with the same coefficient in the upper and lower bounds. At \(a=0,\ b=\operatorname{sech}^2(\pi/4),\ c=\pi/2,\ p=0.1\) one has \(c_*=\pi/4\) and
\[
0.558704<\lim\frac{\log N_*^{\rm adaptive}}k<0.558706.
\]
[Interval replay](disk.log) rechecks the numerical evaluation, distinct from formalizing the prior asymptotic analysis.

## The Reread Boundary Theorem

If a second measurement of the same underlying bit is allowed, charge it to the same cap k and draw fresh independent read noise. The above simulator need not reproduce the joint probabilities of repeated measurements. There is still an exact recovery conclusion and a sharp variational threshold.

By **Obelisk.recovery_iff_constant_on_fibres**, the same minimum k for exact-law identification holds. Indeed each prescribed path involves at most k distinct true bits per window. Under uniform placement, the probability of any particular d-bit pattern with j defects is
\((s)_j(m-s)_{d-j}/(m)_d\) given s, using falling factorials. This is a polynomial in s of degree at most d. Repeated errors conditional on this pattern contribute a factor independent of s. Hence matching the first k moments still defeats every adaptive path. The uniform distinct-site experiment remains available for sufficiency. [Small check](windows.log) includes all 512 three-read sequences of addresses and answers for even versus odd parity laws on four sites.

For sample cost, let \(\mathcal T\) contain all deterministic one-window depth-k trees, including rereads. Pad early stopping. Let \(B_t\pi\) be the leaf law under uniform placement for tree t. For positive fixed noise define
\[
\rho_{\rm rep}=\max_{\pi_0\le a,\nu_0\ge b}\min_{t\in\mathcal T}
 \sum_\ell\sqrt{(B_t\pi)_\ell(B_t\nu)_\ell}.
\]
The same two finite bounds above hold with \(\rho_{\rm rep}\), even under interleaving. In particular \(\log N_*=-\log(1-\rho_{\rm rep})+O_\alpha(1)\) as \(\rho_{\rm rep}\to1\).

**Upper bound.** The affinities are continuous and concave in the two laws. Randomizing the tree makes the objective linear in the mixing distribution. Equivalently the downward closure of the attainable vector of affinities is convex and closed. Separate it from the open orthant where every entry exceeds \(\rho_{\rm rep}\). A separating normal must be nonnegative by downward closure and can be normalized to sum one. This gives a fixed distribution over trees with maximum averaged affinity \(\rho_{\rm rep}\). Use a fresh random permutation of addresses per window, mapping a repeated virtual address to the same physical site. The channel recording tree and leaf has the prescribed mixture affinity for every law with the given count distribution. Apply the preceding likelihood-ratio argument.

**Lower bound.** Take a maximizing pair and uniform placement. For a local record h of queries and answers, let \(P(h),Q(h)\) be the two probabilities of those answers for those prescribed queries. Define a potential at depth k by \(F(h)=\sqrt{P(h)Q(h)}\) and at smaller depth by
\[
F(h)=\min_i\sum_{y=0}^1 F(h,(i,y)).
\]
The root is \(\rho_{\rm rep}\). Also \(F(h)\le\sqrt{P(h)Q(h)}\) by Cauchy–Schwarz. At a global partial path take the product of the N local potentials. For any selected next window and address the sum over its children is at least the parent product. At termination the path affinity contribution dominates the product by independence for fixed path lists. Summing out the tree proves affinity at least \(\rho_{\rm rep}^N\). Conditioning on the random seed and including it in the transcript gives the same bound. This supplies the common lower bound.

The repeated-address optimization gives a finite sharp order. I have not evaluated its separate limiting coefficient in closed form. The explicit 10% coefficient above is for the original distinct-site budget. A cap on the total number of reads pooled across windows, or a source that repeats the same latent window instead of drawing fresh ones, would define other experiments.
