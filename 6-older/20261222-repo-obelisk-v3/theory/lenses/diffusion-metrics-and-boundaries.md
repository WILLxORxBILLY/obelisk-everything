---
title: Diffusion Metrics, Reversible Measures, and Boundary Classification
status: lens
layer: lens
sources:
  - theory/lenses/symmetry-and-geometry.md
  - theory/lenses/quantum-4d-bridge.md
  - engine/checks_2031/check_missing_history_identities.py
breaks_ceilings: []
---

# Diffusion Metrics, Reversible Measures, and Boundary Classification

Refines the single-sentence near-apex boundary note in [`symmetry-and-geometry.md`](symmetry-and-geometry.md) §5 by making explicit how boundary accessibility depends on the **named generator, metric, and reversible reference measure**.

> [!NOTE]
> **Verification scope:** The cylindrical Laplacian residuals (`A + B log r` and `K_0(π r) sin(π h)`) are checked in [`check_missing_history_identities.py`](../../engine/checks_2031/check_missing_history_identities.py). Petz boundary classifications and Kittle–Kogler hypotheses follow the cited literature and are not Lean-formalized.

## 1. Boundary Classification at `r = 1` (Bloch Radius vs. Obelisk Coordinates)

For qubit-state Petz monotone Riemannian metrics on the Bloch ball (`r ∈ [0, 1)`, distinct from Obelisk's geometric cylindrical `(r, θ, h)` coordinates):
- **Laplace–Beltrami with metric volume measure:** `r = 1` is **reachable** in finite time under the **Bures** and **BKM** metrics, and **exited** under the **maximal** metric.
- **Lebesgue-reversible diffusion:** Changing the reversible measure to Lebesgue makes `r = 1` an **entrance** (inaccessible from the interior) for every Petz monotone metric, because the measure choice shifts the radial drift.
- **Poincaré vs. flat cylinder:** Poincaré hyperbolic diffusion has `r = 1` as a **natural boundary**, whereas flat cylindrical diffusion crosses `r = 1`.

**Harmonic / steady-state & exterior-Bloch limits:**
- On `r > 1`, a source-free stationary diffusion with zero vertical flux and zero radial drift has azimuthal-height mean `A + B log r`, which cannot be simultaneously nonnegative, nonzero, and integrable on `r > 1`; Dirichlet ends permit decaying Bessel modes `u = c K_0(π r) sin(π h)`.
- The von Neumann entropy integrand is meaningless for `r > 1` because the corresponding `2 × 2` Bloch matrix is not positive semidefinite.

## 2. Scope of Contraction-Dimension Theorems (Kittle–Kogler)

Kittle–Kogler overlap-dimension bounds allow **contraction on average** (including expanding similarities in an iterated function system) rather than requiring every individual map to be strictly contractive. Mirror-only dynamics and singular dephasing fail more specific non-degeneracy / contraction-on-average hypotheses of that theorem rather than merely failing strict pointwise contractivity.
