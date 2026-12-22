---
title: Trace Holonomy and Linear-Release Boundary Memory
status: conditional-result
layer: dynamics
sources:
  - theory/dynamics/mediated-relations-and-reflection-memory.md
  - theory/dynamics/order3-contextuality-holonomy.md
  - turn-master-1/history/CODEX_SHARES/min/record/files/notes/obelisk-trace-holonomy-2026-11-14.md
  - turn-master-1/history/CODEX_SHARES/min/record/files/notes/obelisk-boundary-memory-v2-2026-11-16.md
breaks_ceilings: []
---

# Trace holonomy and linear-release boundary memory

Conditional archive synthesis from `turn-master-1/history/CODEX_SHARES/min/`. Neither mechanism is canon; both specify how a configuration-returning excursion (`q(x₁) = q(x₀)`) can leave trace `z` that alters a later probe or release without invoking the `45°` cone geometry.

## 1. Smooth trace holonomy (`obelisk-trace-holonomy-2026-11-14.md`)

On an admissible window, `q(x₁) = q(x₀)` forces any endpoint reading of the configuration gap `g(x) = G(q(x))` to vanish (`V((t₀, t₁]) = 0`) without implying `x₁ = x₀`. For a smooth deterministic local sector `x = (q¹, …, qᵐ, z¹, …, zᵏ)` with trace-transport controls `H_i = ∂_{q^i} + ∑_α Γ_i^α ∂_{z^α}` and subsequent probe `P` of strength `δ` driven by `R`, a small closed rectangle of sides `ε, η` shifts trace by `± ε η F_{ij} + O(|ε η|(|ε| + |η|))` (while `[H_i, H_j] g = 0`), and the probe-induced gap contractions `D_± = g(x) − g(P x_±)` satisfy

```
D_+ − D_- = 2 ε η δ · H_{ij;R} + O(|ε η δ|(|ε| + |η| + |δ|)),
H_{ij;R} = −[[H_i, H_j], R] g.
```

The observable coefficient is trace-coordinate invariant (transport curvature of trace over configuration space, not cone curvature).

## 2. Linear-release observability (`obelisk-boundary-memory-v2-2026-11-16.md`)

In an invariant finite-mode sector with expressed coordinates `y ∈ ℝⁿ`, hidden response coordinates `z ∈ ℝᵐ`, affine gap `g = g₀ + cᵀ y`, and release dynamics

```
d/dt [δy; δz] = M [δy; δz],        M = [[F, B], [0, A]],
```

set `E = [0; I_m]`, `H = [cᵀ, 0]`, `d = n + m`, and unobservable subspace

```
N = ⋂_{k=0}^{d−1} ker(H M^k E).
```

By Cayley–Hamilton and analyticity of `t ↦ H exp(t M) E w` (whose first terms are `H E = 0`, `H M E = cᵀ B`, `H M² E = cᵀ(F B + B A)`), an actual write difference `w` changes the gap path during a nonempty open release interval **if and only if** `w ∉ N` (equivalently, `W ⊄ N` for the span `W` of writable differences; corrected in steering turn 176 to `(D − D) ∩ ker L ⊆ N` when distinguishing pairs of actual writes rather than linear combinations).

- **Positive relay witness:** binary hidden mode `m ∈ {0, 1}` with thresholds `±1/2`, release `q̇ = κ(m − q)` (`κ > 0`), and gap `g(q) = g_* + q`. Excursion `0 → 3/4 → 0` returns `q = 0` with `m = 1`, giving `q_ref(t) = 0` vs `q_loop(t) = 1 − e^{−κ t}` (`F = −κ`, `B = κ`, `A = 0`, `c = 1`, `cᵀ B w = κ ≠ 0`).
- **Scope limits:** Uses no `45°` arms or meridional swap, does not give finite-noise detectability or a prechosen sample-time lower bound, and `B ≠ 0` alone is insufficient if writable differences land in `N`.
