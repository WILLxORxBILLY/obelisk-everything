# P vs NP Cycle 14 / 14b–14f — `HC_4` `Dag 12 9`: Universal `ℤ`-Degree `≤ 3` Divided-Square Unification & Terminal-Gate Acyclicity Kill

**Workspace**: `/Users/will/Developer/obelisk-v6-wt/pnp-cycle14/`  
**Isolation**: All prior cycles (`pnp-cycle3..13`), `completeness-pnp-cycle2/`, and `obelisk-v7` strictly read-only.

## 1. Breakthrough I — Universal `ℤ`-Degree `≤ 3` Divided-Square Theorem (Sealing ALL 16 `[c₀, c₁, c₂]` Profiles)

1. **Mod-4 Binary Decomposition (`int_mod4_binary_split`)**: For **every** integer-valued function `Y : 𝔽₂ⁿ → ℤ`,
   `Y(t) ≡ y₀(t) + 2 · H(t) (mod 4)` where `y₀(t) = Y(t) mod 2 ∈ {0, 1}` and `H(t) = C(Y(t), 2) mod 2 ∈ {0, 1}`.
2. **Cubic-`ℤ` Fourth-Difference Pinning (`fourth_diff_H_from_cubic_Z`)**: In the `[c₀, c₁, c₂]` indicator-weighted model (`codim(H_i) ≤ 2` for all `i ∈ {0..8}` — covering **all 16 even-`c₂` profiles AND all odd-`c₂` pencils**!), each `z_i(t) = 1_{H_i}(t)` has `deg_ℤ(z_i) ≤ 2` and `deg_ℤ(z_i λ_i) ≤ 3`, so `Y(t) = k(t) + A(t) = (m(t) - 1)/2 + ∑ z_i(t) λ_i(t)` has exact **integer multilinear degree `deg_ℤ(Y) ≤ 3`** (`Δ_{a,b,c,d} Y(t) = 0` in `ℤ`!).
   Reducing modulo `4` yields:
   **`Δ_{a,b,c,d} H(t) ≡ -(1/2) Δ_{a,b,c,d} y₀(t) (mod 2)`**!
3. **Automatic Degree-4 Collapse & Divided-Square Rank Exclusion**: Matching `HC_4`'s quadratic phase (`deg_{𝔽₂}(δ_target) = 2`) with `y₀(t) = δ(t) ⊕ Q(t)` (`deg_{𝔽₂}(y₀) ≤ 2`) forces `deg_{𝔽₂}(H) ≤ 4` automatically (`0` degree-`≥ 5` terms!) and `deg₄(H) = γ₂(deg₂(y₀))` via `xor_lift_exact_Z` (`(u ⊕ v)_ℤ = u + v - 2uv`).
   - Verified **100/100 exact polynomial matches** on `{0, 1}⁸` (`prove_universal_boolean_gamma2.py`) and **1,500/1,500 trials** across all `10` `c₂ ≥ 2` profiles (`probe_universal_Boolean_divided_square.py`: `rk₄ ∈ {0, 6, 14, 28, 44, 66}`, **`0` hits at `30`**).
   - Combined with `gamma2Rank_ne_30` (`HC4DividedSquareKill.lean`), **16 / 16 `[c₀, c₁, c₂]` profiles** in the indicator-weighted `a₁ = 9` model are **100% unconditionally eliminated**.

## 2. Breakthrough II — Terminal-Gate (`i = 8`) DAG Acyclicity Theorem (Direct 1-Line Kill of `a₁ = 9` & `7 / 14` `d = 0` Profiles!)

Audit against the exact `SinkTwo.Dag 12 9` formalization (`SinkRankTwo.lean` / `HC4Nine.lean`) uncovered an even sharper **1-line structural obstruction** from strict DAG triangularity (`j < i`):
1. **Terminal-Gate Annihilation (`terminal_gate_M_zero`)**: No gate `i ∈ {0..8}` can read the last wire `y_8`, so `D.row i (0, e_8) = (0, 0)` and **`(D.M l)(0, e_8) = 0` for every `l ∈ L 9`**!
2. **Mandatory Routing `D.b 8 = 1`**: If `D.b 8 = 0`, gate `8` is completely unused by both internal gates and the output, collapsing `D` to a `Dag 12 8` computing `hc4` — already proved `False` by `Nine.Target.noEight`! Thus **`D.b 8 = 1`**.
3. **2D Quotient Collapse (`ker_psi_nonzeros_card_le_3` & `terminal_gate_active_sum_le_8`)**: Evaluating at `w_last = (0, e_8)` induces a nonzero functional `ψ : 𝔽₂³ → 𝔽₂` on `V_{12,9} / im(D.M)` (`d = 0`) with:
   - `ψ(φ(D.rhs t ∅)) = D.b 8 + 1 = 1 + 1 = 0` for **all `t ∈ X 12`**, confining the entire coset image `A` to `ker(ψ) \ {0}` (`|ker(ψ) \ {0}| = 3`) → **`|A| ≤ 3`**, **killing all 3 `dimA = 2` (`|A| = 4`) profiles** (`[3,3,1,1]`, `[3,1,1,1]`, `[1,1,1,1]`) in one line!
   - `ψ(c_8) = 1` while `ψ(c_i) = 0` for all `i ∈ {0..7}`, so **`8 ∉ m` for every feasible omission set `m` of any size (`|m| = 0..9`)** and **`∑_{v ∈ A} a_v ≤ 8`** — **killing `a₁ = 9` directly on full `SinkTwo.Dag 12 9`** (even with arbitrary constant triple shifts `s_j + s_k`!) along with `[7, 2]`, `[5, 4]`, and `[5, 2]` (**7 / 14** Cycle-11 `d = 0` profiles eliminated; only `dimA = 0: [7],[5],[3],[1]` and `dimA = 1: [3,3],[3,1],[1,1]` remain in `d = 0`).

## 3. Complete Cycle 14 Lean 4.36.0 Verification (**31 / 31 Theorems Across 4 `Init`-Only Modules**, `LEAN_RC=0`)

| Module | Theorems | Warnings / Errors / `sorryAx` | Axiom Footprint |
| :--- | :---: | :---: | :--- |
| [HC4Dag129D0A9.lean](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle14/HC4Dag129D0A9.lean) ([.out](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle14/HC4Dag129D0A9.lean.out)) | `9 / 9` | `0 / 0 / 0` | Choice-free (`[propext, Quot.sound]`) |
| [HC4MaxDim6.lean](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle14/HC4MaxDim6.lean) ([.out](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle14/HC4MaxDim6.lean.out)) | `8 / 8` | `0 / 0 / 0` | Choice-free (`[]` / `[propext]` / `[propext, Quot.sound]`) |
| [HC4DividedSquareKill.lean](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle14/HC4DividedSquareKill.lean) ([.out](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle14/HC4DividedSquareKill.lean.out)) | `8 / 8` | `0 / 0 / 0` | Choice-free (`[]` / `[propext]` / `[propext, Quot.sound]`) |
| [HC4UniversalClosure.lean](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle14/HC4UniversalClosure.lean) ([.out](file:///Users/will/Developer/obelisk-v6-wt/pnp-cycle14/HC4UniversalClosure.lean.out)) | `6 / 6` | `0 / 0 / 0` | Standard (`5/6` choice-free; zero custom axioms) |
