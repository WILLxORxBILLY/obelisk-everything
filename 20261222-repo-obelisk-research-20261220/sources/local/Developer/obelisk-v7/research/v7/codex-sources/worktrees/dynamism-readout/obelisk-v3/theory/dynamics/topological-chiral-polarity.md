---
title: Topological Chiral Polarity of the Polar Bridge (Gram Blindness, Seam Modes, and Single-Port Chiral Reflection Readout)
status: proved-theorem
layer: dynamics
sources:
  - canon/rulings.jsonl#R-007
  - canon/rulings.jsonl#R-026
  - canon/rulings.jsonl#R-031
  - theory/dynamics/coherent-polar-bridge.md
  - engine/coherent_bridge/topological_polarity.py
  - engine/coherent_bridge/test_topological_polarity.py
  - lean/Mathlib/ObeliskMathlib/ChiralScattering.lean
breaks_ceilings: []
---

# Topological Chiral Polarity of the Polar Bridge

**Plain words.** In [`coherent-polar-bridge.md`](coherent-polar-bridge.md) §3, the full-space swap `R = [[0, Q], [Q†, 0]] = sign(K)` satisfied the Ising fusion algebra `N² = I + η` purely as finite-dimensional linear algebra, and on the symmetric reference ring `G = I + ¼(T + T†)` its kernel was trivial. Giving cell footprints an asymmetric angular lean turns `K = [[0, B], [B†, 0]]` into a genuine 1D chiral topological operator (Class AIII / Kane–Lubensky topological mechanics). Three consequences follow: (1) the overlap Gram matrix `G = B† B` is completely blind to the topological phase—the winding number `ν ∈ ℤ` lives entirely in the polar factor `Q = B G^{-1/2}` and gives a quantized, pole-free realization of `[R-007]` angular polarity; (2) silencing an exterior sector arc (`[R-026]`) or joining opposite leans pins `|ν|` dark cell modes (`ker B`) and `|ν|` unaddressed interior self-stress modes (`ker B†`) to opposite seams, robust to complex disorder up to the bulk gap; and (3) a single boundary port reads `ν` directly from the chiral reflection block of the dissipative-coherent resolvent `(W W† + i K)⁻¹` without bulk diagonalization.

## 1. Gram Blindness & Pole-Free Quantized Angular Polarity (`[R-007]`)

On an `m`-sector ring (`m ≥ 3`) with unitary cyclic shift `(U a)_j = a_{(j+1) mod m}` and real weights `0 < u < v`, compare three footprint maps `B : ℂ^m → ℂ^m`:

```
B_triv = v I + u U,        B_+ = u I + v U,        B_- = u I + v U†.
```

**Theorem 1 (Gram Blindness; Lean `gram_plus_eq_triv`, `gram_minus_eq_triv`).**
All three operators have the **exact same** overlap Gram matrix and spectrum:

```
B_triv† B_triv = B_+† B_+ = B_-† B_- = (u² + v²) I + u v (U + U†),        λ_k ≥ (v − u)² > 0.
```

Every observable or evolution built from `G` alone (`√G`, `e^{−iτ√G}`, Bhattacharyya cell overlaps) is identical across the three phases. Because `G(e^{ik}) > 0` has zero phase winding, the polar unitary `Q = B G^{-1/2}` carries the full winding number

```
ν(B) = ν(Q) = (1 / 2πi) ∮_{|z|=1} d log det B(z) ∈ ℤ,
```

giving `ν(B_triv) = 0`, `ν(B_+) = +1`, and `ν(B_-) = −1`.
- **Compatibility with `[R-007]` (`canon/geometry.md` 1.5):** Unlike a raw Fourier dipole `m_1 = Σ w_j e^{iθ_j}` (whose sign requires declaring a reference pole `φ`), `ν(B)` is **invariant** under rotating the angular origin `θ ↦ θ + φ` (`z ↦ e^{iφ} z` keeps every root inside `|z| < 1`) and **flips sign** under angular reflection `θ ↦ −θ` (`z ↦ z⁻¹` swaps `B_+ ↔ B_-` and `ν ↦ −ν`).

### Companion-pencil evaluation without translation symmetry

Cut a general (disordered, `r`-channel, non-translation-invariant) ring of total dimension `N = m r` across any single meridian `θ_0`, writing `B(z) = M_open + z M_+ + z⁻¹ M_-` with virtual flux `z = e^{iΦ}` on the hoppings crossing `θ_0`. Since

```
det(−M_- − z M_open − z² M_+) = (−1)^N z^N det B(z),
```

the generalized eigenvalue pencil `[[−M_-, 0], [0, I_N]] ψ = z [[M_open, M_+], [I_N, 0]] ψ` has `ν(B) = #{|z| < 1} − N` regardless of the rank of `M_±` or the choice of cut meridian `θ_0`.

## 2. Maxwell–Calladine Index, `[R-026]` Active Arcs, and Domain-Wall Modes

Equip the joint space `ℋ = ℋ_int ⊕ ℋ_ext ≅ ℂ^T ⊕ ℂ^m` with chiral grading `Γ = I_T ⊕ (−I_m)`. Then `Γ K + K Γ = 0` (`chiralGrading_anticomm_K`), and on `ker R = im(B)⊥ ⊕ ker(B)` (`PolarBridge.lean`):
- `ker(B)` consists of **dark exterior cell combinations** (`B a = 0`, Kane–Lubensky floppy/zero modes `n_m`);
- `ker(B†) = im(B)⊥` consists of **unaddressed interior self-stress modes** (`B† x = 0`, `n_ss`).

**Theorem 2 (Index on `ker R`; Lean `ker_chiral_index`).**
For every footprint operator `B : ℂ^m → ℂ^T` with polar projector `Π = Π_int ⊕ Π_cell`, `Tr(Γ Π) = Tr(Q Q†) − Tr(Q† Q) = 0`, hence

```
dim ker(B†) − dim ker(B) = Tr(Γ (I − Π)) = T − m.
```

Global counting fixes only the difference `T − m` (`0` when `T = m`). Localizing individual dark and self-stress modes at boundaries comes from `ν(B) ≠ 0`:
1. **`[R-026]` silence as a topological boundary:** When a contiguous arc of exterior cells is silent (`[R-026]`, removing the coupling across the silent sector to leave `M_open`), `ν = ±r` produces `r` exponentially small singular modes (`σ ~ (u/v)^L`) with right singular vectors (dark cell modes) pinned at the outgoing seam and left singular vectors (interior self-stress modes) pinned at the incoming seam, stable under arbitrary complex disorder preserving the bulk gap.
2. **Closed-ring domain wall:** Reversing lean from `ν = +1` on `[0, L)` to `ν = −1` on `[L, 2L)` (`|Δν| = 2`) localizes two dark cell modes on the diverging seam and two interior self-stress modes on the antipodal converging seam without removing cells.

## 3. Single-Port Chiral Reflection Readout (`(W W† + i K)⁻¹`)

Attach boundary ports `W = [W_L, W_R]` (`W_L` at the left end of an open arc, `W_R` at the right end, each carrying `r` interior and `r` exterior channels with port grading `τ_L = τ_R = I_r ⊕ (−I_r)` so `Γ W = W (τ_L ⊕ τ_R)`). Using the dissipative-coherent resolvent `R_res = (W W† + i K_open)⁻¹`, define the zero-frequency scattering matrix

```
S = I − 2 W† (W W† + i K_open)⁻¹ W = [ r_L    t_LR ]
                                      [ t_RL   r_R  ].
```

**Theorem 3 (Unitarity & Chiral Port Quantization; Lean `scattering_unitary`, `chiral_scattering_herm`, `left_reflection_herm`, `left_reflection_defect_eq`, `left_reflection_sq_eq_one`).**
For **every** finite matrix `B_open` (no translation invariance, no periodicity):
1. `S† S = I`.
2. `(τ_L ⊕ τ_R) S` is Hermitian; in particular the `2r × 2r` single-end chiral reflection block `H_L := τ_L r_L` is **exactly Hermitian** (`H_L† = H_L`).
3. `I − H_L² = t_RL† t_RL ⪰ 0`, so every eigenvalue of `H_L` lies in `[−1, 1]` with quantization defect `1 − λ² ≤ ‖t_RL‖_op²`. When end-to-end transmission across the gapped bulk vanishes (`t_RL → 0` exponentially in arc length), `H_L² → I` and half the signature of `H_L`,
   ```
   ν_port(L) := #{λ(H_L) > 0} − r ∈ {−r, …, +r},
   ```
   equals the bulk winding `+ν` at the left seam and `−ν` at the right seam (`Fulga–Hassler–Akhmerov–Beenakker` scattering invariant).

## 4. Cone-Taper Dislocations and the Apex-to-Base Topological Pump

On a single ring `θ ∈ S¹`, a cylinder shares the same winding `ν(B)` (`cylinder-transplant-equivalence`). Climbing the cone's height axis (`canon/geometry.md` 1.6, `0 ≤ b < a < 1`) breaks that equivalence topologically whenever rings narrow toward the apex (`m_0 ≥ m_1 ≥ … ≥ m_{R-1} ≥ 1`, [`coherent-polar-bridge.md`](coherent-polar-bridge.md) Theorem 5) and terminate on the interior-only `[R-038]` apex channel (`T_apex = 1`, zero exterior apex cells by `canon/geometry.md` §6).

Let `ℋ_ext = ⨁_{r=0}^{R-1} ℂ^{m_r}` (`M = Σ m_r` cells) and `ℋ_int = (⨁_{r=0}^{R-1} ℂ^{m_r}) ⊕ ℂ` (`T = M + 1` modes). Between ring `r` and ring `r + 1`, let `C_r : ℂ^{m_r} → ℂ^{m_{r+1}}` (`m_R := 1` at the apex) be the harmonic coarsening co-isometry (`C_r C_r† = I_{m_{r+1}}`, `dim ker C_r = m_r − m_{r+1}`). Define the upward-oriented scale bridge

```
(B a)_0 = u A_0 a_0,        (B a)_{r+1} = v C_r a_r + u A_{r+1} a_{r+1}   (0 ≤ r < R − 1),        (B a)_apex = v C_{R-1} a_{R-1}.
```

**Theorem 4 (Polarized Cone-Taper Dislocation & Apex-Pump Theorem; Lean `taper_burgers_sum`, `apex_zero_endpoints`, `apex_chain_adj_ker`, `apex_chain_chiral_ker`, `damped_chiral_scattering_herm`).**

1. **Exact `k = 0` apex-to-base zero mode:** On the axisymmetric (`k = 0`) chain `B_0(u, v) : ℂ^R → ℂ^{R+1}`, the vector `ψ_r = (−u)^r v^{R−r}` (`0 ≤ r ≤ R`) satisfies `B_0† ψ = 0` and `K_0 (ψ, 0) = 0` **identically** for every `R ≥ 1` and every `u, v ∈ ℝ`. For `|u| > |v|` (local retention dominates upward feed), `|ψ_r / ψ_R| = (|v|/|u|)^{R−r}` pins the exact zero mode exponentially to the **apex** (`r = R`) while all exterior columns stay gapped (`ker B = 0`). Crossing `|u| = |v|` into `|u| < |v|` (scale-polarized phase) **pumps the exact zero mode to the base rim** (`|ψ_r / ψ_0| = (|u|/|v|)^r`).
2. **Taper seams as crystallographic dislocations (`Δm_r = m_r − m_{r+1}`):** Every coarsening step `m_r → m_{r+1} < m_r` is a topological dislocation of Burgers charge `Δm_r = m_r − m_{r+1}` where `Δm_r` angular harmonics terminate (`ker C_r`). In the scale-polarized phase (`|u| < |v|`, with band thickness `L_band` rings per multiplicity), each band `b` traps `Δm_b` exponentially small dark exterior cell modes (`σ ~ u(u/v)^{L_band − 1}`), totaling
   ```
   ∑_{r=0}^{R-1} (m_r − m_{r+1}) = m_0 − 1
   ```
   dark seam modes distributed by angular frequency down the cone, balanced against `m_0` base self-stress modes (`m_0 − (m_0 − 1) = +1 = T − M`). A constant-`m` cylinder (`Δm_r = 0` on every interior step) traps **zero** interior seam modes and piles all `m` modes onto its open top rim. Both the `[2, 2, 2, 1]` Burgers seam occupancies and the bulk gap survive 2D `(θ, r)` complex disorder.
3. **Damped single-port apex & base reflection readouts:** Under Obelisk's uniform damping `k_0 I + W W† + i K` (`k_0 > 0`), `τ S_port` remains **identically Hermitian** (`damped_chiral_scattering_herm`). In particular:
   - A **single scalar port** on the apex interior mode (`τ = +1`) has strictly real reflection given by the exact Schur formula
     ```
     r_apex(k_0) = (1 − g_AA) / (1 + g_AA),        g_AA(k_0) = k_0 ⟨apex | (k_0² I + B B†)⁻¹ | apex⟩ ≥ 0.
     ```
     As `k_0 → 0⁺` (`(u/v)^{2R} ≪ k_0 ≪ (v − u)²`), `r_apex → −1` (resonant zero-mode reflection) in the apex-pinned phase `|u| > |v|` and flips to `r_apex → +1` in the scale-polarized phase `|u| < |v|`.
   - Simultaneously, half the signature of `H_base = τ_base S_base` at the base ring jumps from `0` (`|u| > |v|`) to `−m_0` (`|u| < |v|`).

## 5. Honest Scope Boundaries

- **Single-ring vs. multi-ring cone topology:** Single-ring winding `ν(B)` uses `θ ∈ S¹` (shared by a cylinder ring). Theorem 4's interior Burgers seam modes `Δm_r = m_r − m_{r+1}` and `k = 0` apex termination belong specifically to a tapering `m_0 > … > m_{R-1} → 1` hierarchy plus an interior-only apex channel (`[R-038]`), though any abstract graph carrying the same tapering block hierarchy shares the matrix algebra; what connects that hierarchy to 3D cone geometry is the physical gradient-energy budget (`m(D) ∝ D`, [`density-pyramid-cylinder-audit.md`](density-pyramid-cylinder-audit.md)) and `H_A` ([`apex-reference-extension.md`](apex-reference-extension.md)).
- **`L3` candidacy (`canon/measurement.md` 3.4):** `(ν_port, r_apex)` and the base chiral signature are quantized, disorder-immune structural readouts; canon 3.4 leaves `L3` open, so nothing here modifies `canon/`.

## 6. Claim Map

| Claim | Status | Where |
|---|---|---|
| `G_+ = G_- = G_triv` for `B_triv, B_+, B_-` on any unitary shift `U` | **Lean** + numerical | `ChiralScattering.lean` (`gram_plus_eq_triv`, `gram_minus_eq_triv`); `test_topological_polarity.py` |
| `Γ K + K Γ = 0` and `Tr(Γ (I − Π)) = card T − card m` on `ker R` | **Lean** | `ChiralScattering.lean` (`chiralGrading_anticomm_K`, `ker_chiral_index`) |
| `S† S = I`, `(τ S)† = τ S`, `H_L† = H_L`, `I − H_L² = t_RL† t_RL ⪰ 0`, `t_RL = 0 ⇒ H_L² = I` | **Lean** + numerical | `ChiralScattering.lean`; `test_topological_polarity.py` |
| Companion-pencil winding `#{|z| < 1} − N` cut-invariant & odd under `θ ↦ −θ` | Hand proof + numerical (`r = 2` disordered) | `topological_polarity.py`, `test_topological_polarity.py` |
| Seam localization & `ν_port = ±ν` on disordered `r = 2` open arcs and domain walls | Hand proof + numerical | `test_topological_polarity.py` |
| Telescoping Burgers sum `Σ(m_r − m_{r+1}) = m_0 − m_R`, exact `K_0 (ψ, 0) = 0` apex-to-base zero mode, and damped `(τ S)† = τ S` | **Lean** + numerical | `ChiralScattering.lean` (`taper_burgers_sum`, `apex_chain_adj_ker`, `apex_chain_chiral_ker`, `damped_chiral_scattering_herm`) |
| Disordered `[8, 6, 4, 2] → apex` Burgers occupancies `[2, 2, 2, 1]` (vs `[0, 0, 0, 8]` cylinder), Schur `r_apex` sign flip `−1 ↔ +1`, and base signature `0 ↔ −8` | Hand proof + numerical | `topological_polarity.py`, `test_topological_polarity.py` |
