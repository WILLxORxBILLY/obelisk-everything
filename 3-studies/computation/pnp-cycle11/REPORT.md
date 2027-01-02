# P vs NP Cycle 11 — Exact Finite-Target Lifting for Gap-7 Orbit `9222` & `HC_4` `Dag 12 9` (`d = 0`)

**Workspace**: `/Users/will/Developer/obelisk-v6-wt/pnp-cycle11/`  
**Toolchain**: Lean `4.36.0` (`-j1 -DwarningAsError=true`, `set_option autoImplicit false`, zero `lake build`)  
**Isolation**: Read-only preservation of `completeness-pnp-cycle2/p3a-orbit9222/`, `p3b-hc4-tri4/`, `pnp-cycle3..10/`, `obelisk-v7`, `obelisk-core`, and `obelisk-local`.

## 1. Verification Status
- **[FiniteTargetsCycle11.lean](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle11/FiniteTargetsCycle11.lean)** (`7/7` headline theorems): **PASS** (`exit_code: 0`, `0` warnings, `0` `sorryAx`, `0` `native_decide`, `0` custom axioms).
- **Receipt**: [FiniteTargetsCycle11.lean.out](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle11/FiniteTargetsCycle11.lean.out) — all `7/7` theorems strictly within `[propext, Classical.choice, Quot.sound]` (`walsh_parity_invariance_under_even_defect` and `d0_card_eq_one_single_term_phase` are choice-free).
- **Profile & Margin Data**: [analyze_cycle11_targets.py](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle11/analyze_cycle11_targets.py) → [cycle11_d0_profiles.json](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle11/cycle11_d0_profiles.json).

## 2. Kernel-Verified Theorems (`ObeliskPvsNP.Cycle11.*`)

### Part A — Gap-7 Orbit `9222` Nonzero-Correction-Kernel Perturbation Bounds
1. `perturbed_bordered_rank_bound` — `M₀.rank ≤ 2 * (g - w) + Δ.rank` (and `≤ 2 * (g - w) + c_max`) whenever `(M₀ + Δ).rank ≤ 2 * (g - w)` and `Δ.rank ≤ c_max`.
2. `walsh_budget_slack_robustness` — `∑_{s ≠ 0} w s = 448` and `w_min s ≤ w s + δ s` force `∑_{s ≠ 0} w_min s ≤ 448 + ∑_{s ≠ 0} δ s`.
3. `walsh_parity_invariance_under_even_defect` — `(w + 2 * k) % 2 = w % 2` (choice-free).

**Orbit `9222` margin audit (read-only against `orbit9222_certs.json`):**
- `margin = 0`: **`36/64`** killed by `448`-budget alone (`28/64` killed by mod-16 Walsh divisibility, `0` survivors).
- `margin = 2`: **`20/64`** killed by budget alone.
- `margin = 4`: **`8/64`** killed by budget alone.
- `margin = 6..10`: **`4/64`** killed by budget alone.
- `margin = 12`: **`0/64`** killed by budget alone.

### Part B — `HC_4` `Dag 12 9` (`d = 0`: Injective `D.M`) Codimension-3 Classification
4. `d0_empty_top_of_two_mod_four` — `S ≡ 2 (mod 4)`, `S ≡ s₀ + 2 s₁ + 4 s₂ + 8 s₃ (mod 16)`, and `s₀ ∈ {-1, 0, 1}` force `s₀ = 0` and `s₁ % 2 = 1`.
5. `d0_affine_image_card_le_four` — Any affine subspace `v0 + U` of `Fin 3 → ZMod 2` avoiding `0` satisfies `|U| ≤ 4` (`|U| ∈ {1, 2, 4}`).
6. `d0_odd_active_singletons_cover` — Odd active-singleton counts on `A` force every `v ∈ A` to carry at least `1` active singleton gate and `|A| ≤ 9`.
7. `d0_card_eq_one_single_term_phase` — In the `dimA = 0, |I| = 1` branch, matching `2 s₁ + 4 s₂ + 8 s₃ ≡ 2(sg_t + 4 h_t) (mod 16)` locks the phase mismatch directly to the pair-layer parity: **`(s₁ = sg_t) ↔ (s₂ % 2 = 0)`** (choice-free; Lean caught the `-2 ≡ 2 (mod 4)` flip vs naive `s₁ = sg_t`).

## 3. Exact Remaining Open Finite Subcases
- **Gap-7 Orbit `9222`:** Re-running the mod-16 Walsh filter on the `448 + slack` completions under nonzero correction kernels (`margin ≥ 2`), and (optionally) kernel-replaying the `64` JSON certificates inside Lean.
- **`HC_4` `Dag 12 9` (`MC(HC_4) ≥ 10`):** Eliminating the `14` classified `d = 0` `(dimA, odd_active)` profiles (plus the remaining non-uniform `d = 1` and general `d = 2` regimes).
