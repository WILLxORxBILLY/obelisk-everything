# 31.20 · What is checked

[Python](checks/core.sh) verifies the chart, Gram identities, paired closure, signed rows, norms, endpoint arithmetic and the finite-field witness. Entrywise rounding is used only to propose witnesses or display figures. The accepted bounds are checked with integers. The prime calculation uses exact bounded integer products, including a panel update in binary64 whose integer sums are below $2^{53}$. The projection and mesh calculations fit signed 64-bit arithmetic. For example the mesh row norms squared are bounded by $2Q^2$ and the row sums of the inverse proposal by $120W$. The final ray contractions use arbitrary-precision integers.

[Rust](checks/cross.rs) takes only eight doubled roots, the fifteen integer seed matrices with scales and budgets, and the list of positive words. It reconstructs the tensor basis, original binary form, conjugations, orbits, Gram system and rank independently with checked overflow. It finds 1,100 after 22 and 1,105 after 23 prefixes. It shares the starting matrices with Python. It does not repeat the positivity estimates.

![The last five directions and the detected entry.](atlas/04.png)

<!-- page -->

## 31.21 · Native and formal scope

[Contrast.lean](proof/Contrast.lean) checks 22 declarations, including the integer first-effect bound, the final contradiction after clearing scales, the mesh and residual budgets, three sufficient contrast controls, sign cancellation and the prefix count. The contradiction is an arithmetic certificate. In the written proof the inequalities apply to real coefficients as well by the same positive linear combinations. The Lean file does not prove the representation construction, the floating-point proposal search, the general semidefinite duality theorem or the full channel argument.

The archived native interpreter tests all eight judgments and rejects each independently reversed judgment. The separate statement evaluator processes all eight with no skips. The archived certifier fails at the missing `StandardComplexity` module with exit 2. The original output is preserved. Removing exactly that import from a separate copy gives 17 checked declarations. Logs record dependencies. The checks reject admissions, new axioms and native decision shortcuts. The historical sources are unchanged.

The build uses Lean 4.36.0, Rust 1.91.1 and the [recorded tool versions](checks/versions.txt). [Replay](replay.sh) rebuilds the historical standalone engine, checks Report 30's core and rechecks this report, all figures and the offline browser controls. The exact scripts and acceptance conditions are in the package. [Ledger](LEDGER.md) records which sources were used.

<!-- page -->

## 31.22 · Costs, limits and next falsification

![The constraint from positive densities and the opposed constraint from a joint score.](atlas/05.png)

One source address prepares a state in 35 dimensions for the certified lower-contrast devices. Both 35 and 50 take six qubits if rounded to a power of two. A 35 by 35 channel branch has a Choi matrix of order 1,225. A direct dilation can allocate up to 3,675 branch-tagged environment values for the first release. Those are execution resources. The 396 real probe rows and the 23 test settings are design and verification data. They are never delivered to the running register.

The native two-tap control uses four endpoint comparisons, three otherness operations and twelve directed turn offers over six steps. No acquisition rate, preparation compiler or exact bounded fair-bit sampler for $1/225$ is supplied. The bare frame and a classical replacement do not authenticate the actual visited state.

The remaining question requires a different choice of write or pre-release action for a smaller witness, or a lower bound applying to every such choice through six turns. The [handoff](HANDOFF.md) specifies a finite exclusion test that can be run before designing an instrument. Neither a later failed continuation nor a small-contrast construction settles the requested minimum.
