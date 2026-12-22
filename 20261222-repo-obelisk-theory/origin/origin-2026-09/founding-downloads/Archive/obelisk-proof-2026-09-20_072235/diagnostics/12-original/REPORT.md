# Continuous real-analysis certificate — report

## Result

A Lean 4 + Mathlib certificate was built and kernel-checked. Final verifier exit: **0**. The output in `VERIFIER_OUTPUT.txt` prints every exact elaborated theorem type and every theorem's axiom dependencies. None depends on `sorryAx`; dependencies are only Mathlib/Lean's standard `propext`, `Classical.choice`, and `Quot.sound`.

Canonical source: `Certificate.lean` (SHA-256 `fe76aa9376eb7c536d85ead61541c80e6ef71fdf3fbbcc280b1aa1a5759120f8`).

## Certified definitions and exact theorem statements

The primitive candidate definitions are:

```lean
noncomputable def gap (q0 k t : ℝ) : ℝ := q0 * Real.exp (-k * t)
noncomputable def requiredCost (c q : ℝ) : ℝ := c / q
```

The following are copied from the kernel elaborator's `#check` output (also in `VERIFIER_OUTPUT.txt`):

```text
@gap_pos : ∀ {q0 k : ℝ}, 0 < q0 → ∀ (t : ℝ), 0 < gap q0 k t

gap_hasDerivAt : ∀ (q0 k t : ℝ),
  HasDerivAt (gap q0 k) (-k * gap q0 k t) t

@gap_tendsto_zero : ∀ {q0 k : ℝ}, 0 < k →
  Tendsto (gap q0 k) atTop (𝓝 0)

requiredCost_gap_identity : ∀ (c q0 k t : ℝ), q0 ≠ 0 →
  requiredCost c (gap q0 k t) = c / q0 * Real.exp (k * t)

requiredCost_gap_hasDerivAt : ∀ (c q0 k t : ℝ), q0 ≠ 0 →
  HasDerivAt (fun s => requiredCost c (gap q0 k s))
    (k * requiredCost c (gap q0 k t)) t

gap_integrableOn_Ioi : ∀ (q0 a : ℝ) {k : ℝ}, 0 < k →
  IntegrableOn (gap q0 k) (Ioi a) volume

@exp_growth_not_integrableOn_Ioi : ∀ {k : ℝ}, 0 < k →
  ¬ IntegrableOn (fun t => Real.exp (k * t)) (Ioi 0) volume

@bayes_odds_identity : ∀ {p sensitivity falsePositive : ℝ},
  0 < p → p < 1 → 0 < sensitivity → 0 < falsePositive →
  have posterior := p * sensitivity /
    (p * sensitivity + (1 - p) * falsePositive);
  posterior / (1 - posterior) =
    p / (1 - p) * (sensitivity / falsePositive)

@odds_threshold_iff : ∀ {p τ : ℝ}, 0 ≤ p → p < 1 → 0 ≤ τ →
  (τ ≤ p / (1 - p) ↔ τ / (1 + τ) ≤ p)

@ae_subset_iff_all_inter_measure_le :
  ∀ {α : Type u_1} [MeasurableSpace α]
    (μ : Measure α) (s t : Set α),
  s ≤ᵐ[μ] t ↔ ∀ (u : Set α), μ (u ∩ s) ≤ μ (u ∩ t)
```

## Scope and assumption classification

- **Author-stated semantic direction:** the ideal is not attained at finite time; a shrinking residual gap represents progress; required energy density is per residual removed; Bayesian updating is only a candidate account. These statements motivate the chosen objects but are not treated as empirical facts.
- **Editor-added mathematical realization:** exponential gap `q0 exp(-k t)`, inverse-gap cost `c/q`, Lebesgue integration over real right tails, and the binary Bayes parameterization. All conclusions follow from these explicit definitions and displayed hypotheses.
- **Mathematical library infrastructure:** real exponential, Fréchet derivative on `ℝ`, filters/tendence, Bochner integrability against Lebesgue volume, and arbitrary measures.
- **Empirical assumptions:** none are proved or silently added. No parameter is asserted calibrated to observations.

The positive-gap theorem quantifies over every finite `t : ℝ`; the limit theorem is only a filter limit at `+∞`, not equality with zero at a finite time. Derivative and inverse-gap power identities are pointwise. The integrability contrast is exact: exponential decay is integrable on every `(a,∞)`, while positive-rate exponential growth is not integrable on `(0,∞)`. The latter is the normalized last-mile inverse-gap example; multiplying it by a nonzero coefficient requires the usual nonzero-scalar transfer, which is not separately packaged here.

The measure/order equivalence has exact unrestricted set quantifiers: `s`, `t`, and every localization `u` are arbitrary sets; no set measurability or finite-measure condition is assumed. `s ≤ᵐ[μ] t` means residual inclusion modulo a `μ`-null exceptional set.

## Explicit nonvacuous witnesses

`Certificate.lean` checks these active instances:

- `q0 = 2`, `k = 3`: positive gap for every real time and convergence to zero.
- `c = 5`, `q0 = 2`, `k = 3`: the inverse-gap identity.
- `p = 1/2`, sensitivity `= 3/4`, false-positive rate `= 1/4`: posterior `= 3/4` and posterior odds `= 3`.
- Counting measure on `Fin 3`: `{0}` is included almost everywhere in `{0,1}`, and every localized intersection measure obeys the certified inequality.

## Trust, versions, and pins

- Lean: `4.34.0`, commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`, `arm64-apple-darwin24.6.0`, Release.
- Lean executable SHA-256: `1b370cfcbf44e80d1b004ab1b1ab9a4c73951f9f7c242140bcff9bc577576554`.
- Mathlib tag: `v4.34.0`; commit `5ed2965256430c3649e86755f9576b54eca72435`; Git tree `346a3a2f70557751b9ce76515b7cfdb7440163a3`.
- `lake-manifest.json` SHA-256: `8f67b2cf24143ac091cdb425e886c2164b2fc2d6fbccd6db9454b697f9541a67`.
- `lean-toolchain` SHA-256: `8733782dc070a99b312039cda424f601b80f3be6f6f512627da5ba25adc27632`.
- Every dependency's expected and actual Git commit is recorded in `HASHES_AND_VERSIONS.txt`; all matched.

## Verification and portable bootstrap

Fast verification with the provided read-only Lean toolchain and task-local Mathlib checkout:

```sh
cd /Users/founder/exports/obelisk-proof-2026-09-20_072235/workstreams/12-real-analysis-certificate
./verify.sh
```

Equivalent direct command:

```sh
export PATH=/Users/founder/exports/obelisk-proof-2026-09-20_072235/workstreams/07-formal/toolchain/lean-4.34.0-darwin_aarch64/bin:$PATH
cd mathlib4
lake env lean ../Certificate.lean
```

Task-local bootstrap, without changing elan, profiles, or global configuration:

```sh
cd /path/to/12-real-analysis-certificate
./bootstrap.sh
```

`bootstrap.sh` accepts `LEAN_HOME=/path/to/lean-4.34.0-darwin_aarch64`. If absent, it downloads the official macOS arm64 Lean 4.34.0 release locally, verifies the executable hash, checks out the pinned Mathlib commit, restores and enforces all manifest dependency pins via `pin_dependencies.py`, downloads the official Mathlib cache, builds the umbrella module, and runs `verify.sh`. It requires `git`, `curl`, `python3`, `shasum`, and `zstd`/`unzstd` for a fresh Lean download.

## Acquisition issue encountered

The first `lake update` advanced package checkouts to newer branch heads, so the first cache query found no matching objects. This was not treated as success. The release manifest was restored from Mathlib commit `5ed296...`, every package was checked out to its manifest revision, and the cache was fetched again; 8,906 objects were then obtained and `lake build Mathlib` completed successfully. The bootstrap script codifies that pin-restoration step.

## Limits / not certified

- No empirical calibration, observed causal law, semantic metric, or application-independent measurement rule.
- No claim that the exponential dynamics are author-mandated rather than a coherent candidate realization.
- No general nonlinear ODE solution, uniqueness theorem, or global existence theorem.
- No claim that an infinite marginal density alone implies infinite total work or arrival time; only the displayed exponential examples are integrated.
- No literal-joule interpretation of `requiredCost`.
- Binary Bayes algebra only; no receptivity distribution, adoption decision rule, or causal interpretation.
- The standard Mathlib/Lean classical and quotient axioms printed above remain in the dependency closure; there are no custom target axioms, `sorry`, `admit`, or `native_decide` shortcuts.
