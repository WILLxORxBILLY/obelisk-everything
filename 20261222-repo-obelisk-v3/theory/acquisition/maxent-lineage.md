---
title: Maximum Entropy Lineage (Jaynes 1957 to 2026) & Remedies for Obelisk
status: conditional-result
layer: acquisition
sources:
  - obelisk-v2/research/maxent-lineage.md
  - theory/acquisition/complement-and-seams.md
  - theory/DEAD_ENDS.md
breaks_ceilings:
  - exact-moment-maxent-overfit
---

# Maximum Entropy Lineage & Remedies for Obelisk

Distilled from the 230-paper OpenAlex-verified literature synthesis (`obelisk-v2/research/maxent-lineage.md`, 2026-11-17). Maps every Obelisk information construct onto its exact statistical/ML lineage and lists published cures for Obelisk's recorded empirical failure modes.

## 1. The master variational identity

Nearly the entire 70-year lineage (Jaynes, Csiszár, Amari, IBM/Renaissance MaxEnt NLP, CRFs, AdaBoost, Sinkhorn/OT, Schrödinger bridges, SAC, RLHF/DPO) is an instance of the Gibbs / Donsker–Varadhan variational principle:

`p*(x) = argmax_p { E_p[s] - β · KL(p ‖ q) } = q(x) exp(s(x)/β) / Z`,

or under linear moment constraints `E_p[f] = c` (Csiszár I-projection):
- **Duality:** I-projection = MLE in the exponential family through `q`;
- **Derivatives:** `∇Λ = E_p̃[f] - E_p[f]` (moment residual), `∇²Λ = -Cov_p[f]`;
- **Pythagorean identity:** `D(p ‖ q) = D(p ‖ p*) + D(p* ‖ q)`.

## 2. Exact mapping of Obelisk constructs to published lineage

| Obelisk Construct | Exact Lineage Equivalent |
|---|---|
| Cell weights `w_{ij}` (conditional PMI), `p(x) = ∏ p_i(x_i) exp(Σ w_{ij})` | Log-linear / exponential-family model |
| Gluing law `q = p(L, M) p(M, R) / p(M)`, `KL(p ‖ q) = I(L; R \| M)` | Markov I-projection; chained seams = discrete Schrödinger bridge / iterative Markovian fitting |
| Order hierarchy `p_q`, `κ_q = D(p_q ‖ p_{q-1})` fit by IPF | Amari hierarchical decomposition / Schneidman connected information / Sinkhorn scaling. The endpoint-restricted case, where the sum of `κ_q` is one spanning cell, including laws with exact zeros, is in [`shannon-seams-and-maxent-hierarchy.md`](shannon-seams-and-maxent-hierarchy.md) §4. The hierarchy that matches every marginal of order `≤ q` decomposes total correlation instead. |
| Exponential tilt `p_λ = p_0 exp(λ F - ψ(λ))` | Kelly growth loss / Hansen–Sargent robustness / option-implied density |
| Prefix-transformed Ising interval family with `ℓ_1` logistic regression | Ravikumar–Wainwright–Lafferty `ℓ_1` Ising structure learning (`ℓ_1` penalty ⇔ box constraints) |
| Context-selected binding portfolio | Prediction with expert advice (Hedge / Bayesian model averaging); finite-model guarantees and obstructions in [`entropy-binding-portfolio.md`](entropy-binding-portfolio.md) |

## 3. Published remedies for Obelisk's recorded failures

| Recorded Obelisk Failure (`v2`) | Published Lineage Cure |
|---|---|
| **1. Sensitivity blow-up `1 / λ_min(Cov f)`** under near-collinear features | Add Gaussian `ℓ_2` prior (Chen–Rosenfeld 1999): Hessian becomes `Cov f + Σ⁻¹`, capping sensitivity at `max σ_j²` (quadratic constraint slack). |
| **2. Readout noise & pseudo-replication** in exact moment matching | Use `ℓ_1` box constraints `|E_p f_j - E_p̃ f_j| ≤ β_j` (Dudík–Phillips–Schapire 2004/2007) with `β_j ~ σ̂_j / √N` so measurement noise lives inside the projection. |
| **3. Basis / witness blindness** (prefix transform hides raw pair; parity orthogonal to witness menu) | Induce over an overcomplete multi-basis dictionary (Della Pietra 1997). Honest limit: no gain-based search finds parity absent from its candidate pool. |
| **4. Non-closure under marginalization** (star hub induces 4-body term) | Expected (exponential families are not closed under marginalization). Either introduce latent nodes (RBM/HMM) or report the residual explicitly as connected information `κ_q`. |
| **5. Portfolio selection overhead** (Hoeffding fails under unbounded log loss) | Replace validate-then-select with Bayesian / exponential-weights mixture (Hedge at `η = 1`): exact cumulative regret `≤ log M` with NO bounded-loss assumption (or fixed-share Hedge under regime shift). |
| **6. Slow iterative scaling (GIS/IIS)** with overlapping features | Fit via L-BFGS / OWL-QN (Malouf 2002; Andrew–Gao 2007) or log-domain Sinkhorn (Peyré–Cuturi 2019). |
| **7. Self-training entropy collapse** | Monitor temperature `β` explicitly (2025–26 reasoning-RL entropy collapse: self-fed policies sharpen monotonically without adaptive entropy control). |
