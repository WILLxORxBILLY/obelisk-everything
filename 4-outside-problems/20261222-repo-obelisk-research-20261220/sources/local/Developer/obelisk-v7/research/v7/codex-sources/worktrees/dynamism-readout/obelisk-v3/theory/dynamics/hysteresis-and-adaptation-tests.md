---
title: Hysteresis Representation Tests, Pairwise Integral Regulation, and Equilibrium Counts
status: conditional-result
layer: dynamics
sources:
  - theory/dynamics/noisy-memory-contract.md
  - theory/dynamics/mediated-relations-and-reflection-memory.md
  - engine/checks_2031/check_missing_history_identities.py
  - lean/Mathlib/ObeliskMathlib/HysteresisRegulator.lean
breaks_ceilings: []
---

# Hysteresis Representation Tests, Pairwise Integral Regulation, and Equilibrium Counts

Collects three recoverable dynamical-memory results and states their exact assumptions so they are not over-interpreted as microscopic physical identification.

> [!NOTE]
> **Verification scope:** The 2-variable regulator's unique equilibrium, characteristic polynomial, and negative-real-part roots are Lean (`HysteresisRegulator.lean`) and checked on the engine-side identity script. The origin of the coupled 2-patch field has Jacobian determinant `1 − w²`, also Lean, so for `w = 2` that critical point has index `-1`. The two nonzero roots and the index sum `+1` are the numerical check in [`check_missing_history_identities.py`](../../engine/checks_2031/check_missing_history_identities.py), not a Lean proof. Mayergoyz (1986), the Hirono–Gupta–Khammash network theorem, and Poincaré–Hopf are cited with their hypotheses and are not formalized here.

## 1. Mayergoyz (1986) Preisach Representation Test

Under Mayergoyz's input–output assumptions for the classical scalar Preisach model, an input–output map admits a representation as a superposition of independent rate-independent two-state relays if and only if:
1. **Wiping-out:** a larger input extremum erases the memory of all smaller prior extrema; and
2. **Congruency:** minor hysteresis loops between the same two input extrema have the same shape (up to vertical shift) regardless of prior history.

**Scope & caveats:** Wiping-out and congruency test *compatibility with the specified rate-independent relay representation*. Failure can be caused by rate dependence (such as Model B's finite relaxation rate under fast drives), shifting thresholds, additional inputs, stochastic noise, or readout nonlinearity — **failure does not by itself prove that physical cells interact**. Conversely, passing does not uniquely identify geometric cell heights `(b_i, a_i)` with relay thresholds without a declared scalar drive and threshold encoding.

## 2. Pairwise Integral Regulation & Two-Copy State Test (Hirono–Gupta–Khammash 2023)

Robust perfect adaptation to constant disturbances forces an internal error-integrating structure under the network and steady-state hypotheses of Hirono, Gupta, and Khammash (2023) (note that in general reaction networks, integrator coordinates can involve output or external species rather than an autonomous hidden controller).

**Direct proof that pairwise coupling suffices (no 3-way coupling required):** Consider the 2-variable linear system with pairwise links ($a, b, k > 0$):
$$\dot y = -a y + b z + d, \qquad \dot z = k(r - y).$$
For every constant disturbance `d`, and every `b ≠ 0`, `k ≠ 0`, the unique equilibrium has `y_* = r` and `z_* = (a r − d)/b` (**Lean** `equilibrium_unique`). The Jacobian determinant `det(λI − J)` equals `λ² + aλ + bk` (**Lean** `charpoly`). Every complex root of that quadratic has negative real part when `a > 0` and `bk > 0` (**Lean** `quad_root_neg_re`). Positivity of `a, b, k` is what the note uses; the root bound needs only `a > 0` and `bk > 0`. This is a 2×2 calculation. It shows pairwise coupling can carry integral regulation. It does not prove that the quartic-potential coactivity law in [`noisy-memory-contract.md`](noisy-memory-contract.md) is an integral controller.

**Two-copy probe protocol:** Settling two copies under different constant loads until their visible outputs match and then applying one shared probe tests whether the visible output is a sufficient state description; distinct responses demonstrate hidden state, without by themselves distinguishing additive hidden state from a changed constitutive operator.

## 3. Hopf–Lefschetz Odd Equilibrium Count & Coupled-Patch Counterexample

Let $\dot x = f(x)$ be a smooth vector field on a compact convex trapping region $\Omega \subset \mathbb{R}^n$, strictly inward on $\partial\Omega$, with finitely many isolated nondegenerate equilibria. By the Poincaré–Hopf / Lefschetz index theorem,
$$\sum_{f(x_*)=0} \operatorname{sgn}\det[-Df(x_*)] = 1,$$
so the total number of nondegenerate equilibria is **odd**. In particular, two hyperbolic sinks (each contributing $+1$) force at least one additional unstable equilibrium (such as the $z = 0$ saddle between $z = \pm 1$ in [`noisy-memory-contract.md`](noisy-memory-contract.md), though in $n > 1$ dimensions the unstable equilibrium need not lie on the straight line between the sinks, and changing parameters can break the trapping or nondegeneracy hypotheses).

**Coupled-patch counterexample:** A 1D isolated patch requires a self-reinforcing loop for multistability, whereas two patches coupled by a mutual positive feedback cycle can exhibit multiple equilibria even when neither patch has a positive self-loop (consistent with Thomas's full-network positive-circuit requirement). For `ẋ = −x + w tanh y`, `ẏ = −y + w tanh x`, the Jacobian at the origin is `[[−1, w], [w, −1]]` and its determinant is `1 − w²` (**Lean** `origin_patch_det`). For `w > 1` that determinant is negative. The two nonzero roots at `w = 2`, their indices, and the sum `+1` are the numerical check, not Lean.

*(Provenance note: the reported 11-vs-7 equilibrium count on a lopsided 4-cell example remains pending until the original 4-cell equations are recovered.)*
