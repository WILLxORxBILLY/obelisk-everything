---
title: Referee triage of MISSING_HISTORY_INVENTORY.md (items 1-10)
verdict: SUPERSEDED-AND-INTEGRATED
target: obelisk_v3_gpt_context.zip (MISSING_HISTORY_INVENTORY.md, context at 155f4f3); superseded by GPT §8 assessment and integrated on main
---

# Referee triage: superseded & integrated (`§8`)

> [!NOTE]
> **Superseded by GPT's full-repo assessment and integrated:** The items below were integrated per GPT's §8 order into [`order3-contextuality-holonomy.md`](../theory/dynamics/order3-contextuality-holonomy.md), [`DEAD_ENDS.md`](../theory/DEAD_ENDS.md), [`measurement-candidates.md`](../theory/measurement-candidates.md), [`complement-and-seams.md`](../theory/acquisition/complement-and-seams.md), [`PRIOR_RUNS_LEDGER.md`](../lab/PRIOR_RUNS_LEDGER.md), [`symmetry-and-geometry.md`](../theory/lenses/symmetry-and-geometry.md), [`quantum-4d-bridge.md`](../theory/lenses/quantum-4d-bridge.md), [`mediated-relations-and-reflection-memory.md`](../theory/dynamics/mediated-relations-and-reflection-memory.md), [`noisy-memory-contract.md`](../theory/dynamics/noisy-memory-contract.md), and the three new notes [`stationary-identifiability-and-loop-sign.md`](../theory/dynamics/stationary-identifiability-and-loop-sign.md), [`hysteresis-and-adaptation-tests.md`](../theory/dynamics/hysteresis-and-adaptation-tests.md), and [`diffusion-metrics-and-boundaries.md`](../theory/lenses/diffusion-metrics-and-boundaries.md).
>
> **Provenance-pending items (deferred until primary sources/fixtures are recovered):**
> - Lopsided 4-cell equilibrium enumeration (`11` vs. `7` resting states)
> - Exact band-table transition, input, and observation equations for the per-diagonal observer bound
> - Exact mask fixture and denominators for `17×` / `80×` / `8×` acquisition replacement figures (and `47×`/`289×` withdrawal context)
> - Axle-seam (`2N`) and staircase-skip cost claims
> - CFT interval metric / `D_2(ρ ‖ σ_m) ≤ R_m(ρ)` and investigator shear (`m > q - 1`, `d_ε ≥ c √log(1/ε)`) fragments
> - Historical Part C Codex/v2 speedup ratios (`PRIOR_RUNS_LEDGER.md` rows 43–52)

**Original draft verdict: REVISE.** Nothing in the inventory contradicts `canon/` or any ruling `[R-001]`–`[R-037]`. Roughly half of it is sound and worth folding, a third needs its source recovered first, and the rest is out of scope. Nothing was folded in this pass: this file only sorts. Item numbers follow Will's list, so his 8 is inventory 8 and 9 together, his 9 is inventory 10, and his 10 is inventory 11.

**What I checked myself** (stdlib Python, no NumPy in this environment):
- Item 6's example reproduces. `A = [[2.5, 0.02, -0.7], [0.02, 2.5, -0.7], [-0.7, -0.7, 2.5]]` is positive definite. The correlation coefficients of `A⁻¹` are 0.0764 (pair 12) and 0.2893 (pairs 13 and 23), all positive. `χ = -sgn(P12 P23 P31) = -1`. The inventory's "C" values are correlation coefficients, not raw covariances (the raw covariances are 0.0333 and 0.1316).
- Item 8's numbers reproduce. At fixed volume the cone of least lateral area has slope `1/√2` (35.2644°) and 0.97208× the 45° area. `H₂(1/3) = 0.91830` bits. The condition number of `(r, D) ↦ (κD, r/κ)` is `max(κ², κ⁻²)`.
- Hand proofs: the Lyapunov step in item 6, the `E[R] = cE[R]` step and the cocycle step in item 7, and the entropy identity's hypothesis in item 10.

**Not verified:**
- Every literature citation (Mayergoyz 1986, Hirono–Gupta–Khammash 2023, Müller–Ududec, Barnum–Hilgert). I know these names but did not look them up. Treat the citations as unchecked until they go through `check_references`.
- Anything marked HOLD below.

## Disposition table

| # | Verdict | Where it goes | Why |
|---|---|---|---|
| 1a | **FOLD** (conditional result) | `theory/dynamics/mediated-relations-and-reflection-memory.md`, new subsection after §1.8, with a pointer from `noisy-memory-contract.md` | Wiping-out and congruency give a slope-free test of whether the per-pair scalars `z_p` act as independent switches. This bears directly on `ConstitutiveMemorySystem`. See scope limits below. |
| 1b | **HOLD** | `inbox/` until the statement is recovered | The hidden-integrator result is for a stated class (mass-action reaction networks, as I recall it). Our moment ODE is not obviously in that class. The generic version is the internal-model principle. The "two copies, shared probe" protocol is useful but needs its exact hypotheses. |
| 2 | **FOLD** (lemma) | `noisy-memory-contract.md` §2 (equilibria) | Poincaré–Hopf: for a dissipative field with nondegenerate equilibria, `Σ sign det(−J) = +1`, so the equilibrium count is odd. That makes the unstable third equilibrium between two wells mandatory, whatever the constants. Hypotheses must be stated. **Do not import** the "11 vs 7 resting states" line: the lopsided 4-cell example is not in v3 and I cannot check it. |
| 3 | **HOLD** | `inbox/`, then sharpen `DEAD_ENDS.md` §3 item 6 | No definitions of "band table" or "surface row", and no proof or script. It is compatible with item 6 of the existing list ("~2 numbers per height band") but changes the count to "one per diagonal". Recover the proof and a check script first. |
| 4 | **FOLD** (corollary, short) | `DEAD_ENDS.md` row `45deg-non-advantage-without-dynamics`, as evidence | It is a restatement of what `FortyFive.lean` already proves (vertical arm = radial arm / m): `t_v − t_r = Δr(1/(m v_h) − 1/v_r)`. It shows 45° is an isotropy assumption about the instrument (equal speeds), not a consequence of the geometry. State it as conditional, because canon leaves propagation speed unspecified (`geometry.md` scope table, `[R-019]`). |
| 4b | **REJECT** | — | Ghost pairs `(2k−1)!!` is correct counting but belongs to a pulse-identity instrument that is not in v3. "Axle seam" uses a stale v1/v2 meaning of axle, which now has a canonical one (`geometry 5.2`). The staircase scaling duplicates `rotating-polarity-staircase.md`. |
| 5 | **FOLD** (one scope paragraph) | `theory/lenses/symmetry-and-geometry.md` next to the dual-norm lines (§3, "exact norm/dual-norm ball duality") | Cheap and prevents over-reading: the Lean result is geometric norm duality of the 45° section, not an operational reconstruction of state space (Müller–Ududec, Barnum–Hilgert), which needs declared states, effects and reversible transformations that v3 has not declared. |
| 5b | **REJECT** | — | The `(n−1)(n−2)/2` out-and-back count and the wall product law are orphans with no definitions and no source. |
| 6 | **FOLD** (verified) | `theory/dynamics/order3-contextuality-holonomy.md`: new identifiability section, plus one sentence in §3 "Experimental Mandate" | `χ` cannot be read from the signs of stationary correlations. The two-Langevin equivalence is exact: `AC + CA = 2I` and `C + C = 2Σ` both give `C = A⁻¹`. `tr(B³) = 6c₁₂c₂₃c₃₁` is the cubic observable. On a tree the signs gauge away. This is the strongest item, and it tightens the mandate. |
| 7a | **FOLD** (small) | `symmetry-and-geometry.md` §5, in the 1D pure-gauge bullet | The cocycle no-go is the pure-gauge no-go again, and both come from `turn_010`. Add that `Q(a) = U(a, 0)` makes any invertible chain composition flat, so no path memory. It agrees with Part 2 of `mediated-relations` (invertible `Q` needs no hidden coordinate). Also add: no `T_c`-invariant probability on `E` exists (`R =_d cR` forces `E[R] = 0`); only σ-finite `dR/R` does. |
| 7b | **HOLD** | `inbox/` | `KL(μ‖q_E) + E[ℓ] ≥ log 2` cannot be checked: `q_E`, `q_I`, `ℓ` are undefined here. The "any slope gives the same law for `log(R/D)`" claim supports the 45° ceiling row but also needs its definitions. |
| 8a | **FOLD** (verified) | `DEAD_ENDS.md` row `45deg-non-advantage-without-dynamics`, as evidence | 45° is optimal for swap conditioning (`κ = 1`) but not for fixed-volume interface area (35.264°, 0.972×). So any "45° advantage" claim depends on the declared criterion. `H₂(1/3)` is a one-line corollary of `vol C = π/3` against the unit cylinder, so add it as a remark only. |
| 8b | **FOLD** (one line) | `theory/lenses/quantum-4d-bridge.md`, Mapping A | The half-ball chart `(r, θ, D) ↦ (√(r²−D²)·e^{iθ}, D)` has Jacobian `r`, so it is volume-preserving. It maps `E` onto the half Bloch ball with `vol E = 2π/3`. `engine/checks_2031/check_geometric_dynamics.py` already checks the Jacobian, but no theory note states it. |
| 8c | **HOLD** | `inbox/` | The near-apex diffusion boundary taxonomy (Bures, BKM, maximal Petz, Poincaré, flat cylinder at `r = 1`). The radial metric forms are in `check_geometric_dynamics.py::metrics()`, but the Feller classification itself is not, and the source note `geometric-dynamics-investigation.md` is not in this repo, although `symmetry-and-geometry.md` §5 cites it. Write the classification up and check it, then fold it as a `lens`. Textbook parts are fine: `A + B log r`, `K₀(πr) sin(πh)`, and the Bloch matrix being non-PSD for `r > 1`. The last one agrees with canon `geometry 3.3` (cells need `r ≤ 1`). |
| 8d | **HOLD** | — | "No globally volume-preserving map sends cylinder to ball while intertwining swap with equatorial reflection." There is no proof here. |
| 9 | **REJECT** as theory; at most one errata line | `lab/PRIOR_RUNS_LEDGER.md`, only if the run has a row | v3 contains none of `47×`, `289×`, `17×`, `80×`, `8×`, so there is nothing to correct. The replacement figures come from an unnamed setting that I cannot audit. `𝒟 ∩ ker L ⊆ 𝒩`: `L` already means roughness `S⁺AS⁺` in v3, and `𝒟`, `𝒩` are undefined. Hold until recovered. |
| 10a | **REJECT** | — | The 4-profile identity with eigenvalues 0, 1, 1, 2 is a trivial Gram fact for `φᵢⱼ = (eᵢ+eⱼ)/√2`. The scalar-field cycle identity is a telescoping sum and is already covered by the pure-gauge no-go. The two-port `r†Γ⁻¹r` has no definitions. |
| 10b | **FOLD only with its hypothesis, or skip** | — | `H(Y|Z) − H(Y|X) = I(Y;X,E|Z) − I(Y;E|X)` is false in general (take `X ⟂ Y`, `Z = Y`, `E = 0`). It holds when `Z = g(X)`. It is a chain-rule rearrangement, so keep it as a test fixture at most. |
| 10c | **FOLD** (one sentence) | `quantum-4d-bridge.md` | The Lorentz-cone warning: the cone is a representation of unnormalized qubit states, not a reason to start from a qubit. It matches `[R-030]` and the existing text. |
| 10d | **REJECT** | — | The CFT interval bound and the "investigator shear" threshold have no tie to canon. "Investigator" is old-repo vocabulary, and `R_m(ρ)` collides with `R_G` in `measurement-candidates.md`. |

## What constrains active work

1. **`ConstitutiveMemorySystem`** (uncommitted change in `engine/coherent_bridge/constitutive_memory.py`): items 1a and 2 apply directly.
   - It carries one bistable scalar `z_p` per pair. The Mayergoyz test asks whether the pairs behave as independent switches. They are coupled through the coactivity `αᴴBα`, so the test should fail, and a pre-registered run could show it.
   - The test needs a named scalar drive, and the loops must be slow enough to be rate-independent. Model B is a rate-dependent ODE with process noise, so congruency holds only in the quasi-static limit.
   - Do not call Preisach thresholds "setpoints": that word is canon's `P_r`, `P_v`.
   - Poincaré–Hopf gives an audit: any enumeration of equilibria with an even nondegenerate count is missing one. The `§2.4` complex-pair counterexample must still respect the odd count.
2. **`order3-non-pairwise` and item 1b:** "pairwise coupling can spread the hidden integrator" is not an exception to that ceiling. One concerns representing an integral, the other detecting parity. State the scope when the item is folded.
3. **Lab designs that read `χ`** from correlation signs are invalid after item 6. They need response or transfer data (`tr B³`). `lab/intel_port_forecast` is not affected.
4. **`45deg-non-advantage-without-dynamics`:** items 4 and 8a strengthen it. Neither breaks it.
5. **`DEAD_ENDS.md` §3 item 6 versus item 3:** no contradiction yet. It cannot be reconciled until the proof is recovered.
6. **Name collisions to avoid on intake:** "setpoint" (Preisach), "axle seam", `L` in `ker L`, `R_m` versus `R_G`, "investigator".

## Part C

Agree it is excluded from theory. Putting those runs in `lab/PRIOR_RUNS_LEDGER.md` is optional, and I would skip it unless a run is cited somewhere. The ledger holds 42 suites that were each ported or distilled, and nothing in Part C was.

## Suggested order if Will wants the folds done

Item 6, then 5 with 4, 8a and 8b (these are the `DEAD_ENDS` and `symmetry-and-geometry` edits), then 2, then 1a, then 7a. Run `python3 tools/check.py` after each, and `python3 tools/seal.py --canon` only if canon changes. None of these touch canon.
