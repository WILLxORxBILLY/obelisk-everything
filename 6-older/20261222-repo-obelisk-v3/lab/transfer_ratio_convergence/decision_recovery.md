# Oracle decision diagnostic

Cursor terminal 300880 records a successful run of `run_decision_limit.py` from 01:02:50 to 01:13:24 CST on November 24. It logged both alpha values, the output path and exit code 0. The [saved output](decision_results.json) contains both budgets. The counts below use the same records for both decision rules.

| Reads per four records | α | Likelihood mistakes | Intensity-threshold mistakes | Analytic likelihood error |
|---:|---:|---:|---:|---:|
| 8 | −2 | 128/320 | 138/320 | 36.48% |
| 8 | +2 | 135/320 | 133/320 | 37.57% |
| 96 | −2 | 2/96 | 6/96 | 2.92% |
| 96 | +2 | 3/96 | 4/96 | 3.71% |

The short run used one read per phase per record over 80 repeats. The 96-read run used 12 per phase over 24 repeats. Likelihood made fewer mistakes at both alphas in the larger budget. The small counts and aggregate output support a descriptive comparison. Oracle calibration supplies the resolved complex weight and signal model for free. In the [earlier allocation experiment](allocated_results.json), the 16-read pilot left estimated-weight classification errors at 42.5% and 46.25% for ratio allocation, versus 52.5% and 53.75% for equal allocation. That experiment did not recover reliable decisions under its 96-read budget.
