# What survives on a single path?

[Report](README.md) · [Exact checks](path.py) · [Data](atlas/path.json) · [Lean identities](Path.lean)

## A sharp comparison on the actual labels

Compare two laws of the label and the entire sequence $S_0,\ldots,S_N$. Both sample the **same** repaired label and initial sign law, with no reweighting. The reference measures $T$ initially and after each $JT$, as in [Appendix B](Capacity.md). A classical competitor must preserve its label and be stationary within it with the original sign marginal. Use total variation on these joint transcripts. With the label observed the loss is the weighted sum of conditional losses. The target starts at bias $m$, then flips with probability $\delta=1-m^2$ per tick. The target itself is generally nonstationary.

**At one tick the minimum is exactly $8/343$ on either repair.** In a positive mixed bin let $p=(1+m)/2$. Stationarity gives equal opposite flows $q$ in both directions, so the distance is
$$
 |p\delta-q|+|(1-p)\delta-q|\ge m\delta.
$$
Every $q$ between those two desired flows attains the bound, subject to feasibility. On all three mixed bins $m>1/2$ and $p\delta>1-p$. Both $q=1-p$ (maximal exchange) and $q=\delta/4$ (independent next sign) lie in the interval. These are actual permutations [A](Native.md). Average to obtain $E[m\delta]=dU$, the **same** discrepancy as the two measurement schedules in 1.3. Those equally good path approximations disagree about preserving the geometry when the next sign is published.

## Arbitrarily long paths with fresh slots

Write $B_{\rm open}=\sum_{|m_i|<1} M_i|m_i|$. Among stationary competitors the minimum worst-horizon distance is exactly $B_{\rm open}$ on both repairs. The optimal construction uses only the matched pairs of Appendix A plus supplied independent slots, the inverse retaining the slot. Even if a different stationary competitor is allowed at each horizon the infimum tends to this value.

For a mixed row orient $m\ge0$ and set $Z=(S_0+\dots+S_N)/(N+1)$. Every competitor has $EZ=m$. Test with $Z_+=\max(0,Z)\in[0,1]$. Under the reference, $E[S_iS_j]=\lambda^{|i-j|}$ for $\lambda=2m^2-1$. Hence the distance is at least
$$
 \max\left(0,m-\sqrt{\frac{1+|\lambda|}{(N+1)(1-|\lambda|)}}\right)
$$
by summing the geometric series and applying Cauchy. This needs only the marginals. For $m=0$ the lower bound zero suffices. Pure signs need no changes.

Conversely take the maximal permutation of Appendix A. At each tick apply it with independent probability $\delta$ within this label and otherwise hold. Every branch is invertible for its fixed control. On the paired mass $1-m$ this is exactly the fair-start symmetric chain. On the remaining mass $m$ the sign is constantly positive. The reference decomposes into that same common component plus mass $m$ of a positive-start symmetric chain. Thus the distance is exactly
$$
 m(1-(1-\delta)^N).
$$
No private matching index is forgotten. Paired membership remains on the word. Rational slots are sufficient here. This comparison grants an independent control tape conditional on the bin. It neither derives the tape nor makes an independent infinite path out of a finite permutation.

## A closed finite source and the cost of its missing randomness

If all randomness is in at most $K$ classical initial states per label and evolution and readout are deterministic, at most $K$ transcripts occur in a bin. The reference assigns each at most $\max(\delta,1-\delta)^N$. Thus the distance tends to one on each genuinely biased mixed bin. Holding pure rows constant attains the overall limiting lower bound
$$
 B_{\rm closed}=\sum_{0<|m_i|<1} M_i .
$$
A balanced mixed bin permits the deterministic alternating reference if an appropriate swap is available. The two actual repairs have no balanced mixed bin. This is a fixed-memory limit. It does not hold when a fresh measurement, fresh seed or an external clock with a private data stream is free.

The exact open and closed limits are $13745/150528$ and $5317/50176$ for H=1, and $8/91$ and $4/39$ for H=13. A finite permutation with the optimal one-step sign law can be asymptotically maximally distinguishable on its mixed bins. Its finite support is decisive.

## One more extremal characterization

For any literal bias law the open lower bound satisfies
$$
 B_{\rm open}=U E_\nu\frac{|m|}{1-m^2}\ \ge\ \frac{Ud}{1-d^2}.
$$
This is strict Jensen away from the constant mixed posterior by strict convexity on $(-1,1)$. Thus the H=13 observation simultaneously minimizes the stationary open path obstruction, the two entropies of 1.4 and the needed real closure at rational counted data. The closed lower bound has an extra issue at balanced bins. When all mixed biases are nonzero, Jensen for $1/(1-m^2)$ gives $B_{\rm closed}\ge U/(1-d^2)$, again attained by H=13. Even if balanced bins are allowed, at counted we can recover that inequality directly. Define $f(x)=1/(1-x^2)$ for $x\ne0$ and $f(0)=0$. The tangent at $d$ to the ordinary reciprocal minorizes $f$ everywhere, since its value at zero is $(1-3d^2)/(1-d^2)^2<0$. Strict contact only at $d$ proves the same uniqueness for the closed lower bound here.

All these minima are over specified experiments. None forces a minimization duty. The deterministic transcript bound does not apply to a unitary with an external measuring apparatus.
