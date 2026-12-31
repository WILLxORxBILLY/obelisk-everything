# 15 · One population, one probe and the lower crossing

[Offline atlas](atlas/Population.html) · [Reproduction](Replay.md) · [Previous checkpoint](../survivors/README.md) · [Finster index](../README.md) · [December 21 selection theorem](../../beal/Proof.md)

**The unrestricted sign at $\kappa=7/172$ remains open.** The ten words W and the sixteen points of the demicube D both attain $S+\kappa T=47/2752$, or $.94$ after normalization. No cheaper independent population was found. The new results give a joint price formula for all spectra and a criterion that can certify uniqueness at a **finite order** if it holds. Neither a separating order nor a proof of positivity at one has been obtained.

## What would settle the question

The difficulty with an unmarked finite approximation is that W and D already cost exactly the target. A small downward error can persist at every finite order. [94 · One polynomial mark](scalar/README.md) moves those two zeros out of the test. Every other global minimizer would have a point of sufficiently large spectral deviation on its own support. That point must have nonpositive average excess against the entire population. Both known optima charge it strictly positively.

Write $b_n$ for the least compact excess on at most $2n$ actual matrices and **one** additional probe satisfying 94 (1). The probe is a test of a row, with no assigned probability. All priced samples are independent draws with replacement from a single law. Then

| Exact decision | Meaning |
|---|---|
| Some $b_n<0$ | A cheaper population exists. |
| Some $b_n>68/(25n)$ | W and D are exactly the minimizers, up to common unitary change of basis. |
| Every $0\le b_n\le68/(25n)$ | A further minimizing law exists at the same price. |

The proof uses the quantitative isolation theorem [51](../hinge/width/README.md). The threshold $10^{-1028}$ is conservative. An actual eleven-point population shows that replacing the probe by a mean constraint can keep the lower test inconclusive through $2\cdot10^{1028}$ orders. Its true excess is **positive**. The row test rejects it.

[93 · A second route](door/README.md) avoids 51. It compresses a regular spectral sector exactly at up to 1,010,000 points for a minimizer confined to that sector. For a residual probe, W and D pay at least $1/7{,}000{,}000$ in compact excess. Sampling error at residual mass p is at most $2.72p^2/n$. The regular and mixed prices are retained. This version requires both a large finite regular test and strict positivity in a marked residual test. Both are open.

## How the missing payment is recovered

* [92 · Joint remainder](adversary/README.md) uses repeated polynomial squaring and a concave envelope on the four signed coefficients of each **actual** product. It gives a sequence of nonnegative additions to the floor of 87 with relative remainder at most $68/4^m$. The estimate covers nonreal, zero and repeated roots, arbitrary orientation, radius, split and within-draw dependence. The split fixture that gave separate estimates .931938 and .939990 has true price about .955157. Depth six certifies **at least .9475934499553375 for every weighting** of the sixteen shapes. The exact positive remainder is a price reconstruction. Showing that it covers every polarized loss after integration is still required.
* [90 · First failing denominator](compression/README.md) gives a bound $1+\lceil168/\eta\rceil$ on the equal-weight list needed to witness a strict normalized saving if one of size $\eta$ exists. Every cut of the first failing list must have a cross deficit. On every eligible subset, [88](../survivors/fourier/README.md)'s gain $(3v+2Q_*)/16$ enlarges that required deficit. The proof covers the entire relaxed spectral cube by 350 rational Bernstein leaves. These certify the stationary diagonal budget, not the sign of the action.
* [89 · Simultaneous realization](lift/README.md) proves that a prescribed signed product table can be realized in one basis if all sublists of at most 363 labels can be realized for invertible shapes, or 517 at arbitrary rank. An impossible eleven-label table would price at $477/550$, passing both the cofactor test and every six-label test. Its first obstruction is seven. Realization bounds alone do not bound the number of labels needed for minimization.

## What a retained selection changes

[91 · Common assignments](correspondence/README.md) derives an exact determinant and cofactor alternative and tests simultaneous assignments on the same finite marks. Integration's suffix conflict, the Papers three-row matching and the Beal weights have explicit correspondences there. A common assignment with weights $3,1,3,7$ forces $4E H_3+3E H_4\ge21$ and $E H_4\ge3$. Both prefix minima cannot be requested from a single realization. With the Papers marginals, pooling gives price $37/25$ while the expected price conditional on a retained assignment changes from $349/150$ to $703/450$ under the two specified preparation laws. These are different sampling experiments. The comparison algebra supplies geometry, the variational functional supplies a price, and a selection law specifies probabilities. None implies occurrence, a clock or an execution cost.

## Plates

[99 · marked spectral cut](atlas/99-mark.png) · [100 · joint price](atlas/100-price.png) · [101 · spectral cube](atlas/101-cube.png) · [102 · fictitious savings](atlas/102-lift.png) · [103 · shared assignments](atlas/103-marks.png) · [104 · one probe](atlas/104-probe.png)

The atlas retains previous phase and budget diagrams, including the unrestricted upper comparison, the original budget theorem and the conditional lower results. The new controls use rational algebra, directed interval checks, 33 targeted Lean statements and three native comparisons. The general measure, realization and analysis proofs are written mathematics. Plots are rounded for display.
