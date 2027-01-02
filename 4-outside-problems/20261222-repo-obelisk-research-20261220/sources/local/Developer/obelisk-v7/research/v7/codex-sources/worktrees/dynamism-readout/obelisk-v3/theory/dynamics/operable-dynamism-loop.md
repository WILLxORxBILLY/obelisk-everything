---
title: Operable Dynamism Loop (Adopted L2 / L3 / D)
status: candidate-model
layer: dynamics
sources:
  - canon/measurement.md
  - canon/rulings.jsonl#R-041
  - canon/rulings.jsonl#R-042
  - canon/rulings.jsonl#R-045
  - canon/rulings.jsonl#R-046
  - theory/measurement-candidates.md
  - theory/acquisition/small-gap-ratio.md
  - engine/coherent_bridge/l3_mpc.py
  - engine/coherent_bridge/obelisk_system.py
breaks_ceilings: []
---

# Operable dynamism loop

**Plain finding.** Canon now names numbers the run can use. Declare `A` and `Q⋆`, evolve under a concrete `H`, and `D = L2 · (1 − L3)` is live (`[R-046]`). Acquisition already bounds the two-port cost (`R ≤ 1 + η²` on `0 ≤ η ≤ 2√2` in every finite dimension).

## 1. Adopted forms (canon 3.3–3.5)

```
Q_used = η = Tr(R),     Q_capacity = Q⋆ > 0 declared with the system,
L2 = Q_used / Q⋆  (clip at 1),
1 − L3 = m_dyn(ρ) · p_pur(ρ) · κ_conn(p_X)   (C_H vs running H),
D = L2 · (1 − L3).
```

Without declared `Q⋆`, `L2` and `D` are Underspecified / Missing-input. `L3` has no value when `L2 = 0`.

## 2. Stasis is relative to the dynamics that actually run

Canon 3.4 counts *stasis* as inability to change **under the dynamics**. Motion uses

```
C_H(ρ) = S(𝒟_H(ρ)) − S(ρ)
```

The engine records the effective Hermitian generator for motion after propagation. `evolve` uses its supplied `H` or the default bridge / `H_A`. A constitutive step uses its supplied `H` or zero for a passive step. For motion, the engine removes a scalar energy offset before projecting a supplied generator onto the active space and before diagonalization. Checkpoints persist the motion basis and the declared excitation capacity so the next readout uses the same generator and normalization after restore. The default numerical grouping tolerance is relative to the centered spectral span, so ordinary small but resolvable gaps contribute to motion.

## 3. Connectivity method

`κ_conn` multiplies the largest spatial covariance eigenvalue by the mean-zero weighted Rayleigh infimum. The engine estimates the infimum with finite-energy angular–radial Galerkin modes. In the checkerboard fixture the nodal trenches resolve below a smooth fill.

## 4. Loop with acquisition

1. Declare `A` and `Q⋆`.
2. Evolve under a concrete `H`.
3. Read `D` (and the three `L3` factors).
4. When the next task is the stationary calibrated full-pair acquisition of [the acquisition theorem](../acquisition/small-gap-ratio.md), use its separate overhead bound `≤ 1 + η²` below threshold (or `< η² + 2` unrestricted).

No claim that maximizing `D` is identical to minimizing Fisher overhead. Both halves are numbers the run can use.

## 5. Read the prepared state

`D` is an instantaneous reading of the current state under the recorded running generator. Unitary evolution under `H` changes the spatial density. A short evolve can smear a fragmented footprint into something more connected. To score a prepared configuration, record `H` with `evolve(u=0)` or read immediately after preparation. The [legacy cell-span probe](../../lab/operable_dynamism_probe/results.json) uses this protocol with `reference=None` and `H=L`. The separate [apex-reference probe](../../lab/operable_dynamism_probe/apex_results.json) uses the same prepared readout with a declared `ApexReference` and `H=H_A`. Its finite-time propagation control is reported separately from the prepared scores.

## 6. What is not claimed

- A formula for `Q⋆` beyond “declared positive capacity for this system.”
- That bare `L` and the running generator always agree.
- That `D` is a finite-sample stopping rule.
- That `D` is invariant along a trajectory (it is not; that is the point of a live reading).
