# Seam selection and phase retention at equal readout cost

This first experiment uses the fixed eight-cell Apex chart and two equiprobable coherent preparations `(u ± i v)/√2`. Here `u` comes from native cell 0 and `v` is the orthogonalized real direction from native cell 4. The apex reference is −2. The fixture has zero classical covariance. Each passive tap still disturbs the retained coherent mean.

## Acquisition and next prediction

1. Take a passive homodyne read along `v` at phase π/4. Take a second read along `v` at one of 0, π/4 or π/2. Retained power is 1/2 for both taps. Threshold each observation at zero.
2. Evolve the actual retained state for 0.2 under the installed Apex generator. Score the binary sign of a third read along `v` at phase zero, also with retained power 1/2. Lock the prediction before drawing the probe outcome.
3. Both arms use the same preparations, Gaussian innovations, ports, tap count, retained power, wait and probe. For the same preparation, changing the second homodyne reference phase leaves the taps' state contraction and extraction unchanged on this fixture. Check the extraction and actual read counts. Each arm receives two acquisition reads and one scoring probe. Construction telemetry and simulator state queries are diagnostics outside the policy inputs.

## Frozen policy and controls

Use the engine-generated population law of the three thresholded reads as exact scenario calibration. Policy selection sees this calibration and never sees the test draws. Calibration is shared and unpriced, so this compares decision rules on a known fixture. Estimating the law from physical records has a separate cost.

At each candidate setting, propose dropping the first read from the final conditional predictor. Apply the existing `context_cut` guard at 0.001 bits of forward KL on the calibrated observation law. Keep both observations if the cut is refused. Select the setting with the smallest calibrated expected next-bit log loss after the guard. Break ties by smaller phase. The fixed rival uses phase π/4 with the same guard.

On each acquired record, score the guarded and full-history predictors. Also score a forced recent-read-only control on the same record to measure the effect of dropping context when the guard refuses. The snapshot-only comparator averages over the two preparations because their pre-wait cell-probability configurations agree. This comparator receives the same two taps and probe. It discards their earlier outcomes when forming its prediction. Its comparison is a test of configuration sufficiency. The signed preparations and native state forecast generate the test outcomes; neither is supplied to the guarded or full-history predictor.

The development check compares the actual next-read forecast after a complete-state checkpoint and reload against uninterrupted evolution and against the calibration. The guard acts on the classical observation context. It does not enact quantum-state compression.

## Scoring and adoption

Use 4,096 held-out simulated episodes, a frozen seed and common Gaussian draws across arms. Report paired differences in next-bit log loss and normal 95% Monte Carlo intervals. Negative favors the selected policy or retained history. Report separately the guard's additional loss versus full history. This is simulation on one predeclared finite chart.

Consider the selector for optional engine adoption only if the selected guarded policy beats the fixed guarded comparator at equal cost, with the paired interval wholly below zero. Require the guard-vs-full-history interval's upper endpoint to stay at or below 0.001 bits for this fixture. Keep the phase-retention reasoning separate. The snapshot failure is supported if full history beats snapshot-only with the paired interval wholly below zero and the native checkpoint reproduces the next-read forecast. A tie or inconclusive interval leaves the policy in the lab. Claim scope stays at the declared chart, and broader adoption needs independent configurations.
