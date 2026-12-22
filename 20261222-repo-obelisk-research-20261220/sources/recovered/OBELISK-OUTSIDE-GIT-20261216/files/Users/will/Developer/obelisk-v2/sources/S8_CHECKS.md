# Checks and design examples

Run on 16 November 2026. The derivations are in FINITE-RECOVERY.md. The accompanying results.json records all outputs. No empirical Obelisk measurements, independent review, or proof-assistant verification is claimed.

- 225 exact rational reconstruction identities: 2–6 bins, three attenuation strengths, off-diagonal entries, loops, and unknown linear backgrounds.
- 52 exact rational highest-order derivative identities: orders 2–5, including repeated endpoints.
- An exact simple-mark example verifies that an order-two response includes a size-four source; it is an inclusive statistic, not necessarily an exclusive pair rate.
- 300 exact parity checks verify that all proper categorical marginals, hence all lower-order responses, are unchanged. Four exact categorical recovery cases reconstruct the complete parity table from efficiency-corrected top responses.
- Three numerical design-rank checks match the support counts: 4 bins on one meridian require 10 full-polynomial settings; 6 bins in two sectors of 3 require 12 versus 21 for dense support; 6 bins in three sectors of 2 require 9 versus 21. The corresponding general rank proofs are in the report.
- An exact example confirms that binary-only affine access can confound an off-diagonal association change with a singleton nuisance change.
- Centered two-point rate fluctuations obey the stated log-mixture bias bound; their bias approaches the quadratic bound for small fluctuations.

## Attenuation comparison

For two bins with a_1=a_2=A/2, K_12=k and no loops, compare the conservative rule h=min(1,4/A) with the local asymptotic variance optimum, allowing optimal allocation among the three masks. Numerical search is one-dimensional and deterministic.

| A | k | Conservative h | Local optimum h | Variance ratio at conservative h / optimum |
|---:|---:|---:|---:|---:|
| 4 | 0.5 | 1 | 1 | 1.000 |
| 20 | 1 | 0.2 | 0.24852 | 1.090 |
| 80 | 1 | 0.05 | 0.05966 | 1.062 |

These examples support the practical quality of the attenuation rule in those models. The theorem's general near-optimality claim is only the fourth-power background scaling, not a universal 9% constant.

The uniform finite bound is deliberately conservative. For absolute entry error 0.1 and simultaneous confidence 95%, it gives 705,749, 441,092,575, and 112,919,699,141 windows **per mask** in these three examples. Those figures are sufficient budgets, not estimated optimal requirements. They make clear that eliminating exponentially rare empties does not make weak association cheap. The report gives tighter observation-dependent binomial intervals and the option of shortening complete-event windows.

## Synthetic finite-window experiment

At A=20, k=1, h=0.2, draw binary empty counts for 2,000,000 independent windows per mask, and repeat the acquisition 5,000 times. Empty probabilities are approximately 0.13534, 0.13534, 0.01984. The estimator uses only those three empty counts.

- Mean reconstructed k: 1.00111.
- Standard deviation: 0.06850.
- Root mean square error: 0.06851.
- Conservative uniform 95% radius from theorem 1: 1.42685; all 5,000 replications lay within it. This explicitly illustrates conservatism, not evidence of a tight bound.
- One replication returned k̂=1.04294. The observation-dependent simultaneous Bernoulli-KL certificate gives the interval [0.71201, 1.37318]. This is a finite confidence interval, not an asymptotic normal interval.

The simulation samples binomial aggregates from the derived binary law. It does not simulate source-event timing or test the Poisson/independent-thinning assumptions against real data. The previous continuation separately simulated individual paired emissions and thinning.

## Same gain-invariant odds, different κ₂

For p_s=[[0.8s,0.2s],[0.2,0.8]]/(1+s), every table has odds ratio 16, while its endpoint-restricted κ₂ is mutual information:

| Row gain s | Odds ratio | κ₂, nats |
|---:|---:|---:|
| 1 | 16 | 0.192745 |
| 0.1 | 16 | 0.066872 |
| 0.01 | 16 | 0.008126 |
| 0.001 | 16 | 0.000830 |

This is the finite, numerical counterpart of the exact limit in the report. It separates stable endpoint-gain contrasts from the externally defined κ hierarchy. The external report's general maximum-entropy hierarchy proof is relied on, not independently certified by these checks.
