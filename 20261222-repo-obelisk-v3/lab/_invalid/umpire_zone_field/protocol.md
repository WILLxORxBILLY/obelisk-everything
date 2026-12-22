# Umpire Zone Field: a benchmark that actually uses the Obelisk geometry

Status: `explore`, **invalid as a test of Obelisk** (see [README](README.md)): the construction below does not properly invoke the model. It was built and run on 2024 (dev) and 2025 (one look); 2026 was never fetched or sealed.

**Why this exists.** The [oscillator benchmark](../oscillator_network_benchmark/README.md) failed its geometry claim. An audit also found that it barely used the geometry:
- the cone reached the model only as two normalized 12×12 matrices;
- the bridge never forecast anything;
- nothing read the interior field at a location;
- no rival geometry ran through the same pipeline;
- there was no real A.

This protocol is built so that each of those four gaps is closed, and so that a negative result would mean something.

## 1. Domain: each umpire's called strike zone

| Obelisk object | In this domain |
|---|---|
| **A** (fixed, external, `[R-001]`) | The rulebook strike zone. It is given by the rulebook and the batter's `sz_top` / `sz_bot`; nothing in the model selects or fits it. |
| Questions about A (`Y_A`) | "Will this pitch be called a strike?", asked before the call is seen. |
| Expressions, actors (`[R-002]`) | Each called pitch is an umpire's expression of A. |
| Interior `I` (ontology, falsifiable; `[R-018]`, `[R-023]`) | Pitch locations inside the rulebook zone. |
| Boundary `Γ` | The rulebook edge. |
| Exterior `E`, departure `d` (`[R-008]`) | Pitch locations outside the edge. Departure is the distance from the edge; zero departure means the umpire matches the rule there. |
| `L1` | 1 for regular-season called pitches. |
| `L2` | Activity `η`: how many calls an umpire's field has absorbed (`theory/measurement-candidates.md` §7). |
| `L3` | Departure readouts of the field: implied 50% crossing per edge and angle. |

**Why this domain over the alternatives.**
- A is real, and it lives in physical space.
- Every expression has a location.
- The data are public.
- There are strong documented baselines, and the cone has already failed here five times with weaker constructions (`lab/PRIOR_RUNS_LEDGER.md` §1; `obelisk-v2/lab/umpire_boundary/`):
  - the best smooth per-edge logistic reader;
  - the best flat "perimeter" Gaussian reader (Brier 0.146671 on 2014), which tied cone footprints.
- A cone win here would mean something.

Alternatives considered:
- **NOAA/DOE WFIP2 conical Doppler lidar:** a physically conical scan with strong dynamics. But A is weak, and data access needs a portal account. This is the fallback.
- **A synthetic field:** fails the "real A" requirement.

## 2. How each of the four gaps is closed

| Gap in the oscillator benchmark | Here |
|---|---|
| 1. The bridge never forecast | Between calls, each umpire's state propagates by `exp(−(γI + iH) Δτ)`, with `H = θ₁ L / median(L)` and `Δτ = ω · Δt` (`[R-032]`, `τ` per `[R-036]`). Each prediction reads the propagated state. There is **no learned map from state to outcome**, only 3 shared calibration scalars (§3.4). |
| 2. Nothing read the field at a location | Each pitch maps to a canon site through the rulebook chart (§3.1). The prediction is the interior field at that physical point, `x(q) = φ(q)ᵀ S⁺ a`. Outside pitches are read at their swap partner with the `√J` transport. |
| 3. No rival geometry through the same pipeline | The same abstract cells, chart, readout, propagation, observer and dev search budget run on the 45° cone, 30° cone, 60° cone, the volume-preserving cylinder twin, and the flat meridional triangle (§4). |
| 4. No real A, one cell per unit | A is the rulebook zone. About 120 cells per umpire at several scales absorb thousands of calls per umpire-season. |

## 3. Construction (per umpire)

### 3.1 Chart: from plate location to canon site
The chart is defined by A itself, the rulebook edge, and has two scalars fit on development data. All hosts and all geometric arms share it.

1. **Normalize by the rulebook zone.** Use ball radius 0.121 ft and plate half-width 0.708 ft:
   - `u = plate_x / (0.708 + 0.121)`
   - `v = (plate_z − (sz_top + sz_bot)/2) / ((sz_top − sz_bot)/2 + 0.121)`

   The rulebook edge is then the L∞ unit square.
2. **Polar coordinates around the zone center.**
   - `θ = atan2(v, u)` (unlabeled, polarity only; `[R-007]`)
   - `ρ = max(|u|, |v|)`
   - signed distance outside the edge: `δ = ρ − 1`
3. **Place the pitch.** Use a declared reading height `a*` and a scale `κ`:
   - **Outside (`δ ≥ 0`):** the exterior site `P = (1 − a* + κδ, θ, a*)`, with departure `κδ`, clipped to `≤ a*`.
   - **Inside (`δ < 0`):** the interior point `(1 − a*, θ, a* − κ|δ|)`. This is exactly `Φ` of the outside site at the same distance. Equidistant inside and outside pitches are therefore swap partners: the v2 "mirror" pairing, now running through the canon swap and a 3D interior.
4. **Read the field.**
   - Inside: `r = x(q)`.
   - Outside: `r = √((1 − h)/r_P) · x(Φ(P))`, the `L²` transport `U_Φ` (`theory/dynamics/smooth-profiles-and-paired-code-interface.md` §9).

Why this is not the `hand-tuned-domain-coords` dead end: the edge-to-`Γ` map is the definition of the reference A, not a guessed feature formula, and only `a*` and `κ` are fit. A learned-placement variant runs as a secondary arm (§5, `[R-027]`).

### 3.2 Cells
- **Profiles.** Native smooth profiles (`engine/coherent_bridge/smooth_profiles.py`), arranged in rings at several heights.
- **Layout.** `m ∝ D^α`, with the exponent `α` chosen on dev from {0, ½, 1, 3/2, 2} separately for each host.
- **Pre-registered parsimony check.** The cone's own gradient budget predicts `α = 1`, and the cylinder's predicts `α = 0` (`density-pyramid-cylinder-audit.md` §8, Result 10).
- **Size.** About 120 cells per umpire, the same count on every host. `d = 0` cells are silent (`[R-008]`).

### 3.3 State, propagation, observation
- **State.** A compact state `a ∈ C^m` on `supp(G)` for each umpire. It starts from a league prior state fit on the prior season.
- **Propagation.** Between consecutive calls, `a ← exp(−(γI + iH) Δτ) a`, with `Δτ = ω · (days since the previous call)` plus a fixed small per-pitch step.
- **Observation.** After each call `y ∈ {0, 1}` at site `q`, apply the repo's reciprocal observer with a calibrated point sensor (`hilbert-space-and-cell-configuration.md` §5):
  - the sensor is `F_q = φ(q)ᵀ S⁺`, with the `√J` transport for outside pitches;
  - the residual `ν` is one Newton step on the log-odds scale.
- **Pairing.** Every write goes through the cells' footprints, so the pairing `x = Q a` holds.

### 3.4 Readout (identical for every arm)
`p(strike) = σ(β₀ − β₁ δ + β₂ Re r)`. Three scalars, fit on dev:
- `β₁` is the league sharpness of the edge;
- `β₂` maps the field to a log-odds shift.

No arm gets a richer readout.

## 4. Rival geometries (same cells, chart, readout, propagation, observer, dev budget)

| Host | What it isolates |
|---|---|
| 45° cone (canon) | — |
| 30° and 60° cones | The angle. The abstract cells `(a, b, θ)` and the chart are the same, but profiles are built natively in each host's metric. |
| Volume-preserving cylinder twin | Only the metric. Profiles are carried by `(r, D, θ) ↦ (R r/D, D³/(3R²), θ)`, so `G` and every point reading are identical to the cone's, and only the stiffness, hence the dynamics, differs (`native-cell-profiles.md` N2). |
| Flat meridional triangle | The 3D taper (`DEAD_ENDS.md`, flat-sector ceiling). |

Each host fits its own `(γ, ω, θ₁, α, a*, κ, β)` on 2024 with the same number of evaluated configurations.

## 5. Baselines that must be beaten or matched
1. **Smooth per-edge logistic with per-umpire shifts:** the best reader in v2 `umpire_boundary`, extended to all four edges.
2. **Flat perimeter Gaussian feedback reader:** the best reader in v2 `geometry`.
3. **Per-tile Kalman random walk:** the same propagation and observation rule on location tiles, with no geometry.
4. **Matched-budget searched model:** the same parameter count and dev search budget as the cone arm, with diagonal frequencies plus gains on the same tiles and no cone.
5. **Gradient-boosted trees** on `plate_x`, `plate_z`, `sz_top`, `sz_bot`, count, and the umpire's recent call rate, refit monthly.
6. **Learned-placement cone (secondary).** Cell heights are learned instead of laid out by `α`, per `[R-027]`.

## 6. Data and splits
- **Source.** Baseball Savant pitch CSVs (public) joined to MLB Stats API game officials, reusing the v2 `prepare.py` logic. Only regular-season called balls and called strikes, with `plate_x`, `plate_z`, `sz_top`, `sz_bot`, the home-plate umpire and a timestamp.
- **Seasons.**

  | Season | Use |
  |---|---|
  | 2023 | League prior |
  | 2024 | Development: all tuning and every choice in §3–§4 |
  | 2025 | One look at the locked settings |
  | 2026 | **Sealed blind test.** No prior Obelisk run has touched this season. It is not downloaded until this protocol is sealed. |
- **Challenge system [verify before sealing].** If 2026 calls can be overturned by an automated challenge system, score the umpire's original call. Where the original call can't be recovered, drop challenged pitches and report how many.
- **Online protocol** (as in v2 `geometry`): each umpire starts from the league prior, the model predicts each call before seeing it, then updates.

## 7. Scoring and pre-registered decisions
**Metrics and inference.**
- Primary: mean Brier per umpire, umpires weighted equally. Secondary: log-loss.
- Paired bootstrap with 5,000 resamples of umpires and their games, 99% intervals, Bonferroni-adjusted across the primary family.
- Practical margin: 0.0001 Brier, as in the v2 protocols.

**Gate H0: is there dynamics to forecast?** On 2024, the cone arm with propagation (`θ₁` and `ω` free) must beat the same arm with `H = 0` (static field plus damping) by at least the margin. If it doesn't, geometry-through-dynamics is untestable in this domain. H1 is then reported as untestable, and only H3 and H5 stand.

**Primary family (scored on 2026):**
- **H1.** The 45° cone beats each rival host (30°, 60°, twin, flat) by at least 0.0001, with the interval excluding 0.
- **H2.** The cone is noninferior to the best baseline in §5 (upper bound below +0.0001). Superiority requires the interval to lie below 0.

**Secondary:**
- **H3.** Reading the field at the pitch's location beats reading the nearest cell's amplitude, within the same arm (count 2).
- **H4.** Parsimony: the dev-selected `α̂` is 1 on the cone and 0 on the cylinder.
- **H5.** `L3` semantics: the field's implied 50% crossing per edge, compared with the umpire's later fitted crossing (median absolute error, as in v2 `boundaries.csv`).

**Verdict.**

| Verdict | Condition |
|---|---|
| `PASS` | H0, H1 against all four rivals, and H2 noninferiority all hold. |
| `FAIL` | Any rival beats the cone with the interval excluding 0, or H2 noninferiority fails. |
| `MIXED` | H1 splits across rivals. |
| `NULL` | Anything else. |

## 8. What must be built (none of it exists yet)
1. `smooth_profiles`: slope-`k` cone hosts, the cylinder-twin transplant, a flat host, and point evaluation on each host.
2. The chart plus swap reading (`U_Φ`).
3. A point-sensor reciprocal observer with a logistic residual.
4. The 2023–2025 data pull. The 2026 pull only after sealing.
5. Ports of the two v2 readers, the per-tile Kalman model, the matched-budget search and the gradient-boosted trees.
6. A scorer with the paired bootstrap, and the 3D Hilbert replay (`[R-028]`).

**Rough compute.** About 120 cells and about 120k called pitches per season. Each update is `O(m²)`, so an arm runs over a season in seconds to minutes. The 2024 tuning grid dominates.

## 8b. Amendments before sealing (made while building; no 2024–2026 outcomes had been scored)
1. **Edge band.** Only pitches with `|δ| ≤ 0.4` are kept, about 4 inches horizontally from the edge. Calls far inside or outside are near-certain and would swamp the Brier score; v2 used the same band. Edge-band calls: 168,376 (2023), 166,936 (2024), 170,856 (2025). The figures are in `coverage.json`.
2. **League prior** (replaces the three-scalar readout in §3.4). Every arm gets the same league logistic: intercept and slope in `δ` for each zone face × batter side × count bucket (pitcher's count, even, hitter's count). That is 48 scalars, fit on the preceding season. Each arm then adds one per-umpire online log-odds term, so the arms differ only in that term.
3. **Generator.**
   - The field arm propagates by `exp(−(γ + λL + iθ₁L) Δτ)`.
   - The stiffness-weighted decay `λL` is added to the coherent `iθ₁L`. It is the most direct route by which the metric acts in this domain, and the twin, whose readings are identical by construction, could otherwise differ only through phase rotation.
   - The step is `Δτ = Δdays + c_pitch` per call.
   - Gate H0 compares the tuned arm against `λ = θ₁ = 0`.
4. **Cells.**
   - Four rings share radial setpoint `a*`, with departures `d_n = 0.4κ(n + 1)/4`. Each cell's swap partner therefore lands on the reading line at a different depth.
   - Ring counts follow `m_n ∝ D_b^α`, about 120 cells in total.
   - Widths, all scaled by a tunable `s_w`:
     - tangent `0.03 + 0.5d`;
     - inward floor `0.03 + 0.3d`;
     - azimuthal `0.8 ×` ring spacing.
   - Gram eigenvalues below `1e-7 ×` the maximum are cut.
5. **Observer.** `δa = η g_q (y − p) / (r + η‖g_q‖²)` with `g_q = S⁺φ(q)` (times `√J` outside): the adjoint of the calibrated point sensor.
6. **Tuning budget.** Seeded random search with 48 configurations per arm on 2024. Gradient boosting gets 8, because each configuration means 7 monthly refits.
7. **Gradient boosting.** It uses scikit-learn's `HistGradientBoostingClassifier`, because LightGBM needs a system OpenMP library. It is blocked until the repo's ml-pipeline hook is relaxed (`ML_PIPELINE_ENFORCE=0`).
8. **Bootstrap.** Umpire-level paired resampling, umpires weighted equally, 99% Bonferroni-adjusted over the 5 primary comparisons.

## 9. Known risks
- **This domain has been null before.** The construction here differs on all four counts, but it may still tie the flat perimeter reader.
- **Weak dynamics.** In v2 the best memory retention was 0.98 per call, so drift may be slow. H0 exists to catch this.
- **The twin isolates only the metric.** Its readings are identical to the cone's by construction, so the cone can beat it only through the dynamics. That is the point of H1's twin comparison, and also its limit.
- **The chart scalars `a*` and `κ`** could absorb geometry effects. Each host fits its own, at equal budget.
