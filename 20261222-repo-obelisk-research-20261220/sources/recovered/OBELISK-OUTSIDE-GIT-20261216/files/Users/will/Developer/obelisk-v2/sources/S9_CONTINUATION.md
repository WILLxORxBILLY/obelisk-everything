# The window cost of one target, what survives unknown efficiencies, and a write read through acquisition

| Field | Value |
|---|---|
| Title | "The window cost of one target, what survives unknown efficiencies, and a write read through acquisition" (sixth version) |
| Lane, as this source states it | The cross-lane synthesis session, 16 November 2026. Conditional research, not canon. Agent-written. A continuation of `SUBMISSION.md` in this folder. It answers the two questions that document left open: the finite-window cost, and the cross-lane join. |
| Location | `/Users/will/Developer/OBELISK_SYNTHESIS/07_NEW_INVESTIGATION/work/v2_submission/CONTINUATION.md`. Durable; outside any repository. |
| Foundation inspected | As `SUBMISSION.md`: `canon/` at `8ffde112`, `FRONTIER.md` and `SOURCE_MAP.md` at `4f56355a`. The final pass (§12) read them again at the worktree's head `94253561` (Stage 3, Slice 2): they are byte-identical, and so are `canon/` and `README.md`. Of Stage 3's `math/`, it read both research test files in full and `math/lean/Obelisk/Fields.lean` in part. Nothing there was written to. |
| Outside sources inspected | S8's `finite-acquisition/FINITE-RECOVERY.md` and S7's `obelisk-boundary-memory-v2-2026-11-16.md`, both read in full on 16 November. Their SHA-256 match `SOURCE_MAP.md` §3: `8dfb3289…` and `0816f720…`. |
| Checks | `check_continuation.py`, output `check_continuation.out`: 43 checks, all hold. Nine of them, and half of a tenth, are identities that can fail only by rounding (E1, E3, F1 four times, G3, E7 twice, and F2's constant `R`). G1's non-trivial `N`, G6's counts, G7 and G8 hold by construction: they illustrate the statements and are not independent evidence. The earlier versions of the script and their runs are kept as `check_continuation-v1.py` to `-v4.py` and `check_continuation-run1.out` to `-run4.out`; every number the second version printed is reproduced unchanged. A Python with `numpy` and `scipy` is needed. Not rerun by the register. Hashes are in `FILES.sha256`. |
| Review | Two independent reviews. `review-continuation.md`, of the first version: hold; 2 blockers, 9 should-fix, 7 notes. `review-continuation-2.md`, of the second: hold; 1 blocker, 4 should-fix, 7 notes. It found both earlier blockers fixed and reproduced every number with its own code. `review-continuation-3.md`, of the third: pass with changes; 0 blockers, 2 should-fix, 9 notes. `review-continuation-4.md`, of the fourth: pass; 0 blockers, 0 should-fix, 6 notes. Every finding of all four is applied (§8 to §11). A final pass against the register and Stage 3 followed (§12). Neither the changes for the fourth review's notes nor the final pass has been re-reviewed. |

**This document proposes no canon amendment** (`FRONTIER.md` §G). It defines none of `L2`, `L3`, `S`, `G` or `V_product`. Sections 3 and 4 assert no property of either field. Section 5 declares, for the investigation, a coupling between an interior hidden mode and an association read at `Γ`. Fields 1.5, 2.3 and 2.4 leave boundary-side values and structures unspecified, and 2.5 leaves any relation between the two sides open (`FRONTIER.md` D6), and S7 says any such bridge would have to be supplied.

## 0. Findings

1. **The number of settings and the number of windows are separate costs.**
   - Settings: at least `rank*(R) + 1` (`SUBMISSION.md` Theorem A).
   - Windows: under any design, adaptive designs included, a locally unbiased estimator with standard error `ε` needs at least about `Ω_α(R)²/(16C_4 ε²)` windows (Theorem E). `Ω_α(R)` is the least exposure-weighted size of a decomposition of the target into non-negative outer products.
   - When the background is high enough that each atom of an optimal decomposition sees an exposure of at least `2ξ* ≈ 4.8` expected detected opportunities, an explicit design comes within a factor of 13 of the bound in standard error. At low background only the lower bound holds, and it is loose there.
   - So the fewest settings are not the fewest windows. Computed as actual spreads under S8's allocation (10), on a model the instrument can realize, with one common attenuation per design (illustrative, not optimal):
     - At `α = 10` per bin, the five of `SUBMISSION.md` A.3's masks that read `⟨K, D⁽²⁾⟩`, even at their best common scale, need 80 times the windows of claim 31's shared design. At `α = 1` per bin, as published, they need 17 times.
     - Which design wins depends on where the background sits. At `α = 10` per bin, claim 31's design reads `⟨K, 11ᵀ⟩` with slightly fewer windows than one dense atom (0.8 times). Put a background of 9 in one bin over `2K1 = 1` per bin, and the dense atom needs 8 times fewer windows than claim 31's design, and 54 times fewer than an atom-by-atom entrywise design.
     - These ratios are for one admissible `K`. On others they move by up to 21%, and every ranking stands.
2. **Unknown efficiencies leave every target of `K` intact, and almost no target of `J`.**
   - `K` is S8's association after unknown fixed losses.
   - Take efficiencies below 1 and some singleton background in every bin. Then a target `⟨J, R⟩` is identified only when `R` is constant on the support of `K` (Proposition F). This sharpens S8 §4: "The data determine (13), but need not determine physical row marginals, source rate, or individual pairing probabilities."
   - In the example, `𝔼_J[d²]` is known only to lie in `[0.060, 0.320]` (true value 0.176). That is the exact range over the whole fiber, reached at two of its vertices, found by checking every face. The source rate `λ` is not identified either, while S8's balanced contrasts stay fixed to `10⁻¹⁵`.
   - Any one of these restores the moments: known efficiencies; efficiencies known to be equal; no background with `K` invertible; or departure constant on the support. Equal efficiencies do not restore `λ`.
3. **The question's condition decides whether a protocol suffices. How cheap the cheapest one is depends on `m′`, on the support, and on what the bridge pulls back.** S7 and S8 can be joined only through a declared bridge `𝒦`, from S7's hidden modes to S8's association. That is a coupling of a kind canon leaves open: rung D6 with a stipulated response, not Priority 0 (Theorem G).
   - **On S7's span `W`.** A mask set determines a linear read-out of the gap consequence on `W` exactly when `W ∩ ker(Π_𝒢𝒦) ⊆ N`.
   - **For the differences actually written** (`D`), the exact condition is weaker: `(D − D) ∩ ker(Π_𝒢𝒦) ⊆ N`.
   - **Cost on the span reading.** If some write is visible (`m′ ≥ 1`) and the bridge hides no visible direction (`W ∩ ker 𝒦 ⊆ N`), the least protocol uses between `m′ + 1` and `min(2·dim 𝒦W, dim 𝓗 + r_𝓗)` masks. Here `dim 𝓗 + r_𝓗` is the least number of masks that recovers `K` alone: at most `dim 𝓗 + n`, and less with some forbidden entries. Without nuisance, `dim 𝒦W` suffice.
   - **When every association direction is writable and visible, and the bridge hides none** (`𝒦W = 𝓗`, `W ∩ N = 0`, `dim W = dim 𝓗`), the read-out costs what recovering `K` alone costs. With dense support and loops, as on one meridian, that is the full count `dim 𝓗 + n`, and nothing is saved. With forbidden entries it can be less: 2 masks against 3 on two bins without loops, 24 against 27 on three sectors of three bins.
   - **Between those extremes, the bridge also decides.** A small `𝒦W` saves. A large `W ∩ N` lowers the floor and can save a great deal: with `m′ = 1`, two masks read the gap consequence on all of `W` even when `𝒦W = Sym(3)`, if the one functional the bridge pulls back is a single form `ggᵀ`. With the same `m′`, support and `𝒦W`, a bridge that pulls it back to a form of rank 3 needs 4.
4. **Two consequences of the join.**
   - When `𝒦` is not zero on `W ∩ N`, acquisition can see a write that the gap path cannot.
   - **A conditional negative answer to the cross-lane question of `FRONTIER.md` §F, with no bridge.** Suppose S8's pair law is fixed by the configuration, as it is when `J` is read as cells' expression (state 2.1, 2.2), and the configuration is held at its returned value through the reading. Then a write that returns the configuration changes `K` only through efficiencies and source rate: `K` stays on the efficiency orbit, and every balanced contrast stays fixed exactly. Nothing the acquisition reads tells that apart from a change of efficiency, source rate or singleton background. This needs no bridge from hidden state to association, so it holds under any boundary law, justified or stipulated, that leaves the pair law a function of configuration. During a release the configuration moves, and the acquisition then reads it, as S7's gap path does.
   - A write can be seen apart from those only if S8's source law depends on non-configuration state, which measurement 7.5 allows under a declared model. Then, to first order, it is seen exactly when a balanced contrast moves. Deciding that for an unknown write costs the dimension of `𝒦W`'s image modulo `T_eff(K₀)`: at most `dim 𝒦W`, and about as much as all of `K` only when that image is everything.

## 1. Corrections to `SUBMISSION.md` found by reading S8 in full

These are applied there, in its second version.
- S8's `K` already includes the unknown efficiencies. Theorem A holds whatever they are, with `ν = α − 2K1 ≥ 0` collecting singletons and losses. Only readings of `J` and Theorem B's pull-back need efficiencies known, or known to be equal.
- S8 §7, eq. (30), is the all-coefficient form of Theorem A's first criterion.
- S8's `β` is its singleton count, written `β_s` here.

## 2. Symbols

The canonical symbols and those of `SUBMISSION.md` §1 keep their sense: `ℓ` for S8's attenuation strength, `w_a` for weights in `SUBMISSION.md`, `N` there for a number of masks. In this document a number of masks is always written `|𝒢|`.

| Symbol | Local meaning | Must not be confused with |
|---|---|---|
| `t` | S8's `t = 1/η` | chronological moments `t` (state 1.1) |
| `β_s` | S8's expected singleton counts per window | `β` of `SUBMISSION.md` Theorem C |
| `CP_n` | the completely positive cone: sums `Σ c_k p_kp_kᵀ`, `c_k ≥ 0`, `p_k ∈ ℝⁿ₊` | the cone `C` |
| `c_k`; `c`; `B` | atom coefficients; a contrast vector with `Bc = 0` (S8 eq. 13); `B` S8's incidence matrix | S7's boundary block `B`, which this document writes only inside `M` |
| `‖Δ‖_*` | `sup{\|pᵀΔp\|/(αᵀp)² : p ≥ 0, p ≠ 0}` | |
| `Ω_α(R)` | `sup{⟨Δ, R⟩ : Δ ∈ 𝓗, ‖Δ‖_* ≤ 1}`, equal to `min{αᵀ(P + Q)α : P, Q ∈ CP_n, P − Q − R ∈ 𝓗^⊥}`; `Ω_dec` is `Σ\|c_k\|(αᵀp_k)²` for a given decomposition | the boundary `Γ` |
| `p̂` | `p/‖p‖_∞` | |
| `π_r`, `π̂_r` | the probability that a window of mask `r` is empty; its empirical frequency | the atoms `p_k` |
| `χ_k` | a certified upper bound on the exposure `αᵀp̂_k` | |
| `ξ`, `ξ*` | exposure `ℓ·αᵀp̂` of a mask `ℓp̂`; its optimum 2.3802 | heights `x_i` of `SUBMISSION.md`; S8's actuator error `ξ_i` (claim 38); S2's design argument `ξ` |
| `C_4, C_L, C_F` | `sup t⁴/(eᵗ − 1) = 4.7798` (S8 eq. 9); `C_L = 4√C_4 = 8.745`; `C_F = 1.5025` | the cone `C` |
| `u` | a scalar perturbation | |
| `ℒ` | `log(2\|𝒢\|/α_c)`, with `α_c` a failure probability | `L1` to `L3`; the vector `α` |
| `𝒦` | the declared bridge, linear, from S7's hidden coordinates to S8's detected association | S8's matrix `K` |
| `w`, `W`, `N`, `M`, `H`, `E` | S7's hidden difference, span of actual differences, unobservable subspace, release matrix, output and embedding | the window `W` (measurement 4.4); S8's windows `N`; S8's `H = D_η⁻¹KD_η⁻¹`, written out in full here |
| `D` | the set of actual written differences, with `0` for the reference | the apex depth `D` |
| `m′` | `dim W − dim(W ∩ N)` | S7's `m` |
| `ϖ_a` | weights of a zero-sum combination of masks | |
| `Z_𝒢`, `Π_𝒢` | `{ϖ : Σ_a ϖ_a g_a = 0}`; the background-free acquisition map, `Δ ↦ (Σ_a ϖ_a g_aᵀΔg_a)_{ϖ∈Z_𝒢}` | |
| `T_eff(K₀)` | `{YK₀ + K₀Y : Y diagonal}` | the contraction `T_c` |
| `ε_log` | S8's log error per mask (S8's `e`) | Euler's `e`; the target error `ε` |
| `e` | Euler's number in exponentials; also an edge index in `Σ_e`, and in the unit vectors `e_i` | S8's log error, written `ε_log` |
| `t̄` | the common value of S8's `t` when efficiencies are known to be equal | S8's window duration `τ` |
| `μ` | a linear functional on a mask span `U` (Theorem G item 5's proof) | S8's source rate `λ` |
| `c₃` | the vector `(½, ½, ½)` of check G8b | S7's output vector `c`; contrast vectors `c`; atom coefficients `c_k` |
| `E₁₂` | the symmetric unit matrix on bins 1 and 2 (check G8a) | S7's embedding `E` |
| `D_η`, `D_t`, `D_y` | diagonal matrices with those diagonals | the set `D` of actual writes; the apex depth `D` |
| `r_𝓗` | the least dimension of a subspace `U` on which the compression `Δ ↦ P_UΔP_U` is injective on `𝓗` | the mask index `r` |
| `s` | S7's release time | |
| `κ`; `q_loop`, `q_ref` | S7's relaxation rate; S7's expressed amplitude on the written and reference releases | `κ` and `q` of `SUBMISSION.md` Theorem C; S1's `κ_q` |
| `L` | the acquisition map `Π_𝒢𝒦` of the brief's question | `L1` to `L3`; S7's write excursion `L`; S8's `L = log(2M/α)`, written `ℒ` here |
| `g`, `g_a`; `f_w` | masks, S8's attenuation vectors in `[0, 1]ⁿ`; the gap consequence of `w` | S7's gap function `g`, written `f_w` here |

## 3. Theorem E: the window cost of one target

**Class:** Conditional and No-go, inside S8's model. **Relation to the register:**
- It is the single-target analogue of S8 Theorem 1 (row 32) and of S8's attenuation law (row 33). In item 3 the larger mask's attenuation, `2ℓ_k = min(1, 4/χ_k)`, is S8's rule (8) with the atom's certified exposure bound in place of `A_*`.
- It answers part of `FRONTIER.md` Priority 1 for S8's instrument: the acquisition cost of one target.
- S8 eq. (9), the one-coefficient lower bound, is its two-bin case with loops excluded, reproduced exactly (`review-continuation.md`, Y2; §E3 below).
- S8 eq. (10), the local allocation rule, is its upper design. Item 3 is S8 Theorem 1 with eqs. (7) and (8), transposed to atoms.
- What is new is `Ω_α` as the window norm of an arbitrary linear target, with its lower bound and its dual form.

**Setting.**
- S8's model with any efficiencies.
- A true model in which every admissible entry of `K` is positive and every bin has positive `ν = α − 2K1`. This puts it in the interior, so it can be perturbed in every direction, and it makes `α > 0`.
- The target is `⟨K, R⟩`.

**Theorem E.**
1. **Lower bound.** Fix the total number of windows `N_tot`. For every design, adaptive designs included, and every estimator unbiased near the true model,

   `Var ≥ Ω_α(R)² / (C_L² N_tot)`.
2. **Upper bound (large samples).**
   - Take any decomposition `R + Z = Σ_k c_k p_kp_kᵀ` with `p_k ≥ 0` and `Z ∈ 𝓗^⊥`, every atom of which has exposure `αᵀp̂_k ≥ 2ξ*`.
   - Use the masks `ℓ_kp̂_k` and `2ℓ_kp̂_k` with `ℓ_k = ξ*/(αᵀp̂_k)`, the zero-sum weights of `SUBMISSION.md` Theorem A, and S8's allocation (10).
   - Then `Std ≤ C_F · Ω_dec / √N_tot`.
   - If a decomposition attaining `Ω_α(R)` meets the exposure condition, then `N_tot ≍ Ω_α(R)²/ε²`, within `(C_F C_L)² ≈ 173` in windows (13 in standard error). The minimum exists, since the atoms `{ppᵀ : p ≥ 0, αᵀp = 1}` form a compact set whose projections span `𝓗`.
   - At low background no decomposition need meet the condition. Then only item 1 holds, and it is loose: as exposure falls, information per window grows like `(gᵀΔg)²/αᵀg`.
   - The design is set from `α`, which is unknown. It needs a pilot estimate of `α`, whose own windows are not counted in `N_tot`.
   - `C_F` holds at the exact exposure `ξ*`. A pilot that sets the exposure off by 10% raises the standard deviation by about 1%; off by 20%, by 4 to 5%; 1.5 times over, by 23%, and 1.5 times under, by 15% (E1).
3. **Certified finite version.**
   - Use S8 Theorem 1 with one log error `ε_log` per mask and exposure at most `ξ = 2`. Every atom then needs a certified upper bound `χ_k ≥ αᵀp̂_k`, since an uncertified plug-in rate "is not a substitute" (S8 §3). The masks are set from the bounds: `ℓ_k = min(2/χ_k, ½)`.
   - With probability at least `1 − α_c`, the estimate of `⟨K, R⟩` is within `ε` once the total number of windows is at least `185 · (number of atoms) · ℒ · Ω_dec(χ)² / ε²`, where `Ω_dec(χ) = Σ_k |c_k|‖p_k‖_∞² max(χ_k, 4)²`.
   - With exact bounds of at least 4, `Ω_dec(χ) = Ω_dec`. Bounds that exceed every exposure by a common factor cost at most the fourth power of that factor in windows, and exactly that when every exposure is at least 4: 2.44, 5.06 and 16.0 times at factors 1.25, 1.5 and 2 (E7).
   - S8's condition `ε_log ≤ 1` also applies.
   - This budget is sufficient, not necessary. The exact constant is `54e⁴/16 = 184.27`.
4. **Settings and windows are different costs.** One design need not minimize both.

*Proof.*
- **Item 1.**
  - Fix `α`, and move `K` along `K + uΔ` with `Δ ∈ 𝓗`. This stays admissible for small `u`: the realizable set is `{K ∈ 𝓗₊ : α ≥ 2K1}`, and the true model is interior to it.
  - Per window, the bit's Fisher information is `I(g) = (gᵀΔg)²/(e^{−v} − 1)`.
  - On the cube `gᵀKg ≤ (K1)ᵀg ≤ ½αᵀg`, so `−v ≥ ½αᵀg`.
  - With `g = ℓp̂` and `ξ = ℓαᵀp̂`: `I(g) ≤ [p̂ᵀΔp̂/(αᵀp̂)²]² · ξ⁴/(e^{ξ/2} − 1) ≤ C_L²‖Δ‖_*²`.
  - Information adds over windows, adaptively chosen ones included, at fixed `N_tot`. By Cramér–Rao along the line, `Var ≥ ⟨Δ, R⟩²/(C_L²‖Δ‖_*²N_tot)`, a valid lower bound on the full multi-parameter bound. Take the supremum over `Δ`.
  - The dual form is atomic-norm duality, with atoms `±ppᵀ/(αᵀp)²`.
- **Item 2.**
  - By the delta method, `Var(log π̂_r) ≈ σ_r²/N_r`, with `σ_r² = e^{−v_r} − 1 ≤ e^{αᵀg_r} − 1`.
  - S8's allocation (10) gives `Std = Σ_r |ϖ_r|σ_r/√N_tot`.
  - An atom's weights are `|c|‖p‖_∞²/(2ℓ²)` and `|c|‖p‖_∞²/ℓ²`, and `‖p‖_∞/ℓ = αᵀp/ξ`. So the atom contributes at most `|c|(αᵀp)²F(ξ)`, where `F(ξ) = [½√(e^{2ξ} − 1) + √(e^ξ − 1)]/ξ²`, and `min F = C_F` at `ξ*`.
- **Item 3.**
  - Per mask, `N_r ≥ 12ℒ/(π_r ε_log²)`, with `π_r ≥ e^{−2ξ}` since the true exposure is at most `ξ`.
  - The target error is at most `ε_log‖ϖ‖₁`. With `ℓ_k = ξ/χ_k` the weights are `|c_k|‖p_k‖_∞²χ_k²/(2ξ²)` and twice that, so `‖ϖ‖₁ = 3Ω_dec(χ)/(2ξ²)`. A bound below 4 caps `ℓ_k` at ½, which is the same as a bound of 4.
  - The total is `54 · (atoms) · ℒ · Ω_dec(χ)² · e^{2ξ}/ξ⁴/ε²`. The factor `e^{2ξ}/ξ⁴` is least at `ξ = 2`. ∎

*Checks.*
- E1: the constants, and the cost of a pilot error.
- E7: on E2's three atoms, the budget written with the bounds equals S8 Theorem 1 summed mask by mask, and equals the exact-bound budget when the bounds are exact.
- E6: over 20,000 random models (efficiencies below 1, background, directions, masks), `−v ≥ ½αᵀg` holds, and the information bound holds with ratio at most 0.099.
- E2: a three-atom target on 5 bins at high background, with 400 Monte Carlo repetitions of 400,000 windows each.
  - The spread is 4.124, against 4.199 predicted and 4.339 for `C_F·Ω_dec/√N`.
  - The mean is 4.179 against 4.645. That gap is 2.3 standard errors of the mean, and the plug-in's predicted second-order bias is only −0.025 (`review-continuation.md`).

**Examples.**
- **Exact values (E3).**
  - On two bins with `α = (A/2, A/2)` and `R = e₁e₂ᵀ + e₂e₁ᵀ`, `Ω_α = 1.5A²` when loops are admissible. The decomposition is `11ᵀ − e₁e₁ᵀ − e₂e₂ᵀ`, the certificate is `[[−1, 3], [3, −1]]` with its norm computed exactly, and a grid LP agrees.
  - With loops excluded it is `A²`. That is S8's family (9), where Theorem E's lower bound reproduces S8's.
  - On one meridian `Ω_α(11ᵀ) = (αᵀ1)²`: the atom `p = 1`, with certificate `ααᵀ`, for which `‖ααᵀ‖_* = 1`. This needs `ααᵀ ∈ 𝓗`, so it fails with sector blocks.
- **Named designs (E4).** Actual spread `sd·√N_tot` under S8's allocation (10), on 10 bins at the heights of `SUBMISSION.md` A.3, with an admissible `K` (`2K1 = α/2`) unless stated. Where an atom fails the exposure condition, Theorem E's design is costed with `ℓ` capped at ½, so that `2ℓp̂` stays in the cube; item 2's design would leave it.

  | Target and background | Design | `sd·√N_tot` |
  |---|---|---|
  | `⟨K, D⁽²⁾⟩`, `α = 1` per bin | the five of A.3's masks that read it, as published | 167.4 |
  | | Theorem E's design on A.3's four atoms | 416.6 |
  | | Theorem E's design on entrywise atoms | 176.9 |
  | | claim 31's shared masks, best common `ℓ` | 40.9 |
  | `⟨K, D⁽²⁾⟩`, `α = 10` per bin | the same five masks, as published | 4.6·10¹², unusable without rescaling |
  | | the same five masks, best common scale | 21,770 |
  | | Theorem E's design on A.3's four atoms | 49,823 |
  | | Theorem E's design on entrywise atoms | 7,283 |
  | | claim 31's shared masks, best common `ℓ` | 2,426 |
  | `⟨K, 11ᵀ⟩`, `α = 1` per bin | one atom `p = 1` (two masks) | 122.4 |
  | | claim 31's shared masks | 229.2 |
  | | entrywise atoms | 907.2 |
  | `⟨K, 11ᵀ⟩`, `α = 10` per bin | one atom `p = 1` | 14,714 |
  | | claim 31's shared masks | 13,189 |
  | | entrywise atoms | 38,253 |
  | `⟨K, 11ᵀ⟩`, background `ν = 9` in bin 1 on `2K1 = 1` per bin | one atom `p = 1` | 483.6 |
  | | claim 31's shared masks | 1,395.5 |
  | | entrywise atoms | 3,563.6 |

  Windows go as the square:
  - A.3's five masks against claim 31's design: 16.8 times at `α = 1`; 80.5 times at `α = 10` even at their best common scale.
  - At `α = 10`, Theorem E's design on A.3's atoms against the same design on entrywise atoms: 46.8 times.
  - For `⟨K, 11ᵀ⟩` at `α = 10`, claim 31's design takes 0.8 times the windows of the dense atom.
  - With the background in bin 1, the dense atom takes 8.3 times fewer windows than claim 31's design and 54.3 times fewer than the entrywise atoms.
  - `⟨K, 11ᵀ⟩` is the source rate `λ` only for unit efficiencies.
  - Claim 31's design here uses one common `ℓ`. Attenuation per mask was not optimised, so its ratios are illustrative, not optimal.
  - The numbers are for one random admissible `K`. On five others with the same row sums and entries spread over two orders of magnitude, the ratios 16.8, 80.5 and 0.8 become 16.6 to 17.4, 79.8 to 81.4 and 0.80 to 0.81 (E4). The review's five gave 16.6 to 20.3, 79.7 to 91.6 and 0.70 to 0.82 (`review-continuation-2.md`, P5). Every ranking stands.
- **The exposure condition (E5).**
  - At `α = 1` per bin, none of the 55 entrywise atoms meets it, and 3 of A.3's 4 atoms do. Item 2 does not apply there, and the first rows of the table are actual spreads, not instances of the bound.
  - At `α = 10` every atom meets it.
  - With the background in bin 1, 10 of the 55 entrywise atoms meet it, and the dense atom does.

**Computing `Ω_α`.** It is a linear objective over pairs from the completely positive cone. That is hard in general. For `n ≤ 4` the cone equals the doubly non-negative one, so `Ω_α` is a semidefinite program. Beyond that, the relaxation gives a lower bound and any explicit decomposition an upper one. No solver was used here beyond two bins.

**`FRONTIER.md` §E.**
- *Property used:* none by the theorem. The examples use one meridian, with `𝓗^⊥ = 0` and heights as departures (fields 3.2 items 1 to 3).
- *Generic comparator:* any system of pairs with S8's instrument.

## 4. Proposition F: what survives unknown efficiencies

**Class:** Conditional and No-go. **Relation to the register:**
- It answers part of `FRONTIER.md` Priority 1 for S8's instrument: what is identifiable under unknown efficiencies.
- Rows 35 and 36. S8 §4 says the data "need not determine physical row marginals, source rate, or individual pairing probabilities". Item 2 makes this exact for ratio targets of `J`.

**Setting.** S8's fiber, eq. (15): `t ≥ 1`, `Kt ≤ α/2`, `λ(t) = tᵀKt`, `J = D_tKD_t/λ(t)`.

**Proposition F.**
1. **Targets of `K`** are unaffected, since S8 identifies `K`.
2. **Targets of `J`.** Suppose the fiber has non-empty interior near the true `t`. This holds when the true efficiencies are below 1 and every bin has positive singleton background, so that both inequalities are strict.
   - A target `⟨J, R⟩` is then identified if and only if `R` is constant on the support of `K`.
   - Otherwise it is known only as the interval `{tᵀ(K ∘ R)t / tᵀKt : t in the fiber}`. The interval is connected, since the fiber is convex.
3. **What is not identified.**
   - Departure moments `𝔼_J[d]` and `𝔼_J[d²]`, unless departure is constant on the support of `K`.
   - The source rate `λ`.
   - `SUBMISSION.md` Theorem C's removal `⟨λJ, Ψ⟩ = tᵀ(K ∘ Ψ)t`, and its removal per pair `⟨J, Ψ⟩`. The removal is not of item 2's ratio form, but `K ∘ Ψ` has positive entries on the support, so it is strictly increasing in `t` and cannot be constant on the interior.
4. **What restores them:**
   - known efficiencies (S8 §4: `J = D_η⁻¹KD_η⁻¹` normalized);
   - efficiencies known to be equal: a ratio target of `J` is then the same ratio of `K`. `λ` and the removal stay intervals: `t = t̄1` with `1 ≤ t̄ ≤ min_i α_i/(2(K1)_i)`, so `λ = t̄²⟨K, 11ᵀ⟩`;
   - no background and an invertible `K`: then `Kt = α/2` fixes `t`, with S8's stability bound (16);
   - departure constant on the support.

*Proof.*
- **Item 2.** `⟨J, R⟩ = tᵀ(K ∘ R)t / tᵀKt`. Constancy at `c` on an open set of `t` gives `tᵀ(K ∘ R − cK)t = 0` there. So the symmetric matrix `K ∘ R − cK` vanishes, that is, `(R_ij − c)K_ij = 0`.
- **Items 3 and 4** follow. ∎

**Remark.** On a positive support, the functions of `J` left unchanged by `J ↦ D_yJD_y/(1ᵀD_yJD_y1)` are generated by S8's balanced monomials `Π J_e^{c_e}` with `Bc = 0`. This is the classical description of the invariants of a torus acting on monomials. It is orientation only, and not offered as a row.

*Checks.* F1, on S8's fiber for four cells on bins at heights 0.1, 0.3, 0.5, 0.7, with efficiencies 0.5, 0.4, 0.6, 0.3 and singleton background:
- The fiber reaches `t_i` = 12.8, 15.8, 10.8 and 20.9 (LP).
- Multi-start optimisation over the whole fiber gives `𝔼_J[d²]` from 0.0599 to 0.3203. Every stationary point of every face of the fiber was then computed; the extremes over a polytope lie among them. They are 0.059916 at `t = (1, 15.83, 10.78, 1)` and 0.320278 at `t = (12.8, 1, 1, 20.89)`, both vertices. So the interval is `[0.0599, 0.3203]`. The review's own face enumeration agrees (`review-continuation-3.md`, R4.3 and R4.4). The true value is 0.1760. The first version quoted `[0.102, 0.234]` from a box that truncated the fiber.
- `λ(t)` ranges over `[0.408, 32.0]`, by the same enumeration. 0.408 is `⟨K, 11ᵀ⟩`, at `t = 1`, and the maximum is at the vertex `t = (8, 10, 6.67, 13.33)`. `K` is indefinite (eigenvalues ±0.111 and ±0.016), so `λ` is not convex in `t`; the enumeration, not convexity, settles the maximum. The true `λ` is 2.
- With efficiencies known to be equal, `t̄ ∈ [1, 8.33]`, so `λ ∈ [0.408, 28.3]`.
- The balanced odds stays fixed to `8·10⁻¹⁶`.
- Equal efficiencies, no background, and a nearest-neighbour support (departure constant on it) each identify their target.

F2: 30 random `R` all move with `t`, by at least 0.057. A constant `R` does not.

**`FRONTIER.md` §E.**
- *Property used:* none.
- *Generic comparator:* any system of pairs.

## 5. Theorem G: a write read through acquisition

**Class:** Conditional and No-go, on a declared bridge; item 9 needs no bridge. **Relation to the register:**
- It joins S7's `W` and `N` (row 25) with S8's acquisition (rows 30 to 36).
- It bears on the cross-lane question of `FRONTIER.md` §F: items 1 to 8 in linearized form under a stipulated bridge; item 9 exactly, with no bridge.

**The bridge, and its standing.** At the chosen preparation, a write that leaves S7's hidden difference `w` changes S8's detected association by `𝒦w`. `𝒦` is linear, and its effect on `α` is left unrestricted.
- **This is declared, not derived.** It couples an interior-field hidden mode to an association read at boundary bins of `Γ`. Fields 1.5, 2.3 and 2.4 leave boundary-side values and structures unspecified, 2.5 leaves any relation between the two sides open (`FRONTIER.md` D6), and measurement 7.7 introduces none. So the bridge is not the "independently justified boundary law" that the cross-lane question asks for. It is rung D6 with a stipulated response, which `FRONTIER.md` §D already describes as underived. It is not Priority 0, which asks for a kernel derived from minimal assumptions.
- **S7's own words on such a join:** "A physical bridge would have to show how boundary history changes the acquisition law or how an acquisition operation reads the stored mode. Neither shared Γ nor two setpoints proves that bridge."

**Operational assumptions, declared.**
- (O1) The acquisition belongs to S7's fixed observation menu, declared before the hidden difference is chosen. S7: "No extra probe may be added after selecting the hidden difference."
- (O2) Acquiring does not disturb the written hidden state.
- (O3) That state persists, unchanged, over all the windows of reading.
- (O4) S8's pair law depends on state other than configuration, here S7's hidden state. Measurement 7.5 allows this under a declared model. It is needed for `𝒦` to be non-zero off `T_eff(K₀)`: without it, item 9 shows that a write that returns the configuration keeps `K` on the efficiency orbit.
- (O5) The configuration is held at its returned value through every window of reading. No release comes before or during the acquisition. Item 9 needs this. Items 1 and 2 use it too, since otherwise the two preparations would also differ in configuration.
- Both the written and the reference preparation are read, as S7 compares two releases.

**Theorem G.** Let `m′ = dim W − dim(W ∩ N)`.

1. **On the span.** A linear read-out of the gap consequence `f_w(s) = H exp(sM)Ew`, valid on all of `W` and at every release time `s`, exists from the data on `𝒢` if and only if

   `W ∩ ker(Π_𝒢𝒦) ⊆ N`.

   This is the condition this continuation was asked to test, with `L = Π_𝒢𝒦`. It was posed in the brief for this continuation (16 November); `FRONTIER.md` §F does not state it.
2. **For the actual writes.** Let `D` be the actual written differences, with `0` for the reference. The data determine the gap consequence of each element of `D` if and only if `(D − D) ∩ ker(Π_𝒢𝒦) ⊆ N`.
   - Item 1's condition is sufficient.
   - It is necessary when `D` has non-empty interior in `W`, or when the read-out must be linear on `W`.
3. **The bridge must not hide a visible direction.** If `W ∩ ker 𝒦 ⊄ N`, no mask set satisfies item 1.
4. **Cost, on the span reading.** Let `m′ ≥ 1` and `W ∩ ker 𝒦 ⊆ N`. If `W ⊆ N`, no mask is needed.
   - Every mask set satisfying item 1 has `|𝒢| ≥ m′ + rank{g_a} ≥ m′ + 1`.
   - `min(2·dim 𝒦W, dim 𝓗 + r_𝓗)` masks suffice, and `dim 𝓗 + r_𝓗 ≤ dim 𝓗 + n` (item 5). With nuisance known to be absent, `dim 𝒦W` suffice.
   - Item 2 can need fewer: example G2 reads both actual writes with 2 masks, where the span reading needs 3.
5. **Against full recovery.**
   - Full recovery of `(α, K)` takes `dim 𝓗 + n` settings (S8 eq. (29) and the paragraph after it).
   - **Recovering `K` alone,** with `α` unknown, needs masks whose span `U` has a compression `Δ ↦ P_UΔP_U` injective on `𝓗`. It takes at least `dim 𝓗 + dim U` masks, so at least `dim 𝓗 + r_𝓗`, and that many suffice on every support. S8's eq. (30) is the exact test for a given design.
   - With `𝓗 = Sym(n)`, dense support with loops as on one meridian, `r_𝓗 = n`: no saving. With forbidden entries `r_𝓗` can be smaller. S8 warns, just before its eq. (30), that its full count "must not be mislabeled as an optimal K-only count". That full count is register claim 42, which Stage 3 checks (`math/py/research/test_source_map_arithmetic.py`) reading a setting as a single-bin or two-bin mask. G6's masks are general attenuation vectors in `[0, 1]ⁿ`, which S8's independently attenuated bins allow. So the two counts answer different questions, and neither contradicts the other. In example G6, with loops excluded, 2, 5 and 9 masks recover `K` on 2, 3 and 4 bins, against 3, 6 and 10. On three sectors of three bins with loops, 24 masks do, against 27. These are savings in settings. Those designs are poorly conditioned (G6), and S8 notes that small singular values "erase any nominal advantage in setting count".
   - **Suppose `𝒦W = 𝓗`, `W ∩ N = 0`, and the bridge hides no visible direction, `W ∩ ker 𝒦 = 0`** (that is, `dim W = dim 𝓗`). Then item 1's read-out exists exactly when the masks recover `K` alone, so it costs exactly `dim 𝓗 + r_𝓗`. Without the last hypothesis no mask set gives the read-out (item 3), even when recovering `K` alone takes 2 masks (G8a).
   - **Under item 4's hypotheses (`m′ ≥ 1`, `W ∩ ker 𝒦 ⊆ N`), the least cost lies between `m′ + 1` and `min(2·dim 𝒦W, dim 𝓗 + r_𝓗)`,** and each valid protocol has at least `m′ + rank{g_a}` masks. Where it falls depends on `m′`, on the support, and on which functionals on `𝒦W` the bridge pulls back for the read-out. A small `𝒦W` lowers the ceiling. A large `W ∩ N` lowers the floor and can make the read-out far cheaper.
     - In example G7, `𝒦W = Sym(3)` and `m′ = 1`, and the one functional needed is a single form `g₀g₀ᵀ`. Two masks read the gap consequence on all of `W`, where full recovery takes 9.
     - In G8b the `m′`, support and `𝒦W` are the same, but the bridge pulls that functional back to a form of rank 3, and 4 masks are needed.
6. **Windows.**
   - A single gap target costs windows as in Theorem E, with `𝓗^⊥` replaced by `(𝒦W)^⊥` in `Ω_α`. That is no more, since `(𝒦W)^⊥ ⊇ 𝓗^⊥`.
   - Reading two preparations, with equal windows each and the same `α`, takes 4 times the total windows of one, at equal standard error.
   - When the nuisance moves, the two preparations have different `α`, and so different `Ω`.
7. **Acquisition can see more than the gap.** If some `w ∈ W ∩ N` has `𝒦w ≠ 0`, the pooled bit distinguishes a write that no gap observation of S7's release family can.
8. **Apart from efficiency shifts, to first order, under (O4) and (O5).**
   - Singleton background enters only `α`.
   - An efficiency or source-rate change moves `K`, to first order, inside `T_eff(K₀)`.
   - A write whose `𝒦w` is supported on the support of `K₀` changes `K` apart from these if and only if `𝒦w ∉ T_eff(K₀)`, that is, if and only if some balanced contrast moves: `Σ_e c_e(𝒦w)_e/K₀,e ≠ 0` for some `c` with `Bc = 0`. A write that creates association where `K₀ = 0` is apart from them already, since `D_yK₀D_y` keeps the support.
   - **Cost.** A known contrast costs a few masks: a four-cycle at most 8, through claim 31's masks. Deciding `𝒦w ∉ T_eff` for an unknown write takes the functionals on the image of `𝒦W` in `𝓗/T_eff(K₀)`. That is at most `dim 𝒦W`. It is `dim 𝓗 − n`, about as much as all of `K`, only when that image is all of `𝓗/T_eff(K₀)`.
   - **Drift.** Within-block source drift produces `Var(Λ)bbᵀ` (S8 eq. 21), which is generally outside `T_eff` and could mimic a write. It needs S8 §5's controls and is not covered here.
9. **If the pair law is fixed by configuration, a returning write is not seen apart.** Assume (O5), and suppose `J` is part of the configuration (cells' expression, state 2.1 and 2.2), so that (O4) fails.
   - A write that returns the configuration exactly (S7 line 41) then leaves `J` unchanged in every window of reading. `K = λD_ηJD_η` can move only through `η` and `λ`. So it stays on the efficiency orbit `{D_yK₀D_y : y > 0}`, and every balanced contrast stays fixed exactly, not only to first order. Fixed across windows needs `η` and `λ` constant across them, which (O3) and (O5) give.
   - No acquisition reading then tells the write apart from a change of efficiency, source rate or singleton background. This is a conditional negative answer to the cross-lane question.
   - It is an analogue of S7's configuration-projection obstruction (row 27, item 4), in acquisition's terms. It is that obstruction itself only when `η`, `λ` and `β_s` are fixed by configuration too. Here they may depend on the hidden state, and the write may move `(α, K)` along the orbit.
   - **This item uses no bridge.** It needs S8's model in each window, S7's configuration-returning write, (O5), and efficiencies, source rate and background constant across the reading ((O3) gives this when they depend on hidden state). So it holds under any boundary law, justified or stipulated, that leaves the pair law a function of configuration. For that case it answers the question's clause "under an independently justified boundary law" in the negative: no such law can move `K` off the efficiency orbit. Within-block source drift is S8 §5's matter and is excluded by assumption here.
   - (O5) is needed. During or after a release the written and reference configurations differ (S7's `q_loop = 1 − exp(−κs)` at release time `s`, against `q_ref = 0`), and a `J` that depends on configuration moves with them. In the review's example a balanced log-odds changes by +0.32 at `s = 0.5` and by +0.72 at `s = 2` (`review-continuation-2.md`, Q4). The acquisition then observes configuration during the release. To first order that is S7's theorem again, with its output replaced by the map from configuration to `J`'s balanced contrasts; whether that reads more than the gap does depends on `J`. A reading at one release time needs repeated preparations, or a block of windows whose total duration is short against `1/κ`, with masks assigned at random (S8 §5: "d≤L_v Δ for block duration Δ"). Otherwise the windows average over `s`, which is S8 §5's block average, with its mixture bias (S8 eq. 20). A schedule tied to `s` is what S8 calls drift "synchronized with masks", which is worse.

*Proof.*
- **Item 1.** The background-free difference between the written and reference readings is `Π_𝒢𝒦w`, which is linear in `w`. By S7's theorem, `f_w ≡ 0` if and only if `w ∈ N`. A linear function on `W` is a linear function of linear data if and only if the data's kernel on `W` lies in the function's kernel, `W ∩ N`.
- **Item 2.** Two actual writes `w, w′` give equal data if and only if `w − w′ ∈ ker(Π_𝒢𝒦)`. Their gap consequences agree if and only if `w − w′ ∈ N`.
- **Item 3.** `Π_𝒢𝒦w = 0` whenever `𝒦w = 0`.
- **Item 4.**
  - `dim Z_𝒢 = |𝒢| − rank{g_a}`, and item 1 needs `rank(Π_𝒢𝒦|_W) ≥ m′`.
  - Forms `ggᵀ` with `g ≥ 0` span all symmetric matrices, so `dim 𝒦W` of them are independent on `𝒦W`. The pair `{g, 2g}` reads `gᵀ(𝒦w)g` free of nuisance.
  - Without nuisance, one mask reads `⟨Δ, ggᵀ − 1gᵀ − g1ᵀ⟩`. These span the dual, since `g = 1` gives `−11ᵀ`.
  - Full recovery always suffices.
- **Item 5.** Let `U = span{g_a}`. The readings are the values at the masks of `g ↦ −αᵀg + gᵀKg` on `U`. They depend on `α` only through its restriction to `U` (`dim U` numbers), and on `K` only through `P_UKP_U`.
  - If the compression is not injective on `𝓗`, some `Δ ≠ 0` in `𝓗` is invisible, and `K` is not determined.
  - If `|𝒢| < dim U + dim 𝓗`, the linear map from (the restriction of `α` to `U`, `K`) to the readings has a non-zero kernel element `(μ, Δ)`. If `Δ` were 0, then `μ(g_a) = 0` for every mask, so `μ = 0` on `U`. Hence `Δ ≠ 0`. Extend `μ` to a perturbation of `α`, zero on `U^⊥`. For a true model interior to S8's cone, as in Theorem E, a small move along that pair stays admissible, leaves the readings unchanged and changes `K`.
  - With `𝓗 = Sym(n)` and `U ≠ ℝⁿ`, `vvᵀ` with `v ⊥ U` is invisible, so `r_𝓗 = n`.
  - **Attainment.** The subspaces `U` of dimension `r_𝓗` with an injective compression form a non-empty Zariski-open subset of the Grassmannian, which is therefore dense. So one of them contains a positive vector, and `U ∩ [0, 1]ⁿ` contains an open subset of `U`. The functions `g ↦ −μ(g) + gᵀKg` on `U` form a space of dimension `r_𝓗 + dim 𝓗`, so `r_𝓗 + dim 𝓗` generic masks there evaluate it injectively: S8's test (30) holds. The review checked this on 12 supports (`review-continuation-3.md`, I1).
  - **The extreme case.** When `W ∩ N = 0`, item 1's condition says that `Π_𝒢𝒦` is injective on `W`: `𝒦` is injective on `W`, and `Π_𝒢` is injective on `𝒦W`. With `𝒦W = 𝓗` and `dim W = dim 𝓗`, the first holds, and the second is recovering `K` alone.
  - **The ceiling.** Recovering `K` alone makes `Π_𝒢` injective on `𝓗`. Under item 4's hypothesis, `W ∩ ker(Π_𝒢𝒦) = W ∩ ker 𝒦 ⊆ N`, so item 1 holds, and `dim 𝓗 + r_𝓗` masks suffice in item 4.
  - **G8b's floor.** A zero-sum combination reads `⟨Δ, Σ_a ϖ_ag_ag_aᵀ⟩`, and the range of `Σ_a ϖ_ag_ag_aᵀ` lies in `span{g_a}`. A form of rank 3 therefore needs three independent masks, and with exactly three, `Z_𝒢 = 0`. So it needs at least 4.
- **Item 8.**
  - `(I + εY)K₀(I + εY) = K₀ + ε(YK₀ + K₀Y) + O(ε²)`.
  - On a positive support, the entries of `YK₀ + K₀Y` are `(y_i + y_j)K₀,e`. So a functional `Δ ↦ Σ_e c_eΔ_e/K₀,e`, and every functional on the support has this form, annihilates `T_eff` if and only if `Bc = 0`.
  - `dim ker B` on a dense meridian with loops is `dim 𝓗 − n`.
- **Item 9.** By (O5), `J` is fixed in every window. That puts `K` on the orbit `{λ′D_η′JD_η′} = {D_yK₀D_y : y > 0}`, whose tangent at `K₀` is `T_eff(K₀)`. Every balanced monomial `Π_e K_e^{c_e}` with `Bc = 0` is constant on the orbit. ∎

*Checks.*
- **G1.** S7 sectors with one hidden mode that never reaches the gap, so `dim N = 1` in all 10 draws. The write space has three directions, one of them in `N`.
  - 6 zero-sum masks, `2·dim 𝒦W`, recover the gap consequence at three release times to `1.5·10⁻¹³`. The singleton nuisance changes arbitrarily between the two readings.
  - With the bridge zero on `W ∩ N`, 4 masks recover it modulo `N` to `1.6·10⁻¹⁵`.
  - A one-pair mask set that violates the condition leaves elements of `W` with equal data and different gap consequences, in 10 of 10 draws.
- **G2.** Two visible modes, `N = 0`, and actual writes `D = {0, w₁, w₂}`. Two masks give data 0, 0.5 and −0.5, so they separate the writes, although `W ∩ ker` is spanned by `w₁ + w₂`, which is not in `N`.
- **G3.**
  - `dim Z_𝒢 = |𝒢| − rank{g_a}`.
  - With `𝒦W = 𝓗 = Sym(3)`, 6, 7, 8 and 9 masks give at most 3, 4, 5 and 6 independent background-free functionals. So 9 masks, `dim 𝓗 + n`, are needed.
- **G4.** A hidden mode in `N` read by acquisition: 0.180.
- **G5.** A write that returns `J` and moves only `η` and `λ` lies in `T_eff` to `3·10⁻⁷`, the finite-difference step. Both balanced contrasts stay stationary to `3·10⁻⁶`. A generic write moves them: derivatives −9.8 and 15.7.
- **G6.** Forbidden entries, by S8's test (30) and by recovery from simulated readings, with `α` unknown and redrawn in each of 50 models.
  - With loops excluded, 2, 5 and 9 masks, spanning 1, 2 and 3 dimensions, recover `K` on 2, 3 and 4 bins to `6·10⁻¹⁴`, `5·10⁻¹³` and `9·10⁻¹²`. The full counts are 3, 6 and 10.
  - On three sectors of three bins with loops, 24 masks spanning 6 dimensions recover it to `2·10⁻¹¹`, against 27.
  - One mask fewer in the same span fails in every case. With `𝓗 = Sym(3)`, 20 masks spanning two dimensions fail.
  - The conditioning is poor. For S8's projected matrix `(I − P_{X_a})X_K`, the measure S8 names, the smallest singular value falls to `1.6·10⁻⁴` of the largest; for the whole design, to `2·10⁻⁵`.
- **G7.** Six hidden modes and one exterior mode, with no hidden mixing, so `dim N = 5` and `m′ = 1`. The bridge onto `Sym(3)` is an isomorphism, built so that the gap functional pulls back to the single form `g₀g₀ᵀ`. Masks `g₀` and `2g₀` recover the gap consequence of 200 writes to `3.6·10⁻¹⁶` under arbitrary nuisance. Here `2·dim 𝒦W = 12` and `dim 𝓗 + n = 9`.
- **G8.** Item 5's hypotheses. Both parts hold by construction; they show that the hypotheses matter.
  - (a) One exterior mode and two visible hidden modes, so `N = 0`. Two bins without loops, and the bridge `𝒦w = (w₁ − w₂)E₁₂`, so `𝒦W = 𝓗` but `W ∩ ker 𝒦 ≠ 0`. Masks `g, 2g` recover `K` alone. Yet the writes `w` and `w + (1, 1)` give equal data, 0.2500, and gap consequences 0.0639 and 0.6643 at `s = 1`.
  - (b) G7's sector, with the bridge pulling the gap functional back to `0.8·diag(c₃) − c₃c₃ᵀ`, `c₃ = (½, ½, ½)`, of rank 3. No pair or triple of masks reads it: any read-out by a collinear pair has rank at most 1, and by a triple spanning two dimensions rank at most 2, so the nearest such matrix leaves a relative residual of at least 0.80 and 0.53 (Eckart–Young). The searches' best, over 500 of each, are 0.85 and 0.62. The masks `0.8e_i` and `c₃`, with weights `(0.625, 0.625, 0.625, −1)`, recover the gap consequence of 200 writes to `1.1·10⁻¹⁵`.

**`FRONTIER.md` §E.**
- *Property used:* none.
- *Generic comparator:* S7 says its proof uses no feature of the cone, and S8 §7 says the same of acquisition. The join inherits both. Item 5's count `dim 𝓗 + r_𝓗` depends only on the support `𝓗`, so, as with claim 42, a generic network with the same support has the same count.

## 6. Rows offered for the claims register

The verification column describes this source only.

| Claim | Class | Source | Assumptions and scope | Verification |
|---|---|---|---|---|
| In S8's model, with any efficiencies, at a true model interior to its cone with positive `ν = α − 2K1` in every bin: every locally unbiased estimator of `⟨K, R⟩` from `N_tot` windows, adaptive designs included, has `Var ≥ Ω_α(R)²/(16 C_4 N_tot)`, where `Ω_α` is a linear program over the completely positive cone. When every atom of a decomposition has exposure at least `2ξ*`, a zero-sum design reaches `Std ≤ 1.503·Ω_dec/√N_tot` (large samples). A certified sufficient budget, with masks set from certified bounds `χ_k ≥ αᵀp̂_k`, is `185·(atoms)·ℒ·Ω_dec(χ)²/ε²` windows, with `Ω_dec(χ) = Σ_k \|c_k\|‖p_k‖_∞² max(χ_k, 4)²` | Conditional and No-go | this source, Theorem E | S8's model (row 30). The upper design needs a pilot estimate of `α`, whose own windows are not counted; a 10% pilot error costs about 1% in standard deviation. The certified one needs a certified bound on each exposure (S8 §3); bounds loose by a common factor cost at most its fourth power. At low background only the lower bound holds. Delta method for the upper bound; S8 Theorem 1 for the certified one | Proof given here. Checks E1, E2, E3, E6, E7 |
| The number of settings and the number of windows are separate costs. As actual spreads under S8's allocation on 10 bins, the five of `SUBMISSION.md` A.3's masks that read `⟨K, D⁽²⁾⟩` need 16.8 times (`α = 1`, as published) to 80.5 times (`α = 10`, best common scale) the windows of claim 31's shared design. For `⟨K, 11ᵀ⟩` one dense atom loses slightly to claim 31's design at `α = 10` per bin (0.8 times), and wins by 8.3 times (against claim 31) and 54 times (against entrywise atoms) when a background of 9 sits in one bin | Conditional | this source, Theorem E examples | Admissible `K` with `2K1 = α/2`, or `2K1 = 1` per bin plus the stated background; one common attenuation for claim 31's design, not optimised per mask; illustrative, not optimal; one random `K`, the ratios moving by up to 21% on others | Checks E4, E5 |
| Under S8's fiber (15) with non-empty interior (efficiencies below 1, positive background in every bin), `⟨J, R⟩` is identified iff `R` is constant on the support of `K`. Departure moments (unless departure is constant on the support), `λ`, and the removal of `SUBMISSION.md` Theorem C are then known only as intervals. Known efficiencies, or no background with invertible `K`, restore all of them. Equal efficiencies restore the departure moments, not `λ` or the removal. Targets of `K` are unaffected | Conditional and No-go | this source, Proposition F | S8's fiber (row 35); sharpens S8 §4 | Proof given here. Checks F1, F2 |
| With a declared linear bridge `𝒦` from S7's hidden coordinates to S8's association (a stipulated coupling of a kind fields 1.5 and 2.3 to 2.5 leave open; D6, not Priority 0) and assumptions (O1) to (O3) and (O5): a linear read-out of the gap consequence on S7's span `W` exists iff `W ∩ ker(Π_𝒢𝒦) ⊆ N`; for the actual writes `D` the exact condition is `(D − D) ∩ ker(Π_𝒢𝒦) ⊆ N`. On the span reading, with `m′ ≥ 1` and `W ∩ ker 𝒦 ⊆ N`, the least mask set lies between `m′ + 1` and `min(2·dim 𝒦W, dim 𝓗 + r_𝓗)`, and each valid set has at least `m′ + rank{g_a}`. The fewest masks that recover `K` alone with `α` unknown number exactly `dim 𝓗 + r_𝓗`: the full count `dim 𝓗 + n` for dense support with loops, fewer with some forbidden entries. When `𝒦W = 𝓗`, `W ∩ N = 0` and `dim W = dim 𝓗`, the read-out costs exactly that. Otherwise the cost also depends on what the bridge pulls back; a large `W ∩ N` can make it far cheaper. Acquisition sees writes in `N` whenever `𝒦(W ∩ N) ≠ 0` | Conditional and No-go | this source, Theorem G items 1 to 7 | The bridge is declared, not derived (S7's own words); linear at one preparation; both preparations read; counts are of settings, not windows | Proof given here. Checks G1 to G4, G6 to G8 |
| With the same bridge and (O1) to (O5), to first order: a write changes `K` apart from efficiency shifts and source-rate changes iff `𝒦w ∉ T_eff(K₀)`; on a positive support, iff some balanced contrast moves | Conditional | this source, Theorem G item 8 | First order; within-block drift not covered; deciding for an unknown write costs the dimension of `𝒦W`'s image modulo `T_eff(K₀)`. It does not show that any write changes `K` | Proof given here. Check G5 |
| With no bridge, in S8's model: if the pair law `J` is a function of configuration, the configuration is held at its returned value through the reading (O5), and efficiencies, source rate and background are constant across it, then a write that returns the configuration keeps `K` on the efficiency orbit `{D_yK₀D_y}`, with every balanced contrast fixed exactly, and no acquisition reading tells it apart from a change of efficiency, source rate or singleton background. This holds under any boundary law that leaves the pair law a function of configuration | Conditional and No-go | this source, Theorem G item 9 | Exact. Only while no release precedes or overlaps the reading; during a release the acquisition reads configuration, as S7's gap path does. An analogue of claim 27 item 4. Whether canon makes S8's pair law a function of configuration is not settled here | Proof given here. Check G5 |

## 7. What this source does not claim

- That any bridge `𝒦` exists in Obelisk, that S8's pair law is or is not part of configuration, or that any write changes `K`. The cross-lane question stays open. This source answers it conditionally, in both directions.
- An exact value of `Ω_α` for `n > 2`, beyond `11ᵀ` on one meridian.
- Optimal designs: claim 31's design was costed with one common attenuation only.
- Where, between item 4's bounds, the least cost falls for a general bridge.
- That G6's savings in settings are savings in windows. Those designs are poorly conditioned.
- A finite-window bound without the factor for the number of atoms.
- Lower bounds for biased estimators, or under data-dependent stopping.
- Anything about drift beyond S8 §5, about a nonlinear bridge, or about trace beyond S7's linear sector.
- A geometry-specific advantage. Every result here is generic.
- Novelty beyond the registered sources and canon. Linear estimability, Cramér–Rao, atomic norms, completely positive cones and torus invariants are classical.

## 8. Review dispositions (`review-continuation.md`)

| # | Finding | Disposition |
|---|---|---|
| 1 | Blocker: the examples cost designs other than those named; background outside the theorem; a degenerate profile; "one setting reads `λ`" | Applied. The table is recomputed as actual spreads of the named designs on an admissible `K` (E4), and the exposure audit is shown (E5). The degenerate profile is replaced by a background of 9 in one bin on a non-degenerate `K`. `⟨K, 11ᵀ⟩` is written, with "one atom, two masks". §0 and row 2 are rewritten from the new numbers; 47× and 289× are withdrawn |
| 2 | Blocker: "iff … every writable difference" is false for actual writes | Applied: item 1 on the span (a linear read-out on `W`); item 2 gives the exact condition `(D − D) ∩ ker ⊆ N`; item 4's lower bound qualified; example G2 |
| 3 | Exposure condition dropped from §0 and row 2 | Applied |
| 4 | The upper design uses the unknown `α` | Applied: pilot estimate; certified bound on each exposure (S8 §3) |
| 5 | Proposition F's interval was a truncated sample | Applied: optimisation over the whole fiber; "contains `[0.060, 0.320]`" |
| 6 | Saving is 0 when `𝒦W = 𝓗`; upper bound must be a minimum | Applied: items 4 and 5; check G3 shows 9 masks needed for `n = 3`; lower bound strengthened to `m′ + rank{g_a}` |
| 7 | A configuration-returning write leaves item 8's positive case empty unless the bridge says what `J` is | Applied: (O4) declared; item 9 states the conditional negative answer; check G5 |
| 8 | The bridge's standing; operational assumptions; header line | Applied: standing (D6, not Priority 0); (O1) to (O3); header amended; §E line added |
| 9 | Rows 1 and 4 contain lower bounds | Applied: rows 1, 3, 4 and 5 classed "Conditional and No-go" |
| 10 | Symbol collisions | Applied: `ℓ` for attenuation; `Ω_α` for the norm; `𝒦W` written out instead of `V`; `ϖ_a` for weights; `\|𝒢\|` for mask counts; `ℒ` for the log term; `ξ` for exposure, with its collisions declared; S7's `W`, `N`, `M`, `H`, `E`, `D`, `m` declared |
| 11 | Cited numbers not in the output; a hard-coded check; `N` trivial in D1 | Applied: every number in this version is copied from the output; E3 computes `‖ααᵀ‖_*` and solves two bins by LP; G1 has `dim N = 1` throughout, tests recovery modulo `N`, and has a failing case; F1 optimises over the fiber |
| 12 | The two-bin `Ω` can be exact; hidden conditions | Applied: 1.5A² with loops, A² without; `ααᵀ ∈ 𝓗` needed; `α > 0` from the setting |
| 13 | Four qualifications to Proposition F; credit S8 §4 | Applied |
| 14 | Item 3's bounds | Applied: `m′ ≥ 1`; `dim 𝒦W` suffice without nuisance |
| 15 | Item 5's variance | Applied: 4 times in total windows; different `α` in the two preparations |
| 16 | Item 7: support; cost of deciding; drift | Applied |
| 17 | Row 1's certified budget | Applied: sufficient; constant 185 |
| 18 | Smaller collisions; §E line | Applied |

## 9. Review dispositions (`review-continuation-2.md`)

The second review found 12 of the 18 findings above landed and 6 in part. The parts left over are its findings below.

| # | Finding | Disposition |
|---|---|---|
| B1 | Blocker: item 5, §0 finding 3 and row 4 said nothing is saved unless `𝒦W` is small; false for forbidden entries and for a large `W ∩ N` | Applied. Item 5 now gives the lower bound `dim 𝓗 + r_𝓗` for recovering `K` alone, with its proof. It is the full count only for `𝓗 = Sym(n)`. `m′` and the support, not `𝒦W`, set the cost. §0 finding 3 and row 4 are rewritten. New checks: G6 (forbidden entries: 2 against 3, 5 against 6, 9 against 10, 24 against 27; one mask fewer fails) and G7 (two masks read all of `W` with `𝒦W = Sym(3)`) |
| S1 | Certified budget written at the true `α` | Applied: masks set from certified bounds `χ_k`; budget with `Ω_dec(χ)`; loose bounds cost at most the fourth power of their common factor. Check E7 derives the budget mask by mask |
| S2 | Item 9 needs the configuration held through the reading; (O4) worded as a consequence | Applied: (O5) added; (O4) restated as an assumption. Item 9, §0 finding 4 and row 5 state the condition, and describe the release case with the review's Q4 numbers |
| S3 | Row 3: equal efficiencies do not restore `λ` or the removal | Applied in row 3, Proposition F item 4 and §0 finding 2. F1 prints the range of `t̄`, `[1, 8.33]`, and `λ ∈ [0.408, 28.3]`, and checks it |
| S4 | `h` and `a` still used | Applied: `ℓ_k` throughout Theorem E and the script; `α` in §4 |
| N1 | Five masks, not six; the capped `ℓ`; the background audit; one random `K`; §0's caveat | Applied: "the five of A.3's masks that read `⟨K, D⁽²⁾⟩`". The cap is stated in the table's lead-in. E5 audits the background row (10 of 55). E4 adds five other admissible `K`, and the review's five are cited. The caveat is added to §0 |
| N2 | The interval is the whole interval; the range of `λ` | Applied: `[0.060, 0.320]` to three decimals, with the vertex values; `λ` over `[0.408, 32.0]` |
| N3 | Identities; thresholds; sampled norms; "copied from the output" | Applied: five identities declared in the header and the script. F1's interval check now compares the optimum with the vertex values. E3's certificate norms are computed exactly. Every number in this version is in the output, or follows from it by arithmetic (13, 173, 2.3 standard errors, 8 times), or is cited to a review's file |
| N4 | Item 8's cost of deciding | Applied: the dimension of `𝒦W`'s image modulo `T_eff`, at most `dim 𝒦W` |
| N5 | Item 9 is an analogue of S7's obstruction | Applied |
| N6 | Pilot error; pilot windows | Applied: E1 computes the cost of a pilot error; the pilot's windows are declared uncounted |
| N7 | §0 wording; the source of the question's condition; collisions | Applied: "locally unbiased"; "on the efficiency orbit, every balanced contrast fixed exactly"; item 4's hypothesis in §0; the condition's source (this continuation's brief, not `FRONTIER.md`); `ε_log` for S8's log error, `π_r` for empty probabilities, `D_y` for the scaling, `B` and `s` declared, and no symbol for the target value |
| `SUBMISSION.md` (e) | The stated reason for 0.256 | Applied there |

## 10. Review dispositions (`review-continuation-3.md`)

The third review found 10 of the 13 findings above landed and 3 in part (N2, N3, N7). The parts left over are among its findings below.

| # | Finding | Disposition |
|---|---|---|
| S-1 | Item 5's equality of costs also needs `W ∩ ker 𝒦 = 0` | Applied in item 5, its proof, §0 finding 3 and row 4. Check G8a is a counterexample without it |
| S-2 | "Set by `m′` and the support" claims too much; the bridge matters | Applied. Item 5 now gives the range between item 4's bounds and says what decides where the cost falls. §0's headline now names the bridge. "A large `W ∩ N` is another sufficient way" is dropped; it lowers the floor. Check G8b: with G7's `m′`, support and `𝒦W`, a rank-3 pulled-back form needs 4 masks |
| 1 | `λ` is not convex; §0 and F1 disagreed on the interval | Applied. F1 now computes every stationary point of every face, which settles both extremes and `λ`'s maximum. The hedge is dropped, and the indefinite `K` is stated |
| 2 | Item 5's proof: the interior model, extending `μ`, the citation; attainment | Applied, with the attainment argument added to the proof. Item 4's ceiling is tightened to `min(2·dim 𝒦W, dim 𝓗 + r_𝓗)`, and the §7 line on attainment is removed |
| 3 | Identities undercounted; G6, G7 hold by construction; a typed count; `A_k` in E7 | Applied: seven identities declared; G6's counts, G7 and G8 declared as illustrations; G7 computes its counts; E7 prints `chi_k` |
| 4 | "`c⁴`" is "at most" | Applied |
| 5 | "Widened" should be "replaced"; one release time; singleton background; (O1) to (O5) in row 5 | Applied |
| 6 | Symbols: `λ`, bare `r`, `τ`, the factor `c`, the declaration of `e` | Applied: `μ`, `dim U`, `t̄`, no symbol for the factor, and `e` declared in its three uses |
| 7 | G6's conditioning measure | Applied: S8's projected matrix, `1.6·10⁻⁴`, with the whole-design figure beside it |
| 8 | "Up to a fifth"; "1.5 times off" | Applied: 21%; over and under stated separately |
| 9 | `SUBMISSION.md` §10 row still gives the old reason | Applied there |

## 11. Review dispositions (`review-continuation-4.md`)

The fourth review passed the fourth version, with no blocker and no should-fix. It found S-1, S-2 and notes 1, 2 and 4 to 9 of the third review landed, and note 3 in part (its suggested count was short). Its six notes:

| # | Note | Disposition |
|---|---|---|
| 1 | G8b's search could not fail for the right reason; the deciding fact, rank 3, was not tested | Applied: the check asserts rank 3 and that no search result beats the Eckart–Young bounds, 0.80 for a pair and 0.53 for a triple; the text gives the bounds |
| 2 | The identities are undercounted | Applied: nine and half of a tenth, named in the header, the docstring and the check labels; G1's non-trivial `N` declared as by construction |
| 3 | Wording left by the S-2 rewrite | Applied: item 5 and row 4 state item 4's hypotheses and give the floor as `m′ + 1`, with `m′ + rank{g_a}` per protocol; §0 states `m′ ≥ 1` and uses `r_𝓗`; "the bridge also decides" |
| 4 | The release-time sentence needs the block, not each window, short; random assignment | Applied, with S8 §5's words |
| 5 | `SUBMISSION.md`'s V9 row | Applied there |
| 6 | `c₃`, `E₁₂` undeclared; row 4 cites only fields 2.5 | Applied: both declared in §2; row 4 cites fields 2.3 and 2.5 |

The changes for these notes have not been re-reviewed.

## 12. Final pass against the register and Stage 3

Read again on 16 November at the worktree's head `94253561`: `FRONTIER.md`, `SOURCE_MAP.md`, `README.md` and `canon/` are byte-identical to `4f56355a`. Stage 3's `math/` is new since this document's foundation. Its two research test files check register claims 7, 12, 31 and 42 and corrections A2, A3, A6 and A7. `math/lean/Obelisk/Fields.lean` proves the pairing facts of fields 3.2. Nothing here conflicts with them. What changed:

- **Item 9 needs no bridge.** It uses no bridge from S7's hidden state to S8's association, so it holds under any boundary law that leaves the pair law a function of configuration, justified or not. It now says so, in §0, in Theorem G's class line, and in a row of its own (the last row of §6), apart from item 8's bridge-dependent row. That matches the cross-lane question's own wording, "under an independently justified boundary law".
- **The bridge is not that law.** §5 says so, and it cites fields 1.5, 2.3, 2.4 and 2.5 as `FRONTIER.md` D6 does.
- **Claim 42 and Stage 3.** Item 5 now says how its count relates to the register's claim 42 and to Stage 3's check of it. The generic comparator of §5 now covers item 5's count.
- **S8's rule (8).** Theorem E item 3's larger mask uses S8's attenuation rule (8) per atom. Theorems E and F name the part of Priority 1 they answer.
- **Symbols and spelling.** §2 declares `κ`, `q_loop`, `q_ref`, `L` and `g` against `SOURCE_MAP.md` §6, and the spelling "fiber" follows the register and S8.

The checks are unchanged. This pass has not been re-reviewed.
