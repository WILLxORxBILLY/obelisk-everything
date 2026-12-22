# Plan for the gate check: the theory track's own persistence check, run on the law and on two alternatives

Agent-written 2026-11-09 about 14:50 CST, before the run. No data; nothing fitted.

**Why.** On the theory track's own code, one stray firing on a fully rested ring under load 0.3 is passed on at zero noise and starts a wave, at both closing rates (`py/for_theory.py`; shown before this plan was written). The stray cell reads its own deposit, and that opens its gate from 0.30 to 0.48. The theory track's check `check_pi_persistence_2.py` gave as its reason for expecting suppression that such a gate "rests near pi0" with "g about 0.3". This run tests two alternatives on that same check.

**Seen before this plan.** Zero-noise runs only: the stray-firing test above; and one triggered run per arm, in which every arm's front lasted 300 moments and the gate 12 cells behind the front averaged 0.85 / 0.62 (the law, slow / fast), the same for the smaller alternative, and 0.51 / 0.21 for the product alternative. No noisy run of any arm has been run here.

## What is run

Exactly the theory track's check: β = 20, χ = 0.5, load 0.3, trigger 2.0 at cell 0 at moment 10, 300 moments, seeds 3000 to 3199, its own `lineage` and `quiet` functions imported unchanged. Intervals: 2,000 bootstrap resamples, percentile 95%, generator seeded 20261112.

| Arm | Gate's excitation E |
|---|---|
| A | none: persuadability fixed at 1 |
| law-slow, law-fast | the law, §8.6: lit neighbours + κ_π·(newly read) + outside event |
| product-slow, product-fast | (lit neighbours + outside event) × (1 + κ_π·(newly read)) |
| noself-slow, noself-fast | the law's, less the cell's own deposit of that moment |

Everything else is the law's: π₀ = 0.3, α = 3, κ_π = 0.1, γ = λ = 0.05 (slow) or 0.2 (fast), close first, then open.

## Declared expectations

- **X1, controls.** Arm A and the two law arms reproduce the theory track's means: off-lineage firings 163.615, 159 and 127; survival (RMST) 123.19, 137 and 157.
- **X2, product-fast suppresses.** Off-lineage firings below A's, interval of the difference below 0, and below law-fast's. Reason: a stray firing passes when the sender's gate is at least about 0.42; this arm's resting gate behind the wave is 0.21.
- **X3, product-fast keeps the trigger's front.** RMST above A's, interval above 0. Reason: its front link is as open as the law's (0.97), and the cascades that cut fronts short should be fewer.
- **X4, product-slow.** Off-lineage firings below A's, interval below 0, but by less than product-fast. Reason: its resting gate behind the wave is 0.51, above 0.42, so the wake still passes stray firings; cells the wave has not reached, or left long ago, do not.
- **X5, noself.** Neither rate clearly below A. Reason: its gate behind the wave is the law's, 0.85 and 0.62.
- **X6.** RMST for product-slow and both noself arms: reported, no expectation.

Every arm is reported, pass or fail. Output: `runs/gate-check.json`.
