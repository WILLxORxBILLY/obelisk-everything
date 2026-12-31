# 18C · Repairing an adaptive path under concentrated errors

A single corrupted last split can redirect an entire decoder. Per-panel error budgets give no protection against this concentration. Here the algebra gives a way to recheck **the entire current claim** for a constant number of scalar requests, regardless of the number of past splits.

## Theorem

Fix an unknown frame before sampling the decoder's coins. Use the stable scalar interface of [Report 18](REPORT-18.md). Any causal adversary may see each request and answer and flip up to $\lfloor T/16\rfloor$ original responses anywhere among exactly $45T$ transmissions. It must respect the request, installations, duration, private future random choices and the decoder's own state. Take

$$Q_0=r^2+2r\log(2/\delta),\qquad
T=\left\lceil\max(4Q_0,35\log(2/\delta))\right\rceil.$$

Natural logs are used. With probability at least $1-\delta$, [walk.py](walk.py) recovers the entire unordered frame, counting refusal as failure. This gives polynomial time and a global flip fraction $1/720$ with quadratic requests at fixed confidence, even for $\delta=\exp(-O(r))$. The fraction is an explicit achievable guarantee. It need not be optimal. Calibration and delivery status are outside the noisy scalar channel.

A replay seed fixes a deterministic example. The theorem uses fresh random choices. It holds for each frame and each causal channel, without needing one seed that works against every frame simultaneously.

## 1 · A frozen true path and its length

Order the unresolved cells and always split the first of size at least four, visiting the selected child before its complement. Freeze an independent uniform nontrivial selector mask for each pair (split ordinal, size), reusing the choice on a retry. The noiseless path samples each ordinal once. The current partial cell is interrogated in strict upper triangular order on $k=s-2$ complement axes. An edge contributes one scalar entry. The last entry also commits the split. Add a formal infinite chain of terminal copies, each with the same answer. It costs one full step to advance on that chain.

Write $Q$ for the number of clean data edges before this chain. Its worst case is cubic. There is a useful much smaller tail. Track the number of committed clean queries plus the sum of squared current cell sizes, initially $r^2$. For a split with $a$ selected factors let $R=2a-s$. Its change is

$$\Delta=\binom{s-2}{2}-2a(s-a)=(R^2-5s+6)/2.$$

Conditionally on the clean past, $R$ is a sum of $s$ independent fair signs conditioned on not reaching $\pm s$. Removing both extremes only reduces the exponential moment of $R^2$. With a standard Gaussian $G$, the identity $\mathbb E_G e^{tG}=e^{t^2/2}$ and $\cosh t\le e^{t^2/2}$ give

$$\mathbb E e^{R^2/(4r)}
\le\mathbb E_G\cosh(G/\sqrt{2r})^s
\le(1-s/(2r))^{-1/2}.$$

Consequently $\log\mathbb E e^{\Delta/(2r)}\le(-5s+6)/(4r)+s/(2r)\le0$ using $-\log(1-u)\le2u$ on $[0,1/2]$. Iterate over at most $r-1$ splits, padding with zero changes. Discard the nonnegative terminal sum of squares. Markov's inequality gives $\Pr\{Q>Q_0\}\le\delta/2$. This bound concerns the true path defined by the tape, irrespective of which corrupted states the controller happens to visit.

## 2 · A constant-size test of arbitrarily deep claims

Each stack vertex stores the present orthogonal partition, the cell being split and a prefix of that cell's upper triangle. A completed split must pass deterministic checks. Both children are nonzero orthogonal, have orthonormal references and fill their parent. The selected child's characteristic vector is exactly the issued $x$. The inferred map equals the orthogonal projection onto that child. [Split.complete](algebra.py) checks these facts. An impossible completion becomes a special vertex whose only next action is to pop.

**Partition test.** A cell is lawful if it is the span of a subset of the actual factors. Randomly color the cells independently on two sides. Draw $y,z$ uniformly on the two direct sums respectively and $w$ uniformly on the ambient space. Test $C(y,z,w)=0$.

Every lawful partition passes. Otherwise some actual factor has nonzero coordinate functional on two cells. Indeed if all functionals were confined to one cell each, the factor itself would belong there by orthogonal decomposition and nondegeneracy. The two witness cells separate with probability $1/2$. Conditional on this, both random coefficients equal one with probability $1/4$. Their product has a nonzero coefficient so a uniform reader detects it with probability $1/2$. One test thus rejects with probability at least $1/16$. Make 32 independent trials.

**Prefix test.** A lawful current partition forces every earlier partition to be lawful because coarsenings are unions of cells. Moreover the selected child at each such past split has exactly the unique subset summing to that split's $x$. The projection check makes all past entries unique, so no earlier wrong bit can hide in a lawful descendant. This implication needs the characteristic-vector check. Mere orthogonality can accept a different subset.

The only remaining possible error is in the unfinished triangle. If $(i,j)$ is the next position in zero-based order, the known entries, their mirrors and the zero diagonal fill two rectangles that cover the entire prefix. They are rows $[0,i)$ against all columns, and row $i$ against columns $[i+1,j)$. For either rectangle choose independent uniform Boolean combinations of its rows and columns. Compare the observed contraction after reference correction to the predicted bilinear value of the prefix. A nonzero difference matrix is detected with probability at least $1/4$ since the left mask gives a nonzero row with probability at least half and the right mask then detects it with probability half. Make six trials per rectangle. Empty rectangles are legitimate zero tests. Terminal vertices pad these twelve slots.

Thus a correct prefix has no false alarms on truthful answers. For any off-path state the probability that truthful answers would pass is bounded by

$$\rho=\max((15/16)^{32},(3/4)^6)=(3/4)^6<0.178.$$

There is no union over all partitions or all past steps. The relevant state is fixed before the fresh trials. For steps with both errors the partition test alone suffices.


## 3 · Progress under attack

Every step uses 44 validation reads followed by one data read, even if checks already failed. On any disagreement pop one vertex, holding at root. On agreement append the data edge or a terminal copy. An invalid vertex always pops. Terminal and invalid steps still pay for a dummy data read.

Let a miss mean an off-path state whose freshly sampled truthful test vector passes, measured *before* considering any flips. The conditional mean of this indicator is bounded by $\rho$ at every step. This avoids conditioning on whether an adaptive adversary chooses to corrupt the current step. The bounded conditional Hoeffding inequality gives

$$\Pr\{\text{misses}>0.30T\}\le
\exp(-2(0.30-\rho)^2T)\le\delta/2.$$

Charge one additional bad step for each flipped response, even on a missed step. Except on the two stated failure events, at most $f\le(0.30+1/16)T$ steps are bad. Score a stack by correct prefix length less the remaining wrong suffix. Each ordinary step improves the score by one, including a pop on a bad path. Every other step loses at most one. Thus the final score satisfies

$$T-2f\ge0.275T>T/4\ge Q.$$

The stack has traversed a correct terminal edge. From there every possible extension carries the same answer. This proves the guarantee. [Walk.lean](lean/Walk.lean) checks the deterministic progress and top-of-stack implication. The concentration and geometric validation arguments are written proofs.

## 4 · Resources, limitations and example

Every round uses $O(r)$ random bits for masks. A literal stack of snapshots uses $O(Tr^2)$ logical bits plus array bookkeeping and the random choice cache. Each top state costs $O(r^2)$ bits, including the cell bases, quotient map and partial entries. The implementation shares unchanged objects. An alternative stores just the accepted edge bits and replays from the root. For each split ordinal retain a single lazily sampled stream of fair bits. Use its initial blocks of size $s$ until a nontrivial mask appears, always reusing that choice for the same size. On the true path each ordinal still has independent uniform choices. For one ordinal the chance that any size $4\le s\le r$ needs more than $mr$ bits is at most $r 2^{-3mr/8}$ for integer $m\ge2$, by rejecting at least $\lfloor mr/s\rfloor$ blocks of probability $2^{1-s}$ each. Hence the expected stored length per ordinal is $O(r)$ even over all possible retries. This gives $O(T+r^2)$ expected logical bits with polynomial recomputation. The concrete polynomial bound used here is the snapshot implementation. A deterministic finite-memory alternative for the tape is to pre-sample one mask for every ordinal and size using $O(r^3)$ bits. Standard Boolean matrix operations suffice. Even recomputing every split from its entries costs $O(r^4)$ bit operations per round with elementary elimination. The bound counts scalar responses. The physical cost includes $45T$ entire installed read operations and their returned signals.

In [the native demonstration](evidence/walk.json) 24 steps consumed 1,080 scalar requests. A flipped check held the root, a wrong partial entry was removed after fresh tests, an impossible completion was popped and a flipped check in the terminal chain caused a retraction. The final depth was 17 and all six factors were recovered. Four deliberate flips in this short example exceed the conservative certified budget of one. This single trace illustrates the mechanism. The probability guarantee uses the larger $T$ above and independent coins.

A channel which knows future validation randomness before choosing the state or an installation that changes while being interrogated falls outside this theorem. Whole-source substitution preserves all identities for the replacement. No path test certifies original provenance in that case.


## 5 · The paired-column version

With `fast=True` the same controller also protects [paired columns](paired.py). Keep the 32 partition trials. In the active cell write $A,H$ for the currently learned one and zero subspaces. Replace the first six rectangle checks by $C(x,a+b,z)=g(a,z)$ for independent uniform $a\in A,b\in H,z\in W$. The difference is a bilinear form on $A\times H$ versus $W$. If either membership assertion is wrong it is nonzero, giving rejection probability at least $1/4$ per trial. If both are true, **every completed column since this split began is correct**. Its two stored outputs lie on the two genuine sides and sum to that column's argument. This determines them uniquely, even if the implementation has since dropped dependent generators. The second six trials compare random linear combinations of the already paid readings of the unfinished column, which detect an erroneous prefix with probability $1/2$. At a completed split the same coarsening argument applies. Inconsistent completions are rejected.

Freeze one additional nonzero quotient mask per (split ordinal, remaining size). Remaining size strictly decreases within a true split, so these draws have the required law. Deterministic zero-read completions cost no edge. Each split has no more edges than its triangle. The true-path length estimate and the same global $45T$ bound follow. The [finite burst controls](evidence/finite.log) exercise both transition rules. The older 24-step native trace demonstrates the triangle version. The faster clean version has its own four native traces. For a straightforward bounded tape no more than $O(r^3)$ bits are needed for the additional masks. The expected-space optimization in §4 is stated for triangle splits.
