# 19 · Sixteen pivots at the lower crossing

[Interactive atlas](atlas/Partners.html) · [Replay](Replay.md) · [Starting point, Reports 107–112](https://github.com/WILLxORxBILLY/obelisk-everything/tree/5fbda0df9bffcd25202209b0ed685e1dedfab430/new/open-exploration-20261228/finster/oneside) · [Full index](../README.md)

**The unrestricted sign remains open.** At $\kappa=7/172$, W and D attain $S+\kappa T=47/2752$, or $L=47/50$ with $L=64(S+\kappa T)/(1+4\kappa)$. No cheaper iid example or complete global exclusion is established. The result here is a smaller finite stopping theorem on the actual price and an additional inverse constraint specific to strict defeat.

## What a proof now has to exclude

Use [72](../consistency/charge/README.md). Physical inputs are probability measures on Hermitian four-by-four matrices of mean trace one and at most two eigenvalues of either strict sign per matrix. The compact sign question has $\tau=\operatorname{tr}/4$, $\tau z^2=1$, $t_z=\tau z\ge0$ and the same inertia limits. Count all eigenvalues with multiplicity, including nonreal and defective products. The compact excess kernel is
$$
 K(z,w)=.215\sum_j r_j^2-.045(\sum_j r_j)^2-.94t_z^2 t_w^2,\qquad r_j=|\lambda_j(zw)|.
$$
The objective $I(q)=\iint K\,dq\,dq$ uses independent draws of the same law. A negative value converts to a physical defeat by weighting by $t_z^2$, renormalizing and taking $z/(4t_z)$ at positive trace. At zero global minimum the physical equality reduction is exact. The two candidate laws in trace-four units use $X=I+\sqrt a\,\Gamma(v)$ in one Clifford star. W uses ten signed orthonormal axes at $a=2$. D uses sixteen even signs divided by $\sqrt5$ at $a=5/2$. All masses are equal within each model.

**Sign and rigidity.** Test sizes 11 to 16 directly (smaller sizes are [settled](../joint/rank/README.md)). For longer laws select 16 greedy Gram pivots in $K-c$, where $c\le0$ is the putative minimum. Let r be the last pivot length. Preserve the first 15 rows exactly at value c. For a chosen integer $N\ge16$ forbid a reduced population on at most N priced shapes and the 16 marks with PSD centered table, $r>0$ and
$$
 0\le I(q)-c\le r^2/(N-15).
$$
See [113](relative/README.md) and [117 §5](reduce/README.md) for the full tests. **A finite level passes if and only if the sign and two-orbit classification are true.** The tolerance shrinks with the actual configuration. The key proof rules out a sequence of false survivors collapsing onto a model. It uses one controlled change of the conditional population in a single cloud. The initial degree-96 polynomial rank allowance of [108](../oneside/minorant/README.md) was over $6\cdot10^{19}$ even before approximation. At relative error $1/10$ the pivot test needs at most **41 shapes**. This is an example level, with no claim it passes.

**Strict defeat.** On a smallest defeating list maximize the negative determinant of compact K. Its inverse supplies conditional partners. Deleting one partner at a time forces a common vector budget and a sharp size-dependent bound. [114](cavity/README.md) retains 15 exact zero rows, a strictly negative sixteenth row, an exterior replacement constraint and that budget on a single smaller PSD table. A concrete option uses direct checks through size 44 plus an exterior-probe system of at most **44 shapes** and the proposed probe for all longer first defeats. This separate sufficient test concerns the sign. The compressed quadratic is positive. Using its negative row alone to announce a defeat would misprice the population.

## Evidence and limits

| Report | Main result |
|---|---|
| [113 · Pivot isolation](relative/README.md) | Local spectral coercivity and insertion close the vanishing-pivot loophole, including a diffuse minimizing law. |
| [114 · Omitted partners](cavity/README.md) | Simultaneous inverse budgets, exact singular-face controls, and finite reduction preserving determinant-selected prices. |
| [115 · Exchange](exchange/README.md) | Two-site replacement, all-edge saturation at the first determinant optimum, and a quartic system in $5n^2+38n+2$ variables. The real-signature solve ran only on the small controls. |
| [116 · Reciprocal spectra](physical/README.md) | Sharp exterior-cube mismatch bound for split spectra. Balanced laws can have zero mismatch, so this payment alone is insufficient. |
| [117 · One sign plane](reduce/README.md) | Price error at most $2080N^{-5/4}$ from $N=1854$ with a probe and symmetric-square coordinates retained. Sharp abstract relative error for 113. |
| [118 · Retained records](transport/README.md) | Explicit four-bit tag to D measurement on 512 phases. Fairness and recovery leave eight different conditional prices. The sharp uniform replication factor for zero price change is 99,681,120 under the stated phase access. |

The determinant selections in 114 and 115 use different diagonal conventions and need not select the same list. The artificial raised targets in 114 and 115 test the methods. The physical price, sampling convention and real Clifford encoding are supplied. No result equates geometric dimension with binary comparison rank, decodes the sixteen hidden frame imbalances, or converts a simulated comparison into authenticated source reuse.

[124 · Pivots](atlas/124-pivots.png) · [125 · Budget](atlas/125-budgets.png) · [126 · Exchange](atlas/126-exchange.png) · [127 · Splits](atlas/127-split.png) · [128 · Compression](atlas/128-compression.png) · [129 · Recovery](atlas/129-records.png)

[Exact and formal checks](verification.log) · [Offline display checks](atlas/render.log). General proofs are written mathematics. Lean checks eight scalar steps. The native reader uses the documented core stand-in.
