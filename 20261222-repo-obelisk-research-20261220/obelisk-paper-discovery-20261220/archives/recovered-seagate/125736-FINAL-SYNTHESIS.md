# Obelisk envelope assault r2 — final synthesis

Coordinator: Hermes, #obelisk-theory. Assembled 2026-10-19 from the verified artifacts of all 12 worker
sessions. **Proposal only.** Nothing here changes `A_[Will fixes]`, the cone, the readings, the theory
carriers or the repository. Will rules; this recommends.

Run directory: `~/.hermes/research-runs/obelisk-envelope-assault-20261019-r2/`. The stopped Codex-CLI
dispatch (`../obelisk-envelope-assault-20261019/`) is preserved as partial, interrupted evidence.

## 1. Recommended architecture

**Keep the hard-max shadow as the worked envelope and the only source of `g` and L3. If a second object
is wanted, add one opt-in, separately labelled density comparison that answers a different question
(where expression mass concentrates), never a better estimate of the same boundary.** (W3-2 §1; endorsed
by the refuter, W3-1 §1; supported by the breakthrough result, W3-3 §2.)

- **Boundary.** Unchanged: `R(θ,h) = max(c(h), max_e pull_e)`; `g = ∫∫ ½(R²−c²) dθ dh`. The shadow is a
  union of the individual hulls `conv(C ∪ {e})`, not the convex hull of the configuration (W3-1 §4,
  W3-3 §1). The display must not integrate a padded export mesh.
- **Comparison object (optional).** W2-1's radialized Gaussian level set in the same xyz embedding:
  equal weights, level `0.25·max_i p(X_i)`, radial domain `[c(h), 1]`, cone returned for an empty list
  (W3-1 found the current code returns the whole cylinder there), bandwidth frozen at
  `b = 0.244488675` across endpoints, never refit per window, never weighted by L2. Its volume is shown as
  `g_D`, never as `g` or L3.
- **Tail.** The shadow already has finite support (`R ≤ 1`). The density comparison is clipped to the unit
  cylinder; that clip and its relative level are not probability coverage. The fixed Gaussian scaffold
  stays a legacy comparison preset (`compact` as declared). A Hann default is not recommended: smoothness
  is not tail evidence, and W3-1 showed the proposed Hann width fails to contain the cone at σ = 0.5.
- **Normalization.** Keep `G0 = 0.1·π/3` and the viewer's `dg = g_start − g_end`. Any dimensionless ratio
  uses one frozen unit (π/3, or one frozen candidate volume with `G0` co-scaled). Never use a per-window
  Gaussian denominator: that can reverse signs (W2-3).
- **Untouched.** A, the cone and its pairing/opposition, the interior residual, L1, supplied L2, the
  reading statuses (measured zero / missing / Unsigned / Inoperative), and the open trace question.

## 2. Bounded alternatives (at most three)

| Option | What must be rebuilt |
|---|---|
| **A — recommended:** hard max + one opt-in density comparison | Nothing in placement, opposition, L3 or L2. Add a separate mesh/statistic, frozen bandwidth/level/domain, the empty-list contract, provenance and completeness flags. |
| B — hard max + the existing fixed Gaussian only | Lowest cost: clarify that the lab's `cut` and `compact` volumes cover different height domains (`[e,1]` vs `[0,1]`). Gives no configuration-responsive answer. |
| C — make a density or bell boundary the measured envelope | New `g` and calibration; containment and dominance are lost; a bell-relative zero breaks opposition and the zero-departure ⇒ zero-interior-residual result (W2-3: one expression suffices). Not a semantics-preserving smoothing. |

## 3. Falsifiable prediction

**P1 (W3-2; conjecture, application-bound).** In the viewer's seeded Corners series, where expressions
only arrive and existing ones never move, at least one adjacent window pair decreases the density-
comparison volume by more than 0.002 cone volumes while the shadow volume does not decrease. Protocol
(bandwidth, level, selection rule, two refinements, a 5× drift margin) was written to `PREDICTION.md`
(05:39, hash recorded) before the replay (05:43).

**Outcome: passed.** Corners 15→16: forward shadow change +0.000067102, density change −0.146673161,
refinement drift 0.000072. Rerunning the original JavaScript generator and shadow engine on the native
grid gives shadow +0.000060977 vs density −0.133404312. Under the viewer's sign convention, substituting
the density object would flip the sign of the endpoint reading. This is a deterministic synthetic series,
not natural data.
**Next check on data the project already has:** apply the same frozen protocol to the application
scenarios (church, Florence) wherever a window adds contents without moving existing ones. The prediction
fails for that application if no such window shows the disagreement.

## 4. Refuter rerun evidence (W3-1)

- All **six** builder scripts were rerun in copies under `W3/1/code/rerun-W2-n/`, never inside `inputs/`.
  The script hashes are identical to the builders' originals. Results: W2-1 424/424 numeric leaves exact
  (both scripts), W2-2 41/41, W2-3 42/42, W2-5 37/37 (live NOAA happened to match), W2-4 6/6 and W2-6
  6/6 mapped values plus 53/53 sweep values. Raw output schemas differ for W2-4 and W2-6, so only mapped
  equality is claimed (`W3/1/rerun-results.json`).
- **What the refuter broke** (reproducibility is not validity):
  1. W2-4's step "any unseen positive-departure expression strictly enlarges the shadow" is false: a
     hidden point can sit inside an observed pull and add exactly zero. Repair: unseen departures must be
     free to exceed the observed maximum. The **wrong-sign result survives** on distinct rays, now with
     the exact closed form `g_single = [√(ρ²−z²) − z·acos(z/ρ)]/3`. Observed Δg is +0.0211605; complete
     Δg is −0.0657354; the viewer reads L3 −0.199 vs +0.556.
  2. W2-4's proposed reading-adapter "repair" contradicts the State Law. CURRENT-POSITION lines 142–144
     and 183 require a known positive L2 and flag L1 = 1 with L2 = 0 as contradictory, and `reading.js`
     follows that. **Do not ship it.**
  3. W2-2's `numbers.json` formula string has the chart weight wrong (`a²…dR`; correct is
     `a·tan(R/a)·sec²(R/a) dR dθ`). Its code and report are right.
  4. W2-1's density code returns the full cylinder (`g` = 2.094) for an empty list. Its quoted 4.7e−12
     crossing residual belongs to the interpolant (direct evaluation gives −3.2e−9). Its counterfactual L3
     signs use end − start, the opposite of the viewer.
  5. W2-6's count-to-radius field has a vanishing refinement limit, `V_B ≤ (2πM/B)(a+a²)/6 → 0`.
     Executed: 0.0865 at B = 32, 0.000141 at B = 131,072.
  6. Smooth maxima (LSE, p-norm) cannot keep the exact cone pin, and convexifying the configuration
     changes the boundary (executed separator: 0.672 vs 0.514).
- **Weakest link:** W2-6's sector-count mapping. **Most likely true:** the finite-information wrong-sign
  theorem.

## 5. Breakthrough outcome (W3-3, target (a): dominance bound)

**A clean negative plus a positive certificate, with complete proofs.**
- **Theorem.** For W2-1's cone-pinned, radially completed Gaussian level set, take any n ≥ 2 and any T.
  There are distinct-ray configurations in which every expression accounts for exactly 1/n of the shadow
  gap on deletion, and `g_shadow/g_density > T`. Construction: z = ½, ρ = ½·sec(π/2n), θ_i = 2πi/n
  (disjoint lobes). So **a large shadow/density disagreement cannot diagnose a single-expression
  artifact.**
- **Reverse also fails.** Even at fixed b, no finite K satisfies `g_D ≤ K·g_S` (δ^{3/2} collapse of
  `g_S`).
- **Positive tools.**
  - Exact singleton gap `v_e = [√(ρ²−z²) − z·φ_e]/3`.
  - The density bound `g_D ≤ (π a_n²/2) Σ (ρ_e² − a_n²)^{-1/2}`, with `a_n = b√(2 log(n/α))`.
  - A deletion certificate `q_e ≥ 1 − Σ_{j≠e} v_j / v_e`.
  - A small-bandwidth asymptotic `g_D = π a²(ρ²−z²)/(2ρ) + 2πa³/3 + O(a⁴)`.
- **Readout corollary.** For identical endpoints (h = .9, f .95 → .05), shadow L3 is 0.98607; density at
  frozen b = .01 gives 0.00361.
- **Model consequence (proposal).** To ask whether one expression controls the geometry, use shadow
  deletion fractions (certificate (2)), not density disagreement.
- **Open.** Which justified bandwidth-and-state restriction would make a density comparison informative
  beyond deletion.

Coordinator spot-checks (hand arithmetic):
- Four poles at h = .5, f = .2: lobe half-width 33.6° < 45°, so g = 4 × 0.012940 = 0.051760.
- Singleton at h = .9: f = .95 gives 0.26772; f = .05 gives 0.00801.
- The distinct-ray construction's lobe widths are π/2n, disjoint.

## 6. Coordinator review record and corrections

- W1: A and B completed; C was **interrupted at its 03:50:05 cap**. Its saved files were accepted on the
  main head's artifact review (`W1/C/PARENT-REVIEW.md`), with two qualifications carried forward: the
  unbounded SOC vs the unit solid, and the Wasserstein domain.
- W2: all six completed naturally. I reran every script; outputs were identical. Review in
  `gates/W2-review.json`.
- **Correction to my own W2 review:** I passed W2-2 and W2-4 without catching items 1–3 in §4. In
  particular I mislabelled W2-4's reading-adapter claim as "an implementation finding". It contradicts the
  carrier. The refuter caught all three, and I verified item 2 against CURRENT-POSITION lines 142–144 and
  183.
- W3: all three completed naturally before the cap (06:00:40, 05:55:09, 05:56:29), with no active leases.
  I reran their own computations in scratch: all seven scripts exit 0, and every numeric leaf of the regenerated results is identical (W3-1: 160 + 188 + 14; W3-2: 60 + 19 + 355, including the full P1 replay; W3-3: 713). Gate W3 PASS (`gates/W3-review.json`, `gates/W3-gate.json`).

## 7. Source and assumption limits

- All configurations are synthetic (seeded fixtures, the Corners series). There is no natural-data
  calibration, and no iid sampling model, so imported minimax rates are comparisons only.
- Quadratures are not certified error enclosures. The W3-3 and W3-1 theorems rest on analytic proofs;
  their numbers are checks.
- Read-depth flags kept as-is:
  - W1-A: Marron–Ruppert abstract only.
  - W1-B: Hawking abstract only.
  - W2-5: 9 of 22 sources body-unread, including Kemeny–Snell and Edelman.
  - W3-1: Brunel's rate passage not recovered, so the inherited rate claims are unverified there.
  - W3-3: imports no external theorem.
- W1-C's 25 sources are 12 external works plus 13 local carriers.
- **Not settled:** whether trace shapes the state space or only the next configuration (TC-016 stays
  open); whether any application record is complete; a principled natural tail beyond radius 1; the
  general drawing rule and L3 normalization (theory-level, open); whether expression multiplicity carries
  meaning.

## 8. Draft record skeletons (from W3-2; IDs unassigned, nothing filed)

- **TC-[unassigned] — worked-envelope application contract.**
  - *Claim:* retain the hard shadow for measurement; expose density concentration only as a separate
    comparison with declared domain, tail, units, numerical scheme and completeness.
  - *Level:* application contract, not a core axiom.
  - *Falsified if:* a compatible implementation changes official g/L3 when only comparison settings
    change, or substitutes density for required reach.
  - *Does not settle:* the empirically right boundary, completeness, trace, L3 calibration, tails.
- **C-[unassigned] — P1 Corners disagreement**, as in §3, with the observed outcome attached.
- **Candidate conjecture for Will (from W3-3):** "Shadow/density volume ratio is not a dominance
  diagnostic; deletion fraction with certificate (2) is." This is proved in W3-3 under the stated full-
  domain hypotheses, with no Lean build and no claim-map entry, so it is not `proved` in the register's
  sense.

## Artifacts

- Final reports:
  - `W3/1/REPORT.md` and `W3/1/verdict.md`
  - `W3/2/REPORT.md`, `W3/2/PREDICTION.md` and `W3/2/verdict.md`
  - `W3/3/REPORT.md` and `W3/3/verdict.md`
- Builders: `W2/1..6/RESULT.md`, with `code/` and `numbers.json`.
- Scouts: `W1/A..C/report.md`.
- Gates and reviews: `gates/W*-review.json`, `gates/W*-gate.json`, `gates/rerun-*.json`,
  `gates/W*-handoff.md`.
- Desktop sessions (profile `deep-research`), opened with `hermes://open/<id>`:
  - **W1:** `20261019_032005_8382ca`, `20261019_032005_1b5127`, `20261019_032005_a74854` (interrupted)
  - **W2:** `20261019_045442_7ad494`, `20261019_045443_3b4779`, `20261019_045443_60759e`,
    `20261019_045443_343fc2`, `20261019_045443_43e9a5`, `20261019_045443_0c7bda`
  - **W3:** `20261019_053737_195e8e`, `20261019_053737_a187bf`, `20261019_053737_4a0574`
