# What changed in the Pluto engine replay?

**Relationship content changed both modeled fields even when the event count and clock were held fixed.** The contextual and content-blind runs both conditioned on exactly 13 of 47 located passages, but gave different field intensities. Changing *only* an assertion into an attributed question also changed both intensities after an earlier observation; from a fresh symmetric prior it did not. These are properties of the stipulated observation operator. They are not measurements of agreement, Pluto’s status, or a uniquely correct representation of language.

## Equal clocks, different inputs

Maximum absolute difference across the 70 matched checkpoints, in the raw units of each observable, before display scaling. The two maxima in a row need not occur at the same checkpoint. Interior = pointwise density on 2,688 fixed probes; exterior = excitation on eight fixed cell effects. `D` is the engine’s dimensionless dynamism reading. The blind arm uses the same admitted observations, target and noise variance, but equal cell weights and zero phase. The no-drive arm evolves with no observations.

| Contextual versus… | Stipulated α | Interior density | Exterior activation | D |
|---|---:|---:|---:|---:|
| Content-blind | 0 | 72.8918 | 0.061981 | 0.007643 |
| No drive | 0 | 50.0176 | 0.071318 | 0.012526 |
| Content-blind | +1 | 40.7134 | 0.059777 | 0.005784 |
| No drive | +1 | 25.0922 | 0.068164 | 0.012172 |

The 34 passages not admitted break down into 13 repetitions/restorations, 10 with insufficient or baseline context, eight irrelevant to A, and three with open/mixed roles. Another 22 checkpoints have a represented date but no inspected semantic event. The [source ledger](data/README.md) distinguishes these from the *missing* comparable Trends series. Doubling revision counts on the same dates and removing the Google attention witnesses did not change the historical state. These manipulations were diagnostic fixtures, not additional observations.

## Same words, one changed role

The matched test uses the literal **“Pluto is the ninth planet”** from calibration `enwiki:9468956:L120` and the attributed question `wiki-468784369-reported-question` as provenance. It is a constructed intervention, **not** a historical transition. It holds the words, frozen routing (0.750 on lex-04, 0.250 on lex-08), timing, scalar target and variance fixed; it changes only the declared measurement phase (assertion 0; attributed question π/3).

- From the zero-mean circular prior, the phase-sensitive native return differed (α=0: 0.1882), but `R`, exterior activation and interior density agreed to the `1e−9` floor at both α. A changed complex return alone is not a changed intensity.
- From the checkpoint following `wiki-9872967-traditional-list` and one common propagation, role alone gave maximum differences of **4.4411 density / 0.004821 activation** at α=0, and **3.9261 / 0.003116** at α=+1. Blind relabeling changed neither field. A separate equal-loss `H_A` versus `H=0` fixture yielded differences of 12.8143 / 0.036191 at α=0, so endogenous evolution also matters.
- Omitting only `wiki-71593296-lead` at α=0 left the first 21 checkpoints identical. At the omitted observation the density and activation differed by 4.7763 and 0.026576; after the next propagation they still differed by 1.8795 and 0.016456. Dividing each nonzero vector by its own maximum, **for diagnosis only**, gave immediate differences of 0.07584 and 0.23802: this was not just uniform brightening. The time and source remained in the replay.

## What α does not tell us

Neither α is observed: α=0 (`p=0`) is the declared principal run and α=+1 (`p=q`) a separate equally stipulated sensitivity run for the same sentence. The principal finite basis has eight cell directions and 12 retained interior directions; its higher-resolution check keeps 24 interior directions and increases the basis and quadratures. Both read the same physical XYZ sites and cell identities. **Numerical sensitivity is visible, but its physical magnitude is not resolved.**

| Contextual trajectory comparison | Max Δ density | Max Δ activation |
|---|---:|---:|
| α=0 vs +1, principal discretization | 45.762 | 0.03677 |
| Coarse vs finer, α=0 | 50.184 | 0.07322 |
| Coarse vs finer, α=+1 | 46.243 | 0.07927 |
| α=0 vs +1, finer discretization | 47.122 | 0.01219 |

This is a two-resolution check, not convergence or identification of an empirical α. Not every reading distinguishes the references: under no drive their L2 difference was just `3.33e−16`. The `1e−9` floor is a numerical comparison threshold, not an empirical effect-size cutoff. The 2,688 display samples evaluate a reduced 20-dimensional state; they do not create 2,688 independent degrees of freedom.

## What was simulated and checked

`ObeliskSystem` installs `ApexReference` in both contextual arms, with `placement_source='learned'` and [the same byte-pinned fit](frozen-input-manifest.json). The eight geometric sites do not move. The model first gates each addressed cell on `Tr(R E_i)`, then conditions its predicted classical quadrature reading through the normalized sum of surviving native footprints. The update gain depends on the current covariance. The operator, categorical role phases, unit target, variance 0.08, capacity 2, prior excitation 0.5 and ordinal clock are application choices, not estimated observations. There are 61 propagations per arm. Same-time clauses do not add ticks; gaps greater than seven calendar days restart from the same declared prior. Neither an unobserved interval nor a rejected passage establishes physical rest.

Interior samples use `diag(Q R Q†)`, not `|Q mean|²`. Each frame stores both cell activation and a **separate** 3D Hilbert projection: two-cell coherence and population difference, each normalized by the entire state's excitation. L1 is a construction indicator, not proposition truth. In the α=0 contextual branch, L2 ranged 0.23263–0.32472, L3 0.92591–0.96745, and D 0.00814–0.02328. Here `L2=min(η/2,1)` and `D=L2·(1−L3)`; the implementation of L3 combines motion, purity, and connectivity. None of these readings is an attention or stance score.

All 420 states were checked against independent contractions of their saved moments and operators. Largest interior reconstruction error: `8.53e−14`; exterior: `2.78e−17`. Each driven arm passed the learned+apex construction audit; each off arm failed **only** for absent assimilation. A constructed dark exterior address blocked conditioning even though its overlapping native footprint carried intensity 0.06719. A deliberate zero state, not a missing observation, returned L2=0, L3=undefined, D=0. `reference=None`, an empty A, and declared rather than learned cells are separate negative controls. An independent process on this machine reproduced the configurations, six full branch records (including every checkpoint), and all 19 portable files byte-for-byte. This is a same-environment check, not a cross-platform bitwise guarantee.

## Reproduce offline

From the repository root, with the project Python environment (recorded: Python 3.12.16, NumPy 2.5.5, SciPy 1.18.1; `threadpoolctl` required):

```sh
.venv/bin/python -m lab.pluto_reference.frozen_input
.venv/bin/python -m unittest lab.pluto_reference.test_simulate lab.pluto_reference.test_field_probes lab.pluto_reference.test_frozen_input
.venv/bin/python -m lab.pluto_reference.simulate
.venv/bin/python -m lab.pluto_reference.simulate --withhold wiki-71593296-lead --out .arkenos/runs/pluto-rebuild/withheld-distribution
.venv/bin/python -m lab.pluto_reference.model_checks
```

The simulator prints the record directory. Repeating the same command verifies and republishes an existing completed result. Use `--record NEW_RECORD_ROOT --out NEW_DISTRIBUTION` for a genuinely fresh build. The checks deliberately refuse to overwrite a completed result; use `--out NEW_CHECK_DIRECTORY` for an independent repeat. For explicit pairing, supply `model_checks --run PRINCIPAL_RECORD --withheld-run WITHHELD_RECORD`. On this machine a fresh six-arm build took 4.02 seconds and 365,592,576 bytes maximum resident memory. The process requested one BLAS thread before import; Accelerate supplied no independent pool count. No simulation RNG or network call is used.

- [Portable model](model.json) · [loader and viewer contract](model_contract.md) · [simulator](simulate.py) · [acceptance checks](model_checks.py)
- Local record root: `.arkenos/runs/pluto-rebuild/engine/`. Each record contains `config.json`, `resources.json`, `metrics.json`, plus `BRANCH/{construction.json,operators.npz,states/,events.jsonl,audit.json}`. Checks write `all_states.json`, `matched_roles.json`, `continued_suffix.json`, `controls.json`, `refinement.json` and `single_withheld.json`. A clean checkout can regenerate them without any earlier run archive.
