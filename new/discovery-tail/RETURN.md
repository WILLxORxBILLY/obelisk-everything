# When the eighth turn comes back

[Signed device](device.cpp) · [Exact projection](renewal.py) · [Quantile certificates](evidence/renewal.json) · [Output](evidence/renewal.log)

The frequency theorem fixes the rate. The [stronger kernel](KERNEL.md) also fixes the distribution of gaps in the stationary regime. The analysis below conditions on a trial having eight turns. Gap k means the next such trial is k trial indices later.

| Event | Stationary value |
|---|---:|
| Gap of one or two | 0 |
| Gap of three | 5.18359289 per million gaps |
| Mean gap | 130,752.0243 |
| Median gap | 90,631 |
| 95th percentile | 391,691 |
| 99th percentile | 602,123 |

The 759 event hands off to 599 and the 2936 event hands off to 195. No tight path in the recurrent class can produce consecutive eighths or even a gap of two. This concerns the stationary law. Isolated exceptional trials of a history-dependent controller may have zero limiting frequency.

Let H be the probability matrix for eight-turn handoffs and A the sum for other durations. Divide the [compiled integer counts](native/compiled.json) by 270. With stationary row π, define λ = π H 1 and α = π H / λ. The next-state law after seeing the event is α, with about 62.32% at 195 and 37.68% at 599. Thus

    P(gap = k) = α A^(k−1) H 1
    P(gap > k) = α A^k 1.

The finite recurrent chain reaches the marked transition with positive probability from every start. Iterating a uniform finite-block bound gives a vanishing survival probability and finite expected return. Since π(I−A) = λ α, summing survival probabilities gives mean 1/λ. This uses the stationary event-conditioned law. No independence of successive gaps is assumed.

The script computes the first twenty probabilities as exact rationals. For quantiles it encloses the powers of A by nonnegative integer matrices in units of 2⁻⁸⁰, rounding outwards at every product. Each quantile record stores k and the lower and upper survival numerators at k−1 and k. Both comparisons are strict enough to certify the discrete threshold.

## Physical cross-check

The [device run](evidence/device.log) verifies the archived paid controller against the new joint counts with freshly rebuilt bank and instrument tables. It exercises all 90 templates including cold, all 48 labelings and 4,320 signed objects. The 4,224 recurrent presentations each agree on every turn and exit cell. There are 2,304 warm eight-turn cases in this deliberately unweighted sweep. Their fraction in the test suite is not a stationary rate. Ignoring incoming signs breaks 17,417,744 answers.
