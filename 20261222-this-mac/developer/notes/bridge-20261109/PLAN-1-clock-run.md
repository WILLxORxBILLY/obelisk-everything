# Plan for the part 1 run: a wave and a chain reaction through the same clock

Agent-written 2026-11-09 (CST), before the run. The run uses no real record and fits nothing. It is declared here so that nothing is chosen after the numbers are seen.

**Disclosure.** Before this plan was written, one record each at β = 20 and β = 6 (120 windows) and one chain-reaction record were run to check that the code works. Two things were changed after that look: the chain-reaction comparator's constants (the first set died within 14 moments, too short to count anything), and the clock reading now uses both species' records. The 12 unit tests in `py/test_clock_alias.py` also ran. No criterion below was set from those numbers.

## What is run

- **The wave:** the theory track's law as declared (`IntegratedField`, χ = 0.5, no load, θ = 0.9, R = 3, persuadability 1), at β = 20, 10, 6 and 4.
- **The chain reaction:** `BranchingRing` in `py/clock_alias.py`. Every lit cell is an independent cause: downstream neighbour 0.85, upstream 0.03, itself 0.08, any cell 0.02/24. No refractoriness. Mean offspring 0.98.
- **The clock, the same for both:** `GatedClock`, Poisson, moments per window = min(6, Poisson(κ × uptake)), κ = 0.25 and 1.0, no ticking without uptake.
- **Outside events:** each window has one with probability 0.03, at a random cell, amplitude 2.0.
- **Length:** 469 windows (the length of the weekly tables). 40 seeds per wave setting, 200 per chain-reaction setting.
- **Seeds:** field 1000 + k, events 5000 + k, clock 9000 + k.

## What is read, each three ways

By calendar window; by true moment; and through the clock, both the true clock and the clock read off the record (the longest lit arc in a window).

1. **Lull.** Refiring within 3 moments; refiring in the next window, against the base rate; firings the law forbids given the moments in the window.
2. **Synergy.** The contrast log(1−p₁₁) − log(1−p₁₀) − log(1−p₀₁) + log(1−p₀₀) of a cell's response to its two neighbours. Reported only where every class has at least 30 decisions.
3. **Fronts.** After each outside event, when each of the next 8 cells downstream first lights.

## What the theorems say should happen

- **A1.** Every window with no moments is empty.
- **A2.** Wave, true moments: the cell d steps downstream lights exactly d moments after the event, apart from noise. By calendar window several cells light in the same window. The distance is bracketed by the clock: moments before the onset window < d + 1 ≤ moments through it, always with the true clock.
- **A3.** The arc read never exceeds the true moments while one front runs at zero noise. Under noise it can; the share of windows read exactly is reported at each β.
- **A4.** Wave, true moments: no refiring within 3 moments, ever. By calendar window the refire rate can exceed the base rate; whether it does is set by how bursty the clock is. The lag-1 covariance of the ticks is reported beside it.
- **A5.** Wave, true clock: zero forbidden firings at every β. Chain reaction: more than zero.
- **A6.** Wave, true moments: the contrast is negative. By calendar window it is nearer zero. On windows read as a single moment it returns. Chain reaction: about zero every way.

Every setting is reported, including those where a reading fails.

## Note added after the first attempt (agent-written, 2026-11-09)

The first attempt stopped with an error in the first setting, before any result was written or seen: the code that finds a cell's true onset moment failed when the cell had fired earlier in the same window as the event. The lookup was fixed to search forward from the event's moment. Nothing else changed. The checksum file is of the plan above this note.

## Second run, declared 2026-11-09 about 14:26 CST: the same run on the theory track's law as it now stands

Agent-written, before the run. Billy ruled at about 14:22 that the theory session is the authority. Since the first run, the theory track gave persuadability its own law (LAW-AS-NETWORK §8, in the order of §8.6, his message of 14:13). The first run had persuadability 1 everywhere.

- **What changes:** the wave runs with the theory track's persuadability law, at its two displayed settings, slow (γ = λ = 0.05) and fast (γ = λ = 0.2), with π₀ = 0.3, α = 3, κ_π = 0.1 (`py/canon.py`).
- **What stays:** everything else: load 0, β = 20, 10, 6, 4, κ = 0.25 and 1.0, 469 windows, the same seeds, 40 per setting, the same readings and the same floor of 30 decisions. The chain reaction is not rerun; it has no persuadability.
- **What the theorems say:** A1, A2, A3, A5 and A7 do not depend on persuadability, so the same things should hold: no forbidden firing under the true clock; no refiring within 3 moments. A4's sign and A6's size are reported as they come out.
- **Seen beforehand:** `py/test_canon_sync.py` (6 tests) ran on short records of this law: fronts, forbidden firings and the encoder. No setting of this run was run.
- Output: `runs/part1-canon.json`. Every setting is reported.
