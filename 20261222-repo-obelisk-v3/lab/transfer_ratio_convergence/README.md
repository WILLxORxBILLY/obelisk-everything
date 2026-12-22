# Transfer Ratio Convergence

**Status:** `explore`.

## Summary

This suite examines window convergence and decision recovery for the complex transfer ratio operator.

## Key Findings

- Window 80 converges to and matches the resolved operator ratio; window 40 does not.
- Under $|w| \le 8$ and unit amplitude, a 16-read pilot does not resolve $|w| \approx 6.4$, keeping $N_{fe} / N_{ff} \approx 1$.
- Noisy decision thresholds misclassify approximately 50% of the time without extended observation.

See [`decision_recovery.md`](decision_recovery.md) and [`run.py`](run.py) for the complete experimental protocol and results.
