# Formal scope and exact costs

## A reusable maximum from products

[Moments](Moments.lean) allows any finite case set and any index set of observations, including all legal or refused continuations. Each case has one complete response row. A product asks whether a list of predicates on individual coordinates all hold on that same row. On finite support each predicate is a disjoint sum of cell tests. This preserves span and order. It does not imply that a single experiment supplies that sum for free.

Let $s$ contain the attained rows. A row charge passing all zero-total tests through order $j$, yet nonzero at some row, needs at least $2^{j+1}$ rows. The empty test forces a second nonzero row. A coordinate separating those two rows splits the support into two parts, each still carrying a nonzero charge invisible through order $j-1$. This proves doubling for every additive commutative monoid. Thus tests through $\lfloor\log_2 |s|\rfloor$ suffice. The [cube proof](Cube.lean) gives equality at powers of two. On $k+1$ bits every order-$k$ event misses a coordinate. Flipping it cancels the parity charge exactly.

The statement `F43.entropy_test` combines this with the [earlier entropy theorem](../../centre/lean/Readout.lean). A supplementary alphabet can make the joint record stable while maximizing both conditional entropy and signed F09 residual precisely when it meets the maximum local width and these product totals of signed mass vanish. Positive finite counts embed in the positive reals used there. `F43.total` verifies that testing the pushed charge on distinct rows agrees with counting every original case. The criterion concerns one fixed counting experiment.

## Rank and observation price

[Price](Price.lean) and [Closure](Closure.lean) work over an arbitrary field. Full rank is equivalent to testing every discrepancy, via the annihilator of the span of product indicators. Equal successive dimensions force closure. Once multiplication by any one-coordinate test stays inside the space, all longer products lie in it. They span every function by the doubling theorem.

For $m$ rows and any retained linear subspace $W$ of functions on them, `F43.necessary` and `F43.sharp_price` give the exact number $m-\dim W$ of additional scalar linear totals for complete reconstruction. The lower bound allows arbitrary scalar linear questions. The construction selects actual same-row product indicators of at most logarithmic order by extracting a basis modulo $W$. This is an existence and dimension proof. It does not bound the number of physical readings, preparations or controller states needed to implement them.

## Two other experiments

[Kernel](Kernel.lean) assumes a finite additive group of loop labels and the verified character laws as hypotheses. Multiplying the returned total by one signature and summing over loops recovers the charge of that signature class times the group size. Thus all loop totals vanish exactly at zero charge per signature class. This applies even with coincident signatures. The identification of the loop group and the collisions of signatures for the guarded subset action require the separate combinatorial proof.

[Dispersion](Dispersion.lean) uses incoming shares $p_i>0$ summing to one and transported means $m_i$ in $[-1,1]$. Let $\Delta U$ be the residual before the split less its value after the split. Then
$$
 2\Delta U=\sum_{i,j}p_i p_j(m_i-m_j)^2,\qquad
 \Delta U\le 2\sum_i p_i(1-p_i).
$$
The loss vanishes exactly when all transported means agree. The upper bound is attained precisely when each distinct pair has squared difference four. For the declared equal-history append, $1-p_i$ is the corresponding append defect. The formal result assumes the scalar shares and means. It does not identify that defect with the sign loss or impose a backward sampling law.

Run `bash lean/replay.sh | diff -u lean/lean.log -` from the chapter root with `MATHLIB` pointing to the prepared checkout in the [log](lean.log). This checks 30 inherited theorems and 36 new ones with Lean 4.36.0. Each theorem has an axiom audit. The build treats warnings as errors and rejects placeholder proofs and compiler shortcuts.
