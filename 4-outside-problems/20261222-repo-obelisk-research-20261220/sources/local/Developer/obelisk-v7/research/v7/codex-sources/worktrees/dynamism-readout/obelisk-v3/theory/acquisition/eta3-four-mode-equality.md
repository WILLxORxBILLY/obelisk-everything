---
title: Exact Four-Mode Full-Pair Equality at Spectral Diameter Three
status: proved-theorem
layer: acquisition
sources:
  - theory/acquisition/eta3-three-mode-certificate.md
  - reviews/20261124-eta3-three-mode-certificate.md
  - reviews/20261124-four-mode-insertion-and-cost.md
  - reviews/20261124-eta3-four-mode-equality-audit.md
  - engine/coherent_bridge/verify_eta3_three_mode.py
  - engine/coherent_bridge/certificates/eta3_four_mode_equality/README.md
  - Downloads/obelisk-eta3-full-pair-F4-equals-F3.zip (SHA-256 bfd6baa5d25beb5cdfbc6cd4be904dc733cd522b053eec040edd2fb5d191ff8a)
breaks_ceilings: []
---

# Exact four-mode full-pair equality at spectral diameter three

**Theorem (hand proof + rational/outward-interval certificates).** At spectral diameter `η = 3`, the four-mode and three-mode full-pair maxima coincide exactly:

```
F₄(3) = F₃(3) = Q*,        10.001174053854020 < Q* < 10.001174053854021.
```

Equality is attained **only** by the stationary three-mode generator and ports (from [`eta3-three-mode-certificate.md`](eta3-three-mode-certificate.md)) together with an unused fourth generator eigenline, modulo the established symmetries. The fourth mode's centered energy may lie anywhere in `[−3/2, 3/2]`, including at an occupied energy.

This closes the open fixed-gap comparison `F₄(3)` vs. `F₃(3)` left open by the Sharp review closeout ([`reviews/20261124-sharp-acquisition-closeout.md`](../../reviews/20261124-sharp-acquisition-closeout.md)) and supersedes the intermediate upper bounds `10.010142982161`, `10.00161`, `10.0015`, `10.001426`, and `10.001416`.

## Structure of the proof

1. **Zero-response face (`q = 0, d = b`):** Using the shared real-vector generator pencil budget `K_p + K_0 ⪯ f I` (`f = 9/4 − y²`) and the exact stationary multipliers on the contact rectangle (exterior rationals outside), every completion on the `q = 0` face satisfies `(R − Q) den ≤ O + f λ − 0.80 ‖J_0‖² − Q(j − t τ)²/(4 τ)`. Equality forces `J_0 = 0` and `G_34 = 0`, leaving an unused fourth eigenline (`face_theorem.md`, `face_sharp.py`, `face_dual.py`, `face_metric_bridge.py`).
2. **Positive-`q` exclusion and negative-`q` band (`nonzero_curvature.py`, `nonzero_tangent.py`, `nonzero_signed.py`):** Exact Hessian curvature `H ⪯ −6 I` on 64 boxes (`⪯ −diag(30, 7)` on the contact rectangle) and tangent derivative bounds exclude `q > 0` on the full localization box and localize any surviving non-face contender to the open negative sector `p < q < 0` with `a = −p = (b + d)/2 < 0.01025`, `c = −q = (b − d)/2 > 0`.
3. **Three-step contradiction on the negative sector (`negative_normalized.py`, `negative_normalized_alt.py`):**
   - **Order-`ac` simultaneous score budget:** Using the *same* stationary multiplier in both diagonal Schur equations cancels the term linear in `q`. With `e` the maximizing anchor direction, `n` its real orthogonal complement, `J_s` the two generator columns, and `σ = 9/4 − y² − ∑_s |eᵀ J_s|²`, every contender with `R ≥ Q*` must satisfy
     ```
     3.5 σ + 1.7 ∑_s |nᵀ J_s|² ≤ 117 a c.
     ```
   - **Phase forcing in the normalized Schur Gram:** Diagonal weak-port unitaries make the normalized `e`-components `α_a, α_c` nonnegative real. The two exact diagonal equations and score budget force `α_a, α_c > 1.55` and `|Re M_ac| > 0.94` for `M_ac = −i d G_34 / √(a c)`, forcing an imaginary component of `G_43` that no real diagonal entry can cancel.
   - **Incompatible bounds on the same normalized coupling quantity:** Testing `0 ⪯ L = h² I − G² ⪯ h² I` (`h = 3/2`) on `(e, 0, 0)` uses both PSD pencils on the same four real diagonals without inverting any PSD pivot (singular completions included). Setting `W = √a α_a |Im G_43| = (a/d) √c α_a |Re M_ac|` gives the incompatible bounds
     ```
     W² / ((a / d)² c) < 1.563659      vs.      W² / ((a / d)² c) > 2.122849,
     ```
     excluding every remaining negative-sector configuration with `R ≥ Q*`. An independent alternate orientation (`negative_normalized_alt.py`) yields `13.90776 > 11.06578`.

## Verification and audit provenance

- **In-repo replay bundle:** [`engine/coherent_bridge/certificates/eta3_four_mode_equality/`](../../engine/coherent_bridge/certificates/eta3_four_mode_equality/README.md) (unpacked verbatim from `obelisk-eta3-full-pair-F4-equals-F3.zip`, SHA-256 `bfd6baa5d25beb5cdfbc6cd4be904dc733cd522b053eec040edd2fb5d191ff8a`).
- **Independent audit:** [`reviews/20261124-eta3-four-mode-equality-audit.md`](../../reviews/20261124-eta3-four-mode-equality-audit.md) (**PASS**; companion archive `obelisk-eta3-F4-equals-F3-independent-audit-PASS.zip`).
- **Live replay receipt:** All 5 scripts in `FINAL-REPLAY.txt` (`nonzero_curvature`, `nonzero_tangent`, `nonzero_signed`, `negative_normalized`, `negative_normalized_alt`) are automatically executed with assertions enabled by [`engine/coherent_bridge/test_eta3_four_mode_equality.py`](../../engine/coherent_bridge/test_eta3_four_mode_equality.py) (~2 s, discovered by `python3 tools/check.py` and `--strict`).
- **Scope limits:** This is an algebraic proof with replayed rational and outward-interval certificates, not a Lean 4 formalization. It settles `F₄(3) = F₃(3) = Q*` for the full-pair objective at `η = 3`; `F_n(3)` for `n ≥ 5` and the contrast-only optimum at `η = 3` are separate questions.
