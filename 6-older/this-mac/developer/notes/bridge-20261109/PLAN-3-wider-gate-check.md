# Plan for the wider gate check: the product form across noise and load, with moments ticking only on uptake

Agent-written 2026-11-09 about 16:05 CST, before the run. No data; nothing fitted.

**Why.** At 15:56 Billy ordered the theory session to make the product ("and") excitation the law's default. `PROOFS-FOR-THEORY.md` T4 tested it at one noise level and one load, the theory track's own check, and said so. His standard is that a claim is proved; a claim adopted as the default should not rest on one setting. This run widens it. The theory session is verifying T4 on the original settings itself; this does not repeat that.

**Seen before this plan.** `runs/gate-check.json` (β = 20, load 0.3, seeds 3000 to 3199) and the tests of `py/test_for_theory.py`. No run at any other noise level or load, and none on these seeds.

## What is run

- **Arms:** no gate (persuadability 1); the additive excitation, slow and fast closing; the product excitation, slow and fast closing. Constants as in `py/canon.py`; close first, then open.
- **Settings:** β = 20, 10, 6 and 4; load 0 and 0.3; χ = 0.5.
- **Moments of uptake (T9).** The trigger (2.0 at cell 0) is delivered at the first moment. A run ends at its first moment with no cell lit, or at 300 moments. No moment is stepped on a dark ring.
- **Seeds:** 7000 to 7099, fresh, 100 per arm and setting.
- **Measures per run**, with the theory track's own `lineage` function: stray movement firings (movement firings not in the trigger's lineage); the lineage's survival in moments; the run's length in moments.
- **Intervals:** 2,000 bootstrap resamples, percentile 95%, generator seeded 20261113.

## Declared expectations

- **W1.** At β = 20 and load 0.3 the product form has fewer stray firings and longer survival than the additive form at the same closing rate, as in the first gate check.
- **W2.** At every β and both loads, the product form has no more stray firings than the additive form at the same closing rate (the interval of the difference does not lie above 0).
- **W3.** At β = 20 and 10, at both loads, the product form's survival is no shorter than the additive form's at the same rate (the interval does not lie below 0).
- **W4.** At β = 6 and 4: survival reported, no expectation. Noise there is of the size of the product form's margins, and I do not know which way it goes.
- **W5.** With no load, the additive form's stray firings are already few at β = 20 (T2: a stray firing between cells at baseline is not passed on below load 0.2), so the product form's gain there is expected to be small.

Every arm and setting is reported, pass or fail. Output: `runs/wider-gate-check.json`.
