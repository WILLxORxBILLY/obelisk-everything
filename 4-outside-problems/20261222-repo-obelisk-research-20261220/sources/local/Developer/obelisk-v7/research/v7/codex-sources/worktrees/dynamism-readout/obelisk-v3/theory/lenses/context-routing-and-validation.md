---
title: Context Routing, Spectral Absolute-Value Fold, and Shared Validation
status: conditional-result
layer: lenses
sources:
  - engine/checks_2031/check_local_validation_certificate.py
  - engine/checks_2031/check_observation_strategy_lens.py
  - engine/checks_2031/check_organization_observation_bridge.py
  - engine/checks_2031/check_shared_validation_economics.py
  - theory/DEAD_ENDS.md
breaks_ceilings: []
---

# Context routing, spectral absolute-value fold, and shared validation

Conditional archive distillation of the `turn-master-1/history/CODEX_SHARES/crypt/2031/` results (none of these constructions is canon or establishes a `45°` cone-specific computational advantage).

## 1. Spectral absolute-value fold and offset recovery

For `M = D I + r Q_θ` (eigenvalues `D ± r`), taking the spectral absolute value `(max, min)` leaves a one-bit branch `B = 1[D > r]` with `H(B | F) ≤ 1` bit and uniform-cylinder posterior `q(B = 0 | F) = u / (u + v)`; knowing a point is exterior already fixes the branch. Reading `L_δ = tr|M + δ I|` with `0 < δ < min(u − v, 1 − u)` and noise `< δ/2` gives `L_δ − L₀ = 2 δ` on the interior and `0` on the exterior, while storing only `|M|` or using swap-invariant queries cannot recover `B`.

## 2. Routing with zero marginal mutual information

- **Address-then-payload:** For uniform `J ∈ {1, …, 2^k}` and independent fair bits `V_j` with `Y = V_J`, `I(J; Y) = 0`, yet adaptive reading (`J` then `V_J`) uses `k + 1` queries vs `k + 2^k` nonadaptive (`2` vs `5` at `k = 2`, where greedy `I(V_i; Y) ≈ 0.045566` bits reaches only `5/8` accuracy). Parity `V_1 ⊕ … ⊕ V_k` has zero adaptive saving.
- **Passive readout frontier (`C*(a)`):** On the 5-bit selector task `Y = U` if `S = 0` else `V` with selector cost `a`, `I(S; Y) = 0` while optimal zero-error expected cost is `C*(a) = min{1 + a, 2 + a/2}`, switching at `a = 2`.
- **384-trial tie (`context-routing-quotient-tie`):** In `observation-strategy` (`check_observation_strategy_lens.py`), the ray quotient `z = r/D` tied the ordinary ratio (`11.9219` episodes, `100%` held-out accuracy, runtime cost `D/16` vs `24.6563` unpooled at cost `D`), rebinding unobserved scale scored `50%`, and folding reciprocal rays capped accuracy at `75%`.

## 3. Shared validation, local certificates, and scope soundness

- **Local validation certificate (`check_local_validation_certificate.py`):** Checking output `j` on all `2^{k_j}` local assignments of its `k_j` inputs certifies global equality (`65,536` learned/actual pairs, `122,880` repair cases), whereas an unrestricted exception (state `15`) passes all `8` local audits while violating locality.
- **Shared validation (`check_shared_validation_economics.py`):** `280` hypergeometric miss-counting cases, `54` unobserved exception witnesses, and `198` partial-probe / repair-conservation cases show that an unqueried exception cannot be excluded without distributional coverage.
- **Organization-observation bridge (`check_organization_observation_bridge.py`):** Over `GF(2)`, linear queries identify `b x` iff `b` lies in their span; logs of a constant-action policy cannot identify unused actions.
