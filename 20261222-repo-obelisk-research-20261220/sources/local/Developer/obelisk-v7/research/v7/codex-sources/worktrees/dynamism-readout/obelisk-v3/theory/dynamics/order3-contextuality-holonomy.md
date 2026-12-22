---
title: Order-3 Contextuality, Sheaf Obstruction, Frustration Bit χ & Cycle Holonomy
status: proved-theorem
layer: dynamics
sources:
  - lean/Mathlib/StrandedV1/GapSelection.lean
  - lean/Mathlib/StrandedV1/Polarity.lean
  - engine/quantum/bridge.py
  - engine/constraint_field/verify.py
  - engine/checks_2031/check_closure_rigidity_and_order_kernels.py
  - theory/dynamics/stationary-identifiability-and-loop-sign.md
  - engine/checks_2031/check_mediated_acquisition_and_reflection.py
  - Downloads/obelisk_invariants_report.md
  - OBELISK_ORTHOGONAL_QUANTUM_PASS_20261121.md
breaks_ceilings:
  - order3-non-pairwise
---

# Order-3 Contextuality, Sheaf Obstruction, Frustration Bit `χ` & Cycle Holonomy

Six independent derivations across `obelisk` v1, `obelisk-v2`, `turn-master-1`, and the orthogonal quantum audit meet at order 3, but the six do not use "order 3" in one sense. Rows 1, 2, 5 and 6 concern **statistical** order. Some structure (non-separable 3-variable parity, sheaf obstruction, 3-way synergy, weight-3 stabilizers) is invisible to every 1- and 2-variable marginal of an **unrestricted** distribution. Row 3 concerns the **length of a cycle**: the gauge-invariant sign `χ` of a 3-edge loop. Under a common declared law, such as a Gaussian, that sign is identifiable from pairwise marginals by precision inversion. Row 4 concerns the **composition order** of non-commuting updates. Treat these three senses, and the single-edge response, separately ([`stationary-identifiability-and-loop-sign.md`](stationary-identifiability-and-loop-sign.md) §2).

> [!IMPORTANT]
> **Scope distinction (interaction arity vs. cycle length vs. composition order vs. statistical order):** Pairwise *dynamics* (such as a pairwise Ising triangle $Z = 8\prod_e \cosh J_e(1 + \prod_e \tanh J_e)$ or a pairwise Langevin cycle $Q = k_0 I - B$) **can** carry a frustrated loop $\chi = -1$, a cubic trace term $\operatorname{tr}(B^3) = 6c_{12}c_{23}c_{31}$, and pairwise integral regulation without primitive 3-body interactions. Under one common frozen Gaussian law, $\chi$ is identified from the three pairwise sign-odds by $P = C^{-1}$. That uses pairwise marginals combined under the model. It is not a 3-body probe. What fails at order 2 is (i) separating *unrestricted* distributions that agree on every 1- and 2-variable marginal, and (ii) reading $\chi$ from raw correlation signs without inversion. Precision inversion has its own limits: it returns the *marginal* precision of the observed sites, which a hidden site can sign-reverse, and stationary snapshots do not fix the drift. See [`stationary-identifiability-and-loop-sign.md`](stationary-identifiability-and-loop-sign.md) §§4, 6.

## 1. The Six Converging Order-3 Theorems

| # | Derivation & Source | Exact Mathematical Witness | Why Order 2 (Pairwise) Is Blind |
|---|---|---|---|
| 1 | **Abramsky–Brandenburger Sheaf Contextuality (`ontology_mapping.md` T8–T10)** | Pairwise marginal incidence operator `M_2 : ℝ^{2^3} → ℝ^{12}` on 3 binary footprint variables has `dim(ker M_2) = 1` (the alternating parity vector `(-1)^{x_1+x_2+x_3}`) and nonnegative obstruction `coker_+ M_2 ≠ 0`. | All three pairwise marginals `p(X_1,X_2), p(X_2,X_3), p(X_3,X_1)` can be locally consistent while admitting no global joint distribution `p(X_1,X_2,X_3) ≥ 0`. |
| 2 | **`footprint_interaction` 136-Pair Blind Spot (`obelisk-v2/lab/footprint_interaction/`)** | Two 3-footprint joint configurations differing along `ker M_2` yield **identical readings across all 136 pairwise observables** under linear superposition (`λ = 0`), and separate **only** when a non-commuting / state-dependent Order-3 interaction probe (`λ > 0`) is turned on. | Any linear sum of 1-body and 2-body footprint reads annihilates `ker M_2`. |
| 3 | **3-Site Frustration Bit `χ` & Cubic Loop Scaling (`turn-master-1` `turn_178.md`, `engine/quantum/`)** | On a signed 3-site cycle `(c_{12}, c_{23}, c_{31})`, the gauge-invariant frustration sign `χ = sgn(c_{12} c_{23} c_{31}) ∈ {+1, -1}` enters the partition/trace expansion at cubic order `8 t³ c_{12} c_{23} c_{31}` and is invariant under all `2³ = 8` local `ℤ_2` vertex flips `s_i ↦ g_i s_i`. | Every single edge or 2-edge tree can be gauged to `+1`, so frustration exists only on closed cycles of length `≥ 3`. This is a cycle-length statement, **not** statistical blindness. Under a common Gaussian law, the three pairwise marginals jointly identify `χ` through `P = C⁻¹`. Only raw correlation signs, or marginals with hidden sites, can misread it. |
| 4 | **Non-Abelian Trace-Holonomy Curvature (`obelisk-trace-holonomy-2026-11-14.md`)** | Under sequential footprint updates `H_i, H_j` and readout `R`, non-commutativity enters at Order 3 via the double commutator curvature `-[[H_i, H_j], R] g` (and reflection-memory minimal dimension `m_min = rank(I - Q²)`). | Commuting or 2-step symmetric averages cancel `[H_i, H_j]`. |
| 5 | **Connected-Information `κ_3` & Cell Measure `κ(1, 3)` (`Downloads/obelisk_invariants_report.md` Thm 2)** | For 3-bit XOR parity `U_3 = U_1 ⊕ U_2`, adjacent cells have `κ(1, 2) = κ(2, 3) = 0`, while the spanning cell `(1, 3)` carries `κ(1, 3) = I(U_1; U_3 \| U_2) = 1` bit (`κ_3 = D(p_3 ‖ p_2) = 1` bit). | Pairwise mutual informations `I(U_i; U_j) = 0` for all `i ≠ j`. |
| 6 | **Planar CSS Surface-Code Stabilizers & Stranded v1 `GapSelection.lean`** | Boundary star/plaquette checks have minimum weight `3` (`4` in bulk), and `χ = -1` corresponds to a `ℤ_2` vison flux defect (`theory/lenses/bit-fold-surface-code.md`). | All 1-qubit and 2-qubit Pauli expectations vanish on logical code states. |

## 2. Bidirectional Polarity Loop (`[R-020]`) & Operational Closure

- **Bidirectional polarity (`[R-020]`):** On a frustrated 3-site cycle (`χ = -1`), no static global polarity assignment satisfies all three couplings simultaneously; reading polarity from the environment and acting back transports the frustration defect around the cycle while conserving `χ = -1`.
- **Krylov / Operational Subspace Closure (`OPERATIONAL-CLOSURE.md`):** Under repeated interior–exterior back-and-forth maps `B_a, B_a^⊤`, the accessible subspace grows as `V_{t+1} = span(V_t ∪ B_a^⊤ V_t)` and saturates at `dim(im(G)) = rank(B)` steps (`m_min = rank(I - Q²)` memory modes when partially observed).

## 3. Experimental Scope for `v3` (what each claim needs)

This section replaces the earlier blanket mandate that every relational test use observables beyond 1- and 2-variable marginals. That mandate was too broad: under a common law, a pair's normalized coupling and a three-site loop sign are pairwise-identifiable.

- **Claims of non-separable parity or 3-way synergy** (distinguishing valid global laws that agree on all 1- and 2-variable marginals, rows 2, 5, 6) must use observables or probes beyond pairwise marginals, because the difference lies in $\ker M_2$. By contrast, **sheaf non-extendability / contextuality** (row 1) can already be certified from pairwise marginal data alone whenever the marginal vector falls outside the projection of the nonnegative cone (for example, three binary pairs with uniform single-variable marginals and perfect anticorrelation demand a sum of correlations $-3$, violating the Bell/Fine cycle bound $xy + yz + zx \ge -1$ on common three-spin assignments). In unrestricted distributions, statistics fixed by pairwise marginals are provably blind to differences in $\ker M_2$ (`order3-non-pairwise` in [`DEAD_ENDS.md`](../DEAD_ENDS.md)).
- **Claims about a loop sign `χ`** (cycle length, row 3) may use pairwise data, provided all three sites are acquired under one declared common law, the loop sign comes from precision inversion rather than raw correlation signs, and the claim is stated for the **marginal** precision of the observed set. A claim about the *direct* physical triangle also needs the hidden-site coupling to be excluded or modeled ([`stationary-identifiability-and-loop-sign.md`](stationary-identifiability-and-loop-sign.md) §4). A claim about a *dynamical* interaction loop also needs a fluctuation–response link, lagged data or an intervention (§6 there).
- **Claims about a single relation** (a two-site normalized coupling with fixed endpoint references) need only that pair; a calibrated response coefficient also needs the declared stiffness, temperature, mobility and input/output calibration. Both are under the conditions of [`mediated-relations-and-reflection-memory.md`](mediated-relations-and-reflection-memory.md) §1.10.
- **Claims about composition order** (row 4) need non-commuting operations applied in both orders. They do not need any particular statistical order.
