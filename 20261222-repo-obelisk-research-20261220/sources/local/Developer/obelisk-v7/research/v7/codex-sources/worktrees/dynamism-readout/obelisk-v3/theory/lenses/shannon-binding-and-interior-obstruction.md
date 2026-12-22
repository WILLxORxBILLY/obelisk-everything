---
title: Meridian–Shannon Binding, Interior Non-Identification, and Scale-Equivariant Constructions
status: conditional-result
layer: lens
sources:
  - canon/geometry.md
  - canon/fields_and_state.md
  - canon/measurement.md
  - reports/20261124-cursor-sessions-closeout.md
  - turn-master-1/history/CODEX_SHARES/binding/record/files/2031/meridian-shannon-binding-2026-11-17/REPORT.md (read-only archive)
  - turn-master-1/history/CODEX_SHARES/binding/record/files/2031/meridian-shannon-binding-2026-11-17/RESULTS.md (read-only archive)
  - turn-master-1/history/CODEX_SHARES/binding/record/files/2031/meridian-shannon-binding-2026-11-17/SELECTION.md (read-only archive)
breaks_ceilings: []
---

# Meridian–Shannon binding, interior non-identification, and scale-equivariant constructions

**Plain words.** Geometry and normalization alone do not determine an interior probability law or its gradient. A binding is an explicit probabilistic contract relative to fixed `A` that attaches distributions or completions to geometric addresses; a gradient additionally requires choosing what to differentiate, a metric, and regularity. Even knowing the entire exterior density, the boundary trace, `C¹` matching at the cone surface, and every height-slice mass still leaves smooth positive interior densities with opposite radial gradients.

This note distills the conditional theorems and counterexamples from the archived `meridian-shannon-binding-2026-11-17` package (`REPORT.md`, `RESULTS.md`, `SELECTION.md`, `OPERATIONAL-CLOSURE.md`). It adds nothing to `canon/` and does not select a unique binding rule.

## 1. Three distinct meanings of "Shannon binding"

The package separates three coherent constructions that are not automatically equivalent:

1. **Joint probabilistic interpretation.** A declared rule attaches a joint law `P` over configurations relative to fixed `A` and maps addresses `z` to observables `p_z`. No spatial density or inverse problem is required when `P` is supplied directly.
2. **Interior completion.** Exterior laws or boundary traces constrain an interior representation; a conditional kernel, minimum-KL selector, or harmonic graph extension supplies what observations leave open. Different rules are individually coherent and generally yield different interior values from identical boundary data.
3. **Observation-induced distinguishability.** A known channel `K` and law `p` induce a (possibly singular) Fisher quadratic form on a statistical model. Pulling it onto the cone requires an additional address-to-law map and need not reproduce the canonical Euclidean metric.

Retained principle: **binding supplies probabilistic meaning; evidence constrains that meaning; a gradient is a further, specified evaluation.**

## 2. Identifiability and the opposite-interior-gradient obstruction (R1–R4)

**Proposition R1 (fiber criterion; hand proof).** For an admissible model class `𝒫`, accessible observation law `O(P)`, and target interior object `J(P)`, `J` is identified from `O` if and only if `J` is constant on every fiber of `O` (`∃ j` with `J = j ∘ O`). For finite linear maps `O(p) = Kp` and `J(p) = Lp`, this is `Kv = 0 ⇒ Lv = 0` on admissible law differences `v`. Compactness of `𝒫` plus continuity of `O, J` and fiber constancy gives uniform stability (`ω_J(δ) → 0`), without a rate or computational bound.

**Proposition R2 (opposite interior gradients with identical exterior and boundary data; hand proof).** On the unit cylindrical envelope `Ω = { 0 ≤ r ≤ 1, 0 ≤ h < 1, 0 ≤ θ < 2π }` with normalized Euclidean volume `dq = (r/π) dr dθ dh` and `D = 1 − h`, define

```
ψ(r, h) = h (D² − r²)² (r² − D²/4)   for r < D,
ψ(r, h) = 0                         for r ≥ D.
```

For `0 < ε < 1`, the densities `ρ_± = 1 ± ε ψ` satisfy:
- **Positivity & normalization:** `|ψ| ≤ 1`, and for every height `h`,
  `∫_0^D r (D² − r²)² (r² − D²/4) dr = (D⁸/2) ∫_0^1 (1 − t)² (t − 1/4) dt = 0`.
  Thus `ρ_+` and `ρ_-` integrate to `1` and have **identical mass in every height slice**.
- **Exact exterior and `C¹` boundary agreement:** `ρ_+ = ρ_- = 1` on the entire exterior, on `Γ`, and on the base `h = 0`; the factor `(D² − r²)²` makes their first derivatives match across `Γ`, and both are smooth inside `I` (including the centerline).
- **Opposite interior gradients:** Inside `I`, `∂_r ψ = 3 h r (D² − r²) (D² − 2r²)`. At `(r, h) = (1/5, 2/5)`, `∂_r ψ = 0.021504`; with `ε = 1/2`, the radial density derivatives are **`+0.010752` and `−0.010752`**, and the likelihood-score derivatives `±ε ∂ψ / (1 ± ε ψ)` also have opposite signs.

Consequently no exterior-only decoder can identify the sign, regardless of exterior sample size. A maximum-entropy choice selects `ρ = 1`, which is a convention rather than proof that `ψ = 0`.

**Propositions R3–R4 (marginal blindness & local inconsistency; hand proofs).**
- *R3:* On `{−1, +1}^m`, `p_η(x) = 2^{−m}(1 + η ∏ x_i)` (`|η| < 1`) has uniform proper marginals for every `η`, while `E[∏ X_i] = η`. At `m = 3`, `η = ±0.6` share all proper marginals and full entropy, with `TV = 0.6`. Setting `η(h) = ±h/2` yields opposite parity gradients `±1/2` with identical proper marginals at every height.
- *R4:* Three normalized pairwise tables demanding `X = Y`, `Y = Z`, `X ≠ Z` almost surely agree on every singleton marginal yet admit no joint distribution. Acyclic Markov gluing `p*(l, m, r) = p_LM(l, m) p_MR(m, r) / p_M(m)` is unique only under the added condition `L ⟂ R | M`.

## 3. Constructive completions, stability, and metric/derivative limits (R5–R9)

- **Supplied conditional kernel (R5):** Given exterior `p` and kernel `T(i | e)`, `P(e, i) = p(e) T(i | e)` is unique on positive-`p` fibers and obeys `TV(pT, qS) ≤ TV(p, q) + ∑_e q(e) TV(T_e, S_e)`.
- **Minimum-KL completion (R6):** Minimizing `KL(P ‖ q)` subject to fixed exterior marginal `p_E` yields `P*(e, i) = p_E(e) q(i | e)`, importing every unobserved conditional directly from the reference `q`.
- **Harmonic graph extension (R7):** On a finite graph with positive conductances `c_uv`, pinned boundary `B`, and every free component meeting `B`, minimizing `½ ∑ c_uv (f_u − f_v)²` gives a unique normalized probability vector at each node with `‖f − f'‖_∞ ≤ ‖b − b'‖_∞`. It does **not** determine a joint distribution across nodes, and changing conductances moves the interior under fixed boundary data: on `B_0 — U_1 — U_2 — B_1` with `b = (0.2, 0.8)`, unit weights give `(0.4, 0.6)`, while setting the middle conductance to `0.1` gives `(0.25, 0.75)`.
- **Reference/metric dependence & derivative instability (R8):** Changing `dλ' = w dλ` shifts `d log ρ' = d log ρ − d log w` (e.g., uniform `x ∈ [0, 1]` under `u = x + x²` acquires log-density derivative `−2/(1 + 2x)²`). Densities `ρ_n(x) = 1 + sin(2π n x)/n` converge uniformly to `1` while `‖ρ_n'‖_∞ = 2π`. Adding a common second-derivative bound `M` restores stability: `|f'(x) − g'(x)| ≤ 2√(2Mδ)` when `‖f − g‖_∞ ≤ δ`.
- **Channel contraction (R9):** For stochastic `K` and tangent `v`, `∑_y (Kv)_y²/(Kp)_y ≤ ∑_x v_x²/p_x` by Jensen's inequality. A binary symmetric channel of error `ε = 0.49` is invertible with Fisher visibility `(1 − 2ε)² = 0.0004`, amplifying output errors by factor `50`.

## 4. Contraction invariance, conditional self-similarity, and equivariance (S1–S5)

Write `T_c(r, D, θ) = (c r, c D, θ)` (`0 < c < 1`) and `o` for the geometric apex point (distinct from axiom `A`).

- **S1 (constancy vs. ray fields):** If `F(T_c z) = F(z)` for one `c ∈ (0, 1)` and `F(z) → L` as `z → o`, then `F ≡ L`. Dropping the apex-limit requirement allows all-`c` invariant ray fields `F(z) = f(ξ, θ)` (`ξ = r/D ∈ [0, 1)`), e.g., `p_α(r, h) = 1/2 + α(1 − ξ²)²` (`|α| ≤ 1/4`), which is smooth below `o` and `C¹`-glued to `1/2` on `Γ`, with no common apex limit for `α ≠ 0` and Euclidean gradient `|f'(ξ)| √(1 + ξ²) / D` blowing up like `1/D`.
- **S2 (spatial probability collapse):** Any probability measure `μ` on the closed cone `C` with `T_c* μ = μ` satisfies `E_μ[dist(z, o)] = c E_μ[dist(z, o)] = 0`, so `μ = δ_o` (consistent with [`symmetry-and-geometry.md`](symmetry-and-geometry.md) §5).
- **S3 (conditional self-similarity):** Requiring `Law(Z | D ≤ c) = Law(T_c Z)` for all `c ∈ (0, 1]` (with no apex atom) forces `P(D ≤ c) = c^a` (`a > 0`) independent of an arbitrary ray law `ν` on the base disk. Uniform Euclidean volume is only the special choice `a = 3`, uniform ray law; conditional self-similarity does not select it.
- **S4 (scale-equivariant reconstruction):** Given a continuous stochastic semigroup `K_t` and a base section `b(ξ, θ)` at `D = 1`, `p(r, D, θ) = K_{−log D} b(ξ, θ)` is the unique field obeying `p(T_c z) = K_{−log c} p(z)`. The lateral surface `Γ` lies on `ξ = 1` and never meets `ξ < 1` rays, so lateral data cannot replace the base section. With flip channel `(1 − e^{−βt})/2` and `β = 4`, `p_α = 1/2 + α(D² − r²)²` (`|α| ≤ 1/4`) is smooth through the apex, `C¹`-matched to `1/2` on `Γ`, and distinct for `±α`; note that `∇ log[p/(1 − p)]` flips sign with `α` while `∇ KL(Ber(p) ‖ q)` does not.
- **S5 (constitutive projection semigroup):** Given a declared invariant map `τ : X_A → S` and lift `R(x | s)` (`TR = I`, `Π = RT`), `K_t = e^{−βt} I + (1 − e^{−βt}) Π` preserves `Tp` across all scales while damping `(I − Π)p` as `e^{−βt}`.

## 5. Proof versus numerical evidence and limitations

- **Proof status:** Propositions R1–R9 and S1–S5 are proved by hand in the archived `RESULTS.md` and `SELECTION.md`.
- **Checker provenance:** All three archived checkers have been ported into `obelisk-v3/engine/checks_2031/` ([`check_shannon_binding.py`](../../engine/checks_2031/check_shannon_binding.py) — 15 check groups; [`check_shannon_selection.py`](../../engine/checks_2031/check_shannon_selection.py) — 11 check groups; [`check_operational_closure.py`](../../engine/checks_2031/check_operational_closure.py) — 8 exact-rational check groups) and are wired into the maintained strict suite [`check_turn_master_bucket2.py`](../../engine/checks_2031/check_turn_master_bucket2.py) (`python3 tools/check.py --strict`).
- **Limitations:** None of R1–R9 or S1–S5 supplies a physical coupling law, derives a binding from canon, or establishes a cone-specific computational advantage. Whether "gradient" means a graded relation or a derivative, and whether the interior is defined by completion or inferred from an interior-sensitive sensor, remain external design choices.
