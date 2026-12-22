---
title: Gaussian Coherent-Mixture Field State (m, P_cl), Passive Ports with Exact R-026 Silence, Coherent Writes, Unresolved-Mode Memory, and sqrt(w_j) Continuum Weights
status: candidate-model
layer: dynamics
sources:
  - Will, 2026-11-22 (supplied "Obelisk continuum state and feedback architecture", §§4, 5, 8, 9, 20, 21)
  - engine/coherent_bridge/obelisk_system.py
  - engine/coherent_bridge/test_obelisk_system.py
  - lean/Mathlib/ObeliskMathlib/CoherentMixture.lean
  - theory/dynamics/smooth-profiles-and-paired-code-interface.md
  - theory/dynamics/reciprocal-observer.md
  - Glauber 1963 (coherent-state representation); Wittmann et al. (weak optical filtering); Alicki (reduced bosonic field states)
breaks_ceilings:
  - unactivated-cell-writes
---

# Gaussian Coherent-Mixture Field State and Passive-Port Feedback

**Plain words.** The state `ObeliskSystem` carries is now a mixture of coherent field states. It is described by two things: a mean amplitude `m`, which keeps sign and phase, and the full real covariance `P_cl` of the classical uncertainty about the amplitude. Four things follow:

1. A reading is a weak tap on one port, built as a beam splitter. Conditioning on it is exact, and the field keeps a vacuum noise floor, so no update can break the uncertainty bound.
2. A port carrying no activity is untouched by its reading, exactly, with no cutoff. This is R-026 coming from the instrument itself.
3. A write is a coherent push of the mean, and it changes the activity by `2 Re⟨m, f⟩ + ‖f‖²`. That change can be negative.
4. Sample sites carry weights `√w_j`, so refining the grid stops changing the operators.

This fixes the live sign bug, where the code took `evecs[:, -1]` after any instrument. It also fixes the two objections raised against the earlier proposals: Perplexity's Heisenberg critique, and the caveat that the covariance had to be forced back to circular after each reading. None of this is canon.

**Proof status.**

| Item | Support |
|---|---|
| §1 `R = m m† + C ⪰ 0`; vacuum floor `V_phys = I/2 + P_cl ≥ I/2` (Loewner, positive definite, quadratic form) | **Lean-checked**: `state_posSemidef`, `vphys_sub_half`, `vphys_posDef`, `vphys_quadratic_floor` |
| §1 moment identities (`C` and `Z` from `P_cl`), `V_phys` as the coherent-mixture covariance, the `±s` / `±is` example | Hand proof; `test_vphys_stays_above_vacuum_after_repeated_observations_and_evolutions` |
| §2 Joseph posterior `⪰ 0` for every gain, and after the tap `T P⁺ Tᵀ ⪰ 0` | **Lean-checked**: `joseph_posSemidef` (matrix form), `joseph_rankOne_posSemidef`, `conj_posSemidef`, `joseph_then_tap` |
| §2 tap `T_e = I + (√ζ − 1) b b†`: `T_e† T_e = I − (1 − ζ) b b† ≤ I` for unit `b`, `0 ≤ ζ ≤ 1` | **Lean-checked**: `tap_gram`, `tap_contraction` |
| §2 silence, complex form: `⟨b, R b⟩ = |⟨b, m⟩|² + ⟨b, C b⟩`; `⟨b, R b⟩ = 0 ⇒ ⟨b, m⟩ = 0, C b = 0`; then `T_e m = m` and `T_e C T_e† = C` for every tap coefficient | **Lean-checked**: `port_intensity_eq`, `port_silence`, `tap_fixes_mean`, `tap_fixes_cov`, `silent_gain` |
| §2 that the Kalman mean and Joseph covariance are the exact Gaussian posterior; the real-quadrature form of silence used in the engine (`P_cl` kills the real span of `b`, `ib`) | Hand proof (standard Gaussian conditioning); `test_exact_zero_update_and_disturbance_at_zero_port_intensity` |
| §3 displacement identity `η' − η = 2 Re⟨m, f⟩ + ‖f‖²`; along the mean `(2a + a²)‖m‖²` (destructive for `−2 < a < 0`) | **Lean-checked**: `write_trace`, `write_identity`, `write_along_mean`; also `test_coherent_write_activity_identity_including_destructive_interference` |
| §4 phase routing through rotated `P_cl` | Hand proof; `test_real_reading_routes_into_phase_through_rotated_covariance` |
| §5 unresolved-mode memory kernel `𝒦(τ) = V e^{−iK_m τ} V†` | Derivation (linear model), not Lean-checked; `ObeliskSystem.memory_kernel`, checked against the exact resolved trajectory to `1e-5` in `test_memory_kernel_reproduces_resolved_dynamics` |
| §6 `√w_j` weights, split invariance; cross-resolution transfer | Hand proof; `test_continuum_refinement_is_stable_with_sqrt_weights`, `test_refine_cells_carries_mixture_across_resolutions`. Erasure accounting is `retained_add_erasure`. `transfer_contraction` is the full column-rank case `F†F = I`. The rank-deficient case the engine checks, `Π − T†T ⪰ 0` for partial isometries `F†F = Π`, is `transfer_contraction_on_support`. Lean does not include the quadrature weights; the engine applies this in the weighted inner product (`field_transfer`) |
| Sign carried through evolve, adapt, refinement and reads | `test_sign_preserved_across_evolve_adapt_and_sequential_port_reads`, `test_refine_cells_carries_mixture_across_resolutions` |

The Lean theorems are in [`CoherentMixture.lean`](../../lean/Mathlib/ObeliskMathlib/CoherentMixture.lean): 23 theorems, 0 `sorry`, only the three standard axioms (`propext`, `Classical.choice`, `Quot.sound`), enforced by `Audit.lean`. They are finite-dimensional matrix algebra. Gaussian conditioning, coherent states, Fock space and the beam-splitter dilation are not formalized. The tests are in [`test_obelisk_system.py`](../../engine/coherent_bridge/test_obelisk_system.py) and the code is in [`obelisk_system.py`](../../engine/coherent_bridge/obelisk_system.py).

## 1. State

The logical modes are the active space `supp(G)` in compact coordinates: field `x = Q α`, paired code `W = (Q; Π)/√2` ([`smooth-profiles-and-paired-code-interface.md`](smooth-profiles-and-paired-code-interface.md) §4). The field state is a positive mixture of coherent states,

`σ = ∫ p(α) |α⟩⟨α| dα`,  with `p` Gaussian on `ξ = √2 (Re α, Im α) ∈ ℝ^{2n}`, mean `μ = ξ(m)`, covariance `P_cl ⪰ 0`.

Every such `σ` is a normalized quantum field state (Glauber). Write `δ = α − m = δu + iδw` and `P_xy` for the blocks of `P_cl`. Then:

- `R = E[αα†] = m m† + C`, with `C = E[δδ†] = ½(P_uu + P_ww) + (i/2)(P_wu − P_uw) ⪰ 0`.
- `η = Tr R = ⟨N⟩`, the mean excitation number. `ρ = R/η` is what the one-particle readouts (Born effects `E_i`, `I_i = Tr(R E_i)`) use, unchanged.
- `Z = E[δδᵀ] = ½(P_uu − P_ww) + (i/2)(P_uw + P_wu)`. `C` does not determine `Z`.
- `V_phys = I/2 + P_cl`. *Proof.* A coherent state's quadratures have covariance `I/2` (the vacuum) and mean `ξ(α)`. By the law of total covariance, the mixture's covariance is `I/2 + Cov_p(ξ) = I/2 + P_cl`. ∎ So `P_cl ⪰ 0` implies `V_phys ⪰ I/2`, and the uncertainty bound holds for every state in the family.

**Why the full `P_cl`, and not only `R`, or `(m, C)` with a circular closure.** Take one mode with `m = 0`. Compare the even mixture of `±s` with the even mixture of `±is`: both have `R = s²`. Their real-quadrature variances are `½ + 2s²` and `½`. The positive block matrix `[[1, m†], [m, R]]` cannot tell them apart. Forcing circularity after a real reading throws away exactly this information.

**A density matrix alone carries no first moment.** `set_density_state(ρ, η)` therefore sets `m = 0` and the circular `P_cl` with `C = ηρ`, the phase-averaged mixture. No eigenvector is chosen.

## 2. Passive port: exact conditioning and exact silence

Let `b` be a declared unit port direction. A native port is `S e_j/‖S e_j‖`; a whitened cell port is `Π e_j/‖Π e_j‖`. They are different directions and must not be swapped. Couple `b` to a vacuum output with retained power `ζ ∈ [0, 1]`:

`T_e = I + (√ζ − 1) b b†`,  `β_e(α) = √(1−ζ) b†α`,  `|α⟩|0⟩ ↦ |T_e α⟩ |β_e(α)⟩`.

Homodyne detection of the output at reference phase `ϑ`, with added classical detector noise `σ_d²`, gives

`y | α ~ N(h·ξ, ½ + σ_d²)`,  `h = √(1−ζ) (Re g, Im g)`,  `g = e^{iϑ} b`.

The `½` is the output vacuum. The likelihood is linear-Gaussian in `ξ`, so the posterior is Gaussian and exact:

- `s = h P hᵀ + ½ + σ_d²`, `K = P hᵀ / s`, `μ⁺ = μ + K (y − h μ)`;
- `P⁺ = (I − K h) P (I − K h)ᵀ + (½ + σ_d²) K Kᵀ`, the Joseph form, which is `⪰ 0` by construction.

The retained field is then `T_e α`. Since `T_e` is complex-linear, `μ' = T_r μ⁺` and `P' = T_r P⁺ T_rᵀ`, where `T_r = [[Re T_e, −Im T_e], [Im T_e, Re T_e]]`. Pure attenuation adds no uncertainty, and `V_phys' = I/2 + P' ⪰ I/2`.

This is not a classical covariance subtraction applied to the physical `V`. The vacuum `I/2` is never subtracted, and the disturbance is the dilation's `T_e`.

**Silence theorem (R-026).** Let `I_e = (1 − ζ) b†Rb` and `ζ < 1`. If `I_e = 0`, the reading changes neither `m` nor `P_cl`, and its likelihood is `N(0, ½ + σ_d²)` whatever the retained field is.

*Proof.*
1. `I_e/(1−ζ) = |b†m|² + E|b†δ|²`, so `b†m = 0` and `E|b†δ|² = 0`.
2. `E|b†δ|²` is the sum of the variances of `Re(b†δ)` and `Im(b†δ)`. These are quadratic forms of `P` on the two real vectors representing `b` and `ib`. A PSD form vanishing on a vector annihilates it, so `P` kills the real span `V_b` of `{b, ib}`.
3. Every `h` (any `ϑ`) lies in `V_b`, so `K = 0` and `h μ = √2 (1−ζ)^{1/2} Re(e^{−iϑ} b†m) = 0`.
4. `T_r − I = (√ζ − 1) real_rep(b b†)` has range `V_b`. So `(T_r − I) μ = ξ((√ζ − 1) b b†m) = 0` and `P (T_r − I)ᵀ = 0`, giving `T_r P T_rᵀ = P`. ∎

The code has no branch on `I_e` and no tolerance. The zero comes out of the algebra, and a small `I_e` gives a small, continuous update (linear in the occupied amplitude; checked). The theorem holds per declared port: zero intensity on the whitened direction says nothing about a native port `S e_j`, and vice versa. It also does not make generic overlapping profiles produce dark ports.

## 3. Coherent displacement write

The displacement `D(f)` maps `|α⟩ ↦ |α + f⟩`, so `m' = m + f` and `P_cl' = P_cl`, i.e. `C' = C`. Then `R' = (m + f)(m + f)† + C`, and

`η' − η = 2 Re⟨m, f⟩ + ‖f‖²`.  ∎

A drive opposed in phase lowers the activity; for example `f = −m/2` gives `−¾‖m‖²`. A write is logged as a signed change, never as automatic injection. Pairing stays exact because `Ω = W R W†` for every `R`. `coherent_write(f)` is an external, record-conditioned drive; it is not gated by activation.

The legacy `reciprocal_update` is now applied the same way: its correction is a displacement of the stored `m`, so its sign is the stored sign and `C` is kept. Its gain equals a Kalman gain whose prior covariance is reset to `η_step·I` at every reading (the frozen gain). It is kept for the existing lab code; the passive port is the exact observer.

## 4. Real readings reach the phase quadrature

Unitary evolution `α ↦ Uα` acts as `P ↦ U_r P U_rᵀ`. For a real symmetric `H`, `U_r = [[cos Hτ, sin Hτ], [−sin Hτ, cos Hτ]]` mixes the `u` and `w` blocks. A port read at `ϑ = 0` with a real `b` has `h = (√(1−ζ) b, 0)`, so it updates `Im m` by `P_wu hᵀ ν / s`.

Starting from a real circular `P_cl` (`P_uw = 0`), a first reading leaves `Im m` unchanged exactly. After evolution `P_wu ≠ 0`, and the next real reading writes into the phase quadrature. The covariance does this; no fast-minus-slow rate estimate is needed.

## 5. Memory from unresolved modes, inside `W`

Split the active logical space into resolved and unresolved modes. These are subspaces of the existing state, not new cells:

`K_log = [[K_o, V], [V†, K_m]]`,  `ẋ = −iK_o x − iV z`,  `ż = −iV† x − iK_m z`.

Both `x` and `z` are encoded by `W`, so keeping `z` does not break pairing. Eliminating `z` gives the Mori–Zwanzig form

`ẋ(τ) = −iK_o x(τ) − iV e^{−iK_m τ} z₀ − ∫₀^τ 𝒦(τ − s) x(s) ds`,  `𝒦(τ) = V e^{−iK_m τ} V†`.

In event order (`x_{k+1} = F x_k + B z_k + U a_k`, `z_{k+1} = C x_k + D z_k + V a_k`) the kernels are `B D^{ℓ−1} C` for the state and `B D^{ℓ−1} V` for actions, with no physical clock. The geometry does not supply `V`; a learned basis and generator must.

This is a derivation for the linear model. `ObeliskSystem.memory_kernel(resolved_idx, taus, H)` computes it:
- the resolved modes are spanned by the whitened cell directions `Π e_j` of `resolved_idx`;
- the unresolved modes are their orthogonal complement inside `supp(G)`;
- `H` defaults to the bridge generator `√G`;
- the method reports `K_H W = W H`, so pairing is untouched.

With `z₀ = 0`, the exact resolved trajectory satisfies the integral equation above to `1e-5` (central differences and trapezoid quadrature at `Δτ = 0.002`). Dropping the memory term misses by more than `1e-2`. The alternative where the exterior carries independent memory, `B e^{−iH_E τ} B†`, needs states outside the paired code and is not adopted.

## 6. Continuum weights `√w_j`

Partition `E` into regions `E_j` with mass `w_j = ν(E_j)`. The orthonormal coefficient function `𝟙_{E_j}/√w_j` gives the column `B b_j = √w_j φ̄_j`, so `(G_N)_{ij} ≈ √(w_i w_j) k(e_i, e_j)`. `ObeliskSystem(cell_weights=w)` scales each native column by `√w_j`. The default `w ≡ 1` reproduces the earlier construction exactly.

**Split invariance.** Let a region with profile `φ` and weight `w` be split into two halves with the same profile and weight `w/2`. Then `B B† = Σ_j w_j φ_j φ_j†` is unchanged. `G = B†B` has the same nonzero spectrum as `BB†`, so the nonzero spectrum of `G`, and hence of `S = √G` and of the bridge's rates, is unchanged. ∎

Numerically, on a ring of `N` cells at `(a, b) = (0.6, 0.3)` with `w = 2π/N`:
- the top five eigenvalues of `G` agree to `1e-3` (`N = 12 → 24`) and to `1e-6` (`24 → 48`);
- unweighted, the top eigenvalue doubles with `N`.

**Cross-resolution transfer.** `ObeliskSystem.refine_cells(new_cells, new_weights)` carries the state to a different cell set through the 3D cross-overlap `T = F_newᴴ diag(w_q) F_old`, the same contraction `adapt` uses:
- `m ↦ T m` and `P_cl ↦ T_r P_cl T_rᵀ`, so `V_phys ≥ I/2` is kept;
- it reports the retained trace `Tr(T R T†)` and the lost trace `Tr((I − T†T) R)`, which sum to `η`;
- `new_weights` defaults to uniform weights with the same total mass.

On a ring refined `12 → 24 → 48` with `w = 2π/N`, the nested refinement retains more than 99.9% of `η`, and `m` and `−m` stay exact mirrors. Coarsening onto a shifted 12-ring reports a nonzero loss.

For partitions where each fine region `F_ℓ` sits inside a coarse `E_j`, the exact coefficient embedding is `a' = J a` with `J_{ℓj} = √(ν(F_ℓ)/ν(E_j))` (`J†J = I`). `refine_cells` uses the profile cross-overlap instead, which also handles non-nested cell sets.

## 7. The other operations on this state

- **Evolution and loss.** `α ↦ e^{−γτ} U α`: `m ↦ e^{−γτ} U m` and `P ↦ e^{−2γτ} U_r P U_rᵀ`. Starting from `C = 0`, loss keeps it zero, so loss never invents uncertainty.
- **Adaptation.** The cross-overlap `T = F_newᴴ diag(w_q) F_old` is a contraction: `m ↦ T m`, `P ↦ T_r P T_rᵀ`, and the lost weight goes to the erasure record. The sign is carried, never re-chosen.
- **One-particle instruments** (`fire_cell`, `observe`, `apply_instrument`).
  - A single Kraus operator `K` maps `α ↦ Kα/√p`, which reproduces `R ↦ KRK†/p` exactly and keeps `m`.
  - Several Kraus operators fix `R` but not their relative phases, so no first moment survives: the state becomes the phase-averaged mixture, counted in `first_moment_resets`.
  - These are one-particle readouts, a different instrument from the passive port.

## 8. Scope

- Not shown: any predictive advantage over Kalman, PSR or HMM baselines. In this family classical inference is exact, which is the point of the closure, not a quantum resource.
- Photon counting at a port (`n | α ~ Poisson(|β_e|²)`) leaves the Gaussian family. It is not implemented; it needs a richer distribution or a declared approximation.
- A fixed-`K` mixture of these Gaussian states, under the same homodyne/classical reads, writes, evolution and transfers, stays exact componentwise. It is implemented as a composition layer, [`finite_mixture.py`](../../engine/coherent_bridge/finite_mixture.py) ([`non-gaussian-coherent-mixtures-and-active-ports.md`](non-gaussian-coherent-mixtures-and-active-ports.md) §6.1).
- The phase reference is the software's fixed `ϑ` convention. It is not the apex `A`, and it does not derive `L1`.
- The [dead-end registry](../DEAD_ENDS.md) row `unactivated-cell-writes` is broken here per declared port: silence follows from the instrument, not from a gate.
