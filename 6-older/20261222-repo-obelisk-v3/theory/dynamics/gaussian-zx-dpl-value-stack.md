---
title: Gaussian ZX Diagram Pruning, Projective Dictionary Pairs, and Copy-on-Write Value Snapshots
status: conditional-result
layer: dynamics
sources:
  - canon/measurement.md
  - canon/rulings.jsonl#R-027
  - canon/rulings.jsonl#R-038
  - theory/dynamics/quantum-ontology-dictionary.md
  - engine/coherent_bridge/gaussian_zx.py
  - engine/coherent_bridge/value_semantics.py
  - engine/learned_map/dpl_encoder.py
  - lab/wos_dpl_zx_stack/README.md
breaks_ceilings:
  - hand-tuned-domain-coords
  - h1-apex-blindness
---

# Gaussian ZX Diagram Pruning, Projective Dictionary Pairs, and Copy-on-Write Value Snapshots

Three mechanisms sit directly above [`quantum-ontology-dictionary.md`](quantum-ontology-dictionary.md), each doing a distinct classical or quantum job without overlapping claims.

## 1. Typed Gaussian String Diagrams and `O_A` Dead-Write Pruning (`gaussian_zx.py`)

`GaussianBox` and `GaussianDiagram` type the continuous-variable Gaussian operations that `ObeliskSystem` actually runs: coherent displacements `D(delta)`, passive apex evolutions `X(tau, gamma) = e^{-gamma tau} e^{-i tau H_A}`, passive beam-splitter taps `T_b(zeta) = I + (sqrt(zeta) - 1) b b^H`, optical phase shifts `e^{-i theta}`, and terminal homodyne observables `HomodyneEffect(b, phi, zeta)` composed sequentially (`>>`) or in parallel (`@`).

Unlike qubit `PyZX` (which rewrites discrete Clifford+T spiders), `full_gaussian_reduce` applies exact continuous-variable local rewrite rules:

1. **Identity elimination:** drops zero displacements, `tau = 0` evolutions, `zeta = 1` taps, and `2 pi` phase multiples.
2. **Weyl displacement spider fusion:** `D(delta_1) >> D(delta_2) -> D(delta_1 + delta_2)` while tracking the Weyl phase `Im(delta_2^H delta_1)`.
3. **Passive semigroup fusion:** `X(tau_1, gamma_1) >> X(tau_2, gamma_2) -> X(tau_1 + tau_2, (gamma_1 tau_1 + gamma_2 tau_2)/(tau_1 + tau_2))`, cutting matrix-exponential evaluations.
4. **Collinear tap fusion:** `T_b(zeta_1) >> T_b(zeta_2) -> T_b(zeta_1 zeta_2)` when `|<b_1, b_2>| = 1`.
5. **Heisenberg pullback of `O_A` and dead-write pruning:** for declared terminal homodyne questions `{q}`, `observable_subspace` pulls each functional `v_q = sqrt(1 - zeta_q) e^{i phi_q} Pi b_q` backward through all subsequent linear channels (`M^H v_q`) to obtain an orthonormal basis of `O_A = span{Phi_{A,u}^*(v_q)}`. Decomposing a coherent write `delta = delta_{O_A} + delta_{perp}` shows that `delta_{perp} perp O_A` contributes identically zero to every declared terminal homodyne mean and zero to the vacuum covariance, so replacing `delta` with `delta_{O_A}` lowers preparation energy `||delta_{O_A}||^2 <= ||delta||^2` while leaving every declared terminal homodyne distribution unchanged.

## 2. Projective Synthesis/Analysis Dictionary Pairs (`dpl_encoder.py`)

Plain ridge regression maps input features into cone cell coordinates without explicitly suppressing cross-talk onto sibling or unrelated branches. Following Gu et al. (NIPS 2014), `ProjectiveDictionaryPair` learns per-distinction synthesis atoms `D_k` (`||d_{k,j}||_2 <= 1`) and projective analysis operators `P_k` jointly on training data:

`min_{D_k, P_k, A_k} sum_k ( ||X_k - D_k A_k||_F^2 + tau ||P_k X_k - A_k||_F^2 + lam ||P_k X_{~k}||_F^2 )`.

Because `lam > 0` penalizes `||P_k X_{~k}||_F^2` directly, query-time encoding is a single matrix multiply `P x` plus synthesis residual `||x - D_k P_k x||_2` with no iterative `l_1` optimization and zero test-label access.

## 3. Boundary Coercion, Bitmap Token Sets, and Copy-on-Write Snapshots (`value_semantics.py`)

- **Boundary coercion (`coerce_field`):** maps untrusted inputs into immutable `CoercedValue` records carrying Canon reading validity (`Valid`, `Underspecified`, `Absent`), preserving typed non-optional defaults (`JSONHelper` `<--`) and rejecting mutable containers at the boundary (`valsem`).
- **Bitmap token sets (`TokenBitset`):** represents active subsets of `OntologyIndices` as immutable Python `int` bitmasks (`O(1)` copy, bitwise algebra, and popcount).
- **Frozen Copy-on-Write snapshots and `OntologyAtom` (`immer` + `lager`):** `OntologySnapshot` freezes contiguous BLAS `ndarray` buffers (`setflags(write=False)`), canonicalizes `-0.0` before computing a `blake2b` content digest, interns equal states (`s1 is s2`), shares one frozen zero vacuum-`p_cl` buffer among all vacuum components *within* each successor snapshot (`step_snapshot` recomputes `frame` and `mu` and allocates a fresh zero buffer at every step, so no buffer is shared *across* transitions; corrected 2026-12-05 per `reviews/20261203-repository-assessment.md` §4 and `lab/wos_dpl_zx_stack/README.md`), and wraps concurrent updates in a lock-free-read compare-and-swap `OntologyAtom`.
