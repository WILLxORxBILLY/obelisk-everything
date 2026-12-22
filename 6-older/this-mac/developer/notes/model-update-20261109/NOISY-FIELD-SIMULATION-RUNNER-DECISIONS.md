# Runner decisions for the noisy field run, written before the run

Agent-written 2026-11-09, 12:05 CST. The plan (`NOISY-FIELD-SIMULATION-PLAN.md`, sha256 144fad16…) is unchanged. These are the points where the plan is silent and the runner (`py/noise_sim.py`) had to choose.

They came from an independent review of the runner against the plan (Opus 5.5, medium effort). It found no blocking bug. All of them are fixed here before any declared run.

## The three rules the plan did not state

1. **A4, when the trigger adds nothing.**
   - p_attr is undefined when Σ(all − all of twin) ≤ 0: the trigger run has no more activity than its twin, so "what the trigger adds" has no meaning.
   - An undefined value counts against A4.
   - Reported beside it:
     - the plan's formula read literally (undefined only at exactly 0);
     - the denominators;
     - how many bootstrap resamples had a denominator ≤ 0.
   - This rule cannot produce a spurious pass, only a spurious fail. The reported numbers show whether it decided anything.
   - The smoke test at the undeclared β = 7 already hit such a case: C3's twin out-fired its trigger run.
2. **Undefined bootstrap values count against the criterion.** In A4 that is the case above; in B3, a resample with no full turn. Their counts are reported.
3. **B3's fitted chain.**
   - The primary ρ_fit weights states by their occupancy in the pooled record, so that C_fit(0) = C_obs(0) and only the dynamics differ.
   - ρ_fit under the fitted chain's stationary law is reported beside it.
   - On the smoke runs the two differ by about 10%, while ρ_obs is about 30 times larger.

## Smaller points

- **Totals.** M and K totals are recorded separately for both windows, as §2 asks.
- **B2's target.** The −11° target is the plan's own derived −11.3°.
- **A5.** It pools the C1 trigger runs, pairing M at moment s with K at s + lag, for s from 10 to 300 − lag, within runs.
- **Rare case.** A state seen only at moment 300 gets a uniform row in the fitted chain.
- **Uninformative number.** B4's entropy production is infinite whenever any transition is one-way. The detailed-balance violation and the count of one-way transitions carry B4.
- **Result names.** Every criterion's flag is named `pass`.
- **The reference.** If the zero-noise histories were missing, the runner would say so; they are present.
- **Before the run.** The 66 tests are run by hand, and the runner checks the plan's sha256 itself.

## Disclosure

The smoke tests also computed the zero-noise reference from the 11:13 run's saved histories. It is deterministic and carries no criterion. In it:
- C3 turns at −1.00 cells per moment;
- its quadrant coding reads −11.3°;
- it keeps 0.9997 of the lean through one turn, against 0.020 for the fitted chain.
