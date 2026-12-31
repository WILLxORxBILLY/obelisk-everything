# 01 · A common clock through every admissible stop

**Theorem 17.1.** In the known-start, sharp-phase one-window experiment of [16 §01](../report-16/01-clock.md), joint site-or-off and completion error $2/11$ through 36 requires
$$
                  D_Q\in\{6r:175\le r\le182,\ r\in\mathbb Z\}.
$$
The unrestricted minimum is open. The classical price is 2,688. The upper construction still uses the three frequency spaces of ranks 64,64,54 per phase. In particular this result excludes **all** machines at 1,044, including mixed initial states and noncommuting measurements.

The phase read must be sharp at all finite stops. Only the genuine unmarked step is repeatable without restriction. A protected mark may arrive at entry or on a step, once at most. A mark carries the actual binding, never the age. There is no intermediate read or paid-for choice outside the carrier. The terminal measurement answers both questions together. Each available symbol has one unitary. None of these statements allows a different receiver after learning the stopping time.

## Exact remaining feasibility test

For testing a given return width $r$, take one history per delivered word through 36, including every allowed time for each mark. Treat the entry as a common preparation opportunity with alternatives off or a binding. Use at most $r$ columns per word, padded by zero. On each phase use a positive complex Gram matrix $K_p$ indexed by (word,column), of rank at most $r$. The blank has trace one, meaning the sum of squared column norms is one. An off entry may be identified with the blank by changing the preparation convention. Impose the following.

1. For every two allowed sources for the **same** physical symbol, the two-source block is unchanged on advancing both indices by that symbol. The equation includes all column indices. Compare even sources at different ages. For unmarked steps, source and target phases differ by one modulo six. Entry gates are separate from steps exactly as in the declared input alphabet.
2. Split $K_p=\sum_{i,b}K_p^{i,b}$ into positive matrices. At each required word the diagonal sum of the block for the correct site $i$ and completion bit $b$ is at least $9/11$. There is no independent phase-error allowance.

These tests are necessary and sufficient. Propagate a factor of the mixed blank to obtain the columns. For the converse factor each Gram matrix into vectors in its own phase summand. The common block equations give a linear isometry on the entire specified span for each letter, extendible to a unitary. For the unmarked step extend from each phase onto the next phase, guaranteeing the infinite promise. The other step symbols can also be completed between the equal phase summands. Separate phases have zero inter-block overlaps, so combining the extensions preserves the common gate. Each positive part is bounded above by the Gram and therefore vanishes on its kernel. It defines a positive effect by its form on the column span. The parts sum to identity there and extend to a POVM. The columns implement a density matrix, without a decoder-accessible column flag. Conversely the total reachable spans have equal dimension by the unmarked cycle and can be trimmed as in Report 16. This finite test does not restrict the number of spectral points separately. The trace exclusion below relaxes it, keeping entry bindings and unmarked returns alone.

## Higher moments and interpolation

Use the [Report 16 trace dictionary](../report-16/01-clock.md) with $X=(\rho_0,\ldots,\rho_6,A,B)$ for one binding. Here $\rho_i$ are its successive unmarked returns, $A$ its unfinished effect and $B$ its finished effect. Write $[w]=\Re\operatorname{tr}w$. If $\operatorname{tr}(A+B)\le p=174/64$, pad that one test with empty coordinates to equality. Write $a=\operatorname{tr}A$. Then $9/11\le a\le p-9/11$, and all nonconstant words satisfy $|[w]|\le2$. Padding affects no trajectory. It is only a device for this relaxed contradiction.

In addition to the earlier constraints use these three families together.

* All four-state words are invariant under simultaneous time translation within the sample, by unitary conjugation. Use cyclic permutation and reversal, retaining order otherwise.
* Test $[V X_i V X_j]\ge0$ for **every** pair of letters, with $V$ a real combination of the letters and identity. This is a squared Hilbert–Schmidt norm. Replacing $X_i$ with $I-X_i$ and omitting the identity in $V$ also gives a valid test.
* Keep the full Gram of products of degree at most two without the empty word. Split it into adjoint-symmetric and adjoint-skew parts. On representatives $w,v$, the entries are $[w^*v]\pm[w^*v^*]$, the real Gram of $(w\pm w^*)/\sqrt2$. Each nonempty one-letter word occurs only with the plus sign. Products include all pairs of states. The previous test omitted their mutual Gram constraints.

**Continuum verification.** Four outer intervals use the previous interval rules. For the middle sixteen intervals the [checker](moments.py) evaluates constraints at the actual $a$, with both trace bounds equal. At each endpoint a supplied nonnegative scalar multiplier or matrix $CC^\top$ is applied to each test. Interpolate these **multipliers** linearly, not their square roots. The interpolated multipliers stay positive. These are proof weights, never hardware choices.

Write $a=(1-t)a_0+ta_1$. With fixed multipliers the combined affine form in the moments has coefficients of degree at most three in $t$. The whole middle range lies below one with $p-a>1$, so the eigenvalue filling formula has a fixed polynomial branch. Given values $u,v,w,z$ at $0,1/3,2/3,1$, the cubic Bernstein controls are
$$
 u,\quad(18v-9w-5u+2z)/6,\quad(18w-9v-5z+2u)/6,\quad z .
$$
Let these be $L_i,R_i$ for the fixed left and right multipliers. Linear interpolation gives degree-four controls $((4-i)L_i+iR_{i-1})/4$, omitting zero terms. For every control $c+\sum d_w[w]$ the exact upper bound $c+2\sum|d_w|$ is strictly negative. Bernstein basis weights are nonnegative and sum to one. This certifies the contradiction everywhere, including between the solver points. The residual test uses rational arithmetic, with no rounding-to-zero step.

All **80 bounds** are below $-20022/10^9$ in the scale of the supplied weights. See [factors](certificates/clock.json.gz), [exact upper bounds](certificates/residuals.json) and [optional numerical search](fit.py). Summing $\operatorname{tr}(A+B)>174/64$ over the 64 jointly measured labels forces return width at least 175. The exact phase cycle then forces dimension at least 1,050.

The upper machine in [16](../report-16/clock.py) gives worst success above 0.819478055 at 1,092. No certificate here forces the seven remaining exclusions below that machine. In particular, allowing independent one-label effects in the relaxation drops the requirement that all 64 pairs partition the same identity. Feasibility of that relaxation cannot certify a smaller machine.
