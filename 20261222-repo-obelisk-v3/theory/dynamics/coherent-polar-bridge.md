---
title: Coherent Polar Bridge, Non-Invertible Ising Symmetry, and Indivisible Tracking
status: proved-theorem
layer: dynamics
sources:
  - canon/rulings.jsonl#R-025
  - canon/rulings.jsonl#R-029
  - canon/rulings.jsonl#R-031
  - canon/rulings.jsonl#R-049
  - engine/coherent_bridge/bridge.py
  - engine/coherent_bridge/test_coherent_bridge.py
  - engine/constraint_field/cone.py
breaks_ceilings:
  - static-nonreciprocal-cone
---

# Coherent Polar Bridge, Non-Invertible Ising Symmetry, and Indivisible Tracking

Establishes the conservative (unitary) counterpart of the dissipative constraint field ([`theory/dynamics/constraint-field.md`](constraint-field.md)) on the same cast-footprint operator `B` (`x = B a`, return `r = B† x`, overlap Gram matrix `G = B† B`), uniting:
1. **Partial-isometry polar normalization** `B = Q √G` via the Moore–Penrose pseudo-inverse `Q = B (G^+)^{1/2}`;
2. **Full-space non-invertible Ising / Kramers–Wannier symmetry** `R^2 = Π` (`N^2 = I + η`) and the **observation commutant rule** (`[R-031]`);
3. **Barandes stochastic indivisibility** on overlapping footprints (concrete separation of complete state `X` from probability configuration readout `Cfg(X)`);
4. **Aaronson–Atia–Susskind swap / coherence-witness instantiation** via `R` and `P_+`;
5. **Tractable `O(m log m)` Fourier ring execution** (`κ(G) ≤ 3`, `κ(B) ≤ √3`) and **application-level classical-time tracking** (`Δt ↦ τ`).

The core operator algebra (`K W = W S`, `R³ = R`, `R² = Π`, non-invertible Ising fusion rules `σ² = 1 + η`, `[R, K_0] = 0`, and unit-state pairing defect) is **Lean-checked with 0 `sorry`** (only the 3 standard axioms) in [`lean/Mathlib/ObeliskMathlib/PolarBridge.lean`](../../lean/Mathlib/ObeliskMathlib/PolarBridge.lean). All concrete layout identities below are also checked numerically to `~10⁻¹⁵` in [`engine/coherent_bridge/test_coherent_bridge.py`](../../engine/coherent_bridge/test_coherent_bridge.py) across `obelisk-v3`'s 24-cell `reference_layout`, the rank-deficient 3-cell `acceptance_layout`, the 2-cell Barandes collision layout, and the `m`-cell overlap ring.

## 1. General Polar Factorization & Partial Isometry (`B = Q √G`)

Let `B : ℂ^m → ℂ^T` map `m` exterior cell amplitudes `a` into `T` interior footprint modes `x = B a`, with reciprocal return `r = B† x` and overlap Gram matrix `G = B† B`. Because footprints may be linearly dependent (for example, on `engine/constraint_field/cone.py`'s 3-cell `acceptance_layout` where cell `C` is the union of `A` and `B`, `rank(G) = 2 < 3`), define via eigendecomposition of `G ≥ 0`:

`S = G^{1/2}`, `Q = B (G^+)^{1/2}`,

where `(G^+)^{1/2}` inverts the positive square roots `√λ_k > 0` on `supp(G)` and vanishes on `ker(G)`. Then:
- **`Q` is a partial isometry:** `Q† Q = Π_cell` (orthogonal projector onto `supp(G) = (ker B)^⊥` in cell space) and `Q Q† = Π_int` (orthogonal projector onto `im(B)` in interior space), with exact factorization `B = Q S = Q √G`.
- **Full-rank special case:** When `rank(G) = m` (as on `v3`'s 24-cell `reference_layout`, where `rank(G) = 24, κ(G) ≈ 16.30`, and on the `m`-cell overlap ring where `κ(G) ≤ 3`), `Π_cell = I_m` and `Q† Q = I_m` is an exact isometry.
- **Singular / dark-cell case:** On the 3-cell `acceptance_layout` (`rank(G) = 2`), `ker(G)` is spanned by the 1D **dark cell combination** `(1, 1, -√2)/2` that produces zero interior field (`B a = 0`).

## 2. Reciprocal Unitary Loop & Automatic 1:1 Pairing

On the full joint Hilbert space `ℋ = ℋ_int ⊕ ℋ_cell ≅ ℂ^T ⊕ ℂ^m`, define the Hermitian reciprocal coupling generator and paired isometric embedding:

`K = [[0, B], [B†, 0]]`, `W z = (1/√2) [[Q z], [Π_cell z]]`.

Then `W† W = Π_cell`, and `B = Q S`, `B† Q = S` immediately yield the **intertwining identity**:

`K W = W S = W √G`, hence `e^{-i τ K} W = W e^{-i τ √G}`

for every internal stage parameter `τ ∈ ℝ`.
- Every positively paired state `(x, a) = (Q z, z) / √2` (`z ∈ supp(G)`) **remains exactly paired (`x(τ) = Q a(τ)`) at every stage `τ`** without requiring external repair, and its joint evolution reduces to evolving the compact vector `z(τ) = e^{-i τ √G} z(0)` under `√G`.
- The normalized cell amplitude is recovered from the raw field return `r = B† x = S a` via `a = (G^+)^{1/2} r` on `supp(G)`.

## 3. Full-Space Non-Invertible Ising Symmetry (`N^2 = I + η`)

Define the full-space polar swap operator on `ℋ = ℂ^T ⊕ ℂ^m`:

`R = [[0, Q], [Q†, 0]] = sign(K)`.

Unlike its restriction to the active subspace `im(Q) ⊕ supp(G)` (where `R_active^2 = I`), on the **full space `ℋ`**, `R` is **non-invertible**:

`R^2 = Π := [[Π_int, 0], [0, Π_cell]]`, `R^3 = R`,

with kernel `ker(R) = im(B)^⊥ ⊕ ker(B)` consisting of **unaddressed interior modes** (`T - rank(B)` dimensions) plus **dark exterior cell combinations** (`m - rank(B)` dimensions).

> **Scope note (2026-11-22, `chatgpt:6b02e6bd`; upgraded in [`topological-chiral-polarity.md`](topological-chiral-polarity.md)).** `R`'s full-space non-invertibility comes entirely from `ker(R)`, the unaddressed interior modes and dark cells. On the active space `R` is an involution, and `R + (I − Π)` is a unitary involution on all of `ℋ`. Dropping the dark subspace is an explicit information-losing choice. On the symmetric ring of §6 (`B_+ = B_-†`), the fusion identities below hold only as linear algebra (`ν = 0`). When footprints carry an asymmetric angular lean (`ν(Q) ≠ 0`), `Q = B G^{-1/2}` acquires a non-zero Class AIII / Kane–Lubensky winding invisible to `G = B† B`, localizing protected dark and self-stress modes in `ker(R)` at `[R-026]` seams and domain walls (`ChiralScattering.lean`, [`topological-chiral-polarity.md`](topological-chiral-polarity.md)).

**Provenance (added 2026-12-05).** The identity `sign([[0, B], [B†, 0]]) = [[0, Q], [Q†, 0]]` for the polar decomposition `B = Q|B|` (here `|B| = √G`) is the known relation between the matrix sign and polar decompositions: N. J. Higham, "The matrix sign decomposition and its relation to the polar decomposition", *Linear Algebra Appl.* 212/213 (1994) 3–20, doi:10.1016/0024-3795(94)90393-X. The fusion relations below follow from `R³ = R` alone: for any self-adjoint `R` with `R³ = R`, `N = √2 R` and `η = 2R² − I` satisfy `N² = I + η`, `Nη = N` and `η² = I`. They are linear algebra and carry no lattice, locality or duality content by themselves.

### Exact Kramers–Wannier / Ising fusion rules (`[R-031]`)

Set `N = √2 R` and `η = 2 Π - I` (the `ℤ_2` symmetry that acts as `+1` on the active space `im(Π)` and `-1` on `ker(R)`). Then on the full space `ℋ`:

`N^2 = I + η`, `N η = η N = N`, `η^2 = I`, `[η, K] = 0`, `[R, K] = 0`.

### Non-tautological commutant (operators NOT built from `K`)

`R` decomposes `ℋ` into three orthogonal eigenspaces: `ℋ_+` (`R = +1`, paired states `x = Q a`), `ℋ_-` (`R = -1`, anti-paired states `x = -Q a`), and `ℋ_0 = ker(R)` (`R = 0`, unaddressed/dark modes). Consequently, `R` commutes with **every** operator leaving `ℋ_+`, `ℋ_-`, and `ℋ_0` invariant — a vastly larger algebra than functions of `K`:

1. **Alternative couplings `K_M` sharing `Q`:** For any Hermitian `M` on `supp(G)`, let `B_M = Q M` and `K_M = [[0, B_M], [B_M†, 0]]`. When `[M, S] ≠ 0`, `[K, K_M] ≠ 0` (`K_M` is not a function of `K`), yet **`[R, K_M] = 0` identically**. Moreover, whenever `M` has negative eigenvalues, `R ≠ sign(K_M)`: `R` is an exact non-invertible symmetry of `K_M` without being a function of `K_M`.
2. **Coordinated interior–exterior layers `X_{u, V}`:** For any linear operator `u` on `supp(G)` and any operator `V` on `ker(R)`, define `X_u = (Q u Q† ⊕ u) + V`. Generally `[K, X_u] ≠ 0`, yet **`[R, X_u] = 0` identically**.
3. **Whole multi-layer programs:** Any alternating sequence `U = ∏_ℓ (e^{-i τ_ℓ K_{M_ℓ}} X_{u_ℓ})` satisfies `[R, U] = 0` while `[K, U] ≠ 0`.
4. **Symmetry-breaking witness:** The commutator `[R, I_int ⊕ u]` has zero diagonal blocks and off-diagonal blocks `Q(u − I_cell)` and `(I_cell − u)Q†`. If `u` acts within `supp(G)` and differs from the identity there, a paired input `Wz` with `uz ≠ z` acquires a nonzero component in `ℋ_-`.

## 4. Instantiation of Aaronson–Atia–Susskind Swap / Coherence Duality

On the active space, `R` coherently swaps the interior encoding `(Q z, 0)` and the exterior encoding `(0, z)` for any unknown content `z ∈ supp(G)`. The orthogonal projector onto the positively paired subspace `ℋ_+` is:

`P_+ = W W† = (Π + R) / 2`.

For any normalized active joint state `ψ = (x, a)` (`‖x‖² + ‖a‖² = 1`, `x ∈ im(Q), a ∈ supp(G)`), define the **coherence functional**:

`C(ψ) = 2 Re(a† Q† x) = 2 Re(a† (G^+)^{1/2} r)`.

Then:
- `⟨ψ | P_+ | ψ⟩ = (1 + C(ψ)) / 2` (`+1` for `|Ψ_+⟩ = (Qz, z)/√2`, `0` for `|Ψ_-⟩ = (Qz, -z)/√2`, `1/2` for an incoherent sector mixture);
- `‖x - Q a‖² = 1 - C(ψ)` (exact pairing-defect identity).

*(Scope note: This instantiates the Aaronson–Atia–Susskind swap/coherence equivalence on a structured family where `Q` is known and tractable by construction; it does not claim a general solution for arbitrary unstructured macroscopic states.)*

*(Classical-light caveat, added 2026-12-05.)* Every state the engine realizes here is a coherent-state mixture with positive Glauber P (`V_phys = I/2 + P_cl ⪰ I/2`: no squeezing, no entanglement), that is, classical light. The swap and the coherence functional are first-order coherence statements that classical waves reproduce. They are not a quantum-resource claim.

## 5. Barandes Stochastic Indivisibility & Canon's State/Configuration Split

Take two footprints sharing half their area across three equal-area interior patches:

`B = (1/√2) [[1, 0], [1, 1], [0, 1]]` (3×2), `G = B† B = [[1, 1/2], [1/2, 1]]`,

with eigenvalues `3/2, 1/2`, gap `Δ = √(3/2) - √(1/2)`, and midpoint stage `τ_* = π / (2 Δ)`.
In the symmetric and antisymmetric basis, the compact propagator has phases `e^{-iτ√(3/2)}` and `e^{-iτ√(1/2)}`. In the cell basis it is, up to a common phase, `cos(Δτ/2) I − i sin(Δτ/2) σ_x`, with `σ_x` the cell swap. Taking squared entry magnitudes yields the conditional exterior transition matrix.

For the two orthogonal paired preparations `ψ_1(0) = W |1⟩` and `ψ_2(0) = W |2⟩`:
- **At `τ = 0`:** conditional exterior cell probabilities are `(1, 0)` vs `(0, 1)`.
- **At `τ = τ_*` (midpoint collision):** both preparations yield the **exact same 5-outcome probability distribution across every interior patch and every exterior cell**:
  `p(τ_*) = (1/6, 1/6, 1/6, 1/4, 1/4)`,
  and conditional exterior transition matrix `Γ(τ_*) = [[1/2, 1/2], [1/2, 1/2]]` (rank 1).
- **At `τ = 2 τ_*` (separation return):** the two preparations separate completely to `(0, 1)` vs `(1, 0)`, with `Γ(2 τ_*) = [[0, 1], [1, 0]]` (rank 2).

At the midpoint, the two compact vectors have equal coordinate magnitudes `1/√2` and relative phases `−π/2` and `+π/2`. The first and third rows of `Q = B G^{-1/2}` have squared norm `2/3`, and its middle row is `(1, 1)/√3`. Since all three rows are real, the quadrature phase makes the cross terms vanish, so each interior probability is `(1/2)(2/3)(1/2) = 1/6` in the paired state `Wz`.

Because `rank(Γ(τ_*)) = 1 < 2 = rank(Γ(2 τ_*))`, **no stochastic or linear transition matrix `L` satisfies `Γ(2 τ_*) = L Γ(τ_*)`**. The phase-bearing amplitude vector supplies the complete state for this fixed bridge evolution. The midpoint configuration law is identical for both preparations, so even a nonlinear rule of that law alone cannot select the correct return law. A tracker supplied with the preparation label, history, or a suitable hidden state can distinguish the two inputs. [Canon §4.2, §4.4 and §4.7](../../canon/fields_and_state.md)

**Provenance and verification.** Jacob A. Barandes submitted the first arXiv version of *The Stochastic-Quantum Correspondence* on 20 February 2023 UTC. Its journal version appeared on 30 June 2025. The two-footprint example and the Barandes name were already present at the first v3 commit, `cb3bbc4` on 22 November 2026 at 05:36:13 Central. The run ledger subsequently labeled the earlier two-hop coherent-phase relay a precursor at `f1bc15d`. The Claude review `48f879ac-62ec-4428-b68f-ee4038063304` checked the five-outcome collision in its `182b33fa-f3b6-4d37-a15c-559d40d95dcf` reply on 22 November at 11:28 UTC. R-031 and R-032 record the bridge symmetry and classical-time indexing. R-049 and `1f8c7ce` record the scoped collision in canon. [arXiv v1](https://arxiv.org/abs/2302.10778v1) · [Journal article](https://doi.org/10.31389/pop.186) · [Rulings](../../canon/rulings.jsonl) · [Precursor ledger](../../lab/PRIOR_RUNS_LEDGER.md)

The Cursor session **Turn-master-1 and obelisk v3 comparison** (`50c5fe92-394e-4745-b39f-357ec2b1073d`) recovered the construction on 25 November at 00:18 UTC (turn `4d014ecb-f30c-4148-bb55-915155e3089f`). The canon request followed in `5ddfbc5c-55ba-475a-bf3b-3c5b756a0b6d`. The replies to `572ae2ca-2c83-46fc-ae9a-9dedea34cc9e` and `9d2c8b81-3d49-4e3c-a811-8a00ff29e298` recovered the scope correction and historical attribution. The separate Cursor session `40fe25f3-3141-4b86-bed2-1df574835aa2` discussed Pimenta's two-configuration factorization geometry (turn `2b978732-7445-48d0-ae09-624a4b4a720b`) and a possible QFT interpretation (turn `b743ba95-f095-4f3b-bbc4-1cba13b6e6ac`). Pimenta's cones live in the space of stochastic matrices. A mapping to Obelisk's spatial cone, a QFT extension, and a hardware demonstration lie outside the adopted finite result. [Pimenta preprint](https://arxiv.org/abs/2505.08785v1) · [Seven-day reconciliation](../../reviews/20261124-seven-day-repo-audit.md)

A separate [native Apex regression](../../engine/coherent_bridge/test_apex_engine.py) applies the complete-state requirement to the engine’s passive tap, checkpoint and installed evolution. It verifies equal immediate phase-zero read likelihoods and cell probabilities, different later probabilities, and agreement between uninterrupted and restored evolution.

The collision is an exact finite calculation with a numerical Python replay of the midpoint and exterior return. Lean covers the bridge intertwiner `PolarData.K_mul_W`, polar square and cube, Ising fusion, commutation for the specified mirrored layer and coupling, and the unit-state pairing identity. The concrete probability collision and information values in §9 have a hand derivation and Python evidence at the stated scope. [Bridge checker](../../engine/coherent_bridge/test_coherent_bridge.py) · [Lean bridge algebra](../../lean/Mathlib/ObeliskMathlib/PolarBridge.lean)

## 6. Tractable `O(m log m)` Ring & Quasi-Locality

For `m ≥ 4` evenly spaced footprints on an annulus with spacing `d = 2π/m` and angular width `w = 4d/3` (each footprint having `1/2` unique area and `1/4` shared area with each immediate neighbor):

`G = I + (1/4)(T + T†)`

is circulant with exact Fourier spectrum:

`λ_k = 1 + (1/2) cos(2π k / m) ∈ [1/2, 3/2]`, `κ(G) ≤ 3`, `κ(B) ≤ √3`

for all `m`.
- **Quasi-locality:** Because `λ_k ≥ 1/2 > 0` is gapped away from zero uniformly in `m`, the off-diagonal entries `(G^{-1/2})_{ij}` decay exponentially with ring distance `|i - j|` (`~1.05` at `0`, `0.14` at `1`, `1.5×10⁻³` at `4`, `2×10⁻¹⁰` at `16`), making `R` and single-cell coordinated updates **quasi-local**.
- **`O(m log m)` execution:** Storing `q = F z` in Fourier coordinates reduces `e^{-i τ √G}` to `O(m)` pointwise phase multiplication `q_k ↦ e^{-i τ √λ_k} q_k`, and arbitrary coordinated cell phase layers to `O(m log m)` via FFT.

## 7. Classical-Time Indexing & the Observation Commutant Rule (`[R-031]`, `[R-032]`)

Per [`canon/fields_and_state.md`](../../canon/fields_and_state.md) 4.1 (`[R-031]`, `[R-032]`), the coherent polar bridge makes Obelisk directly eligible to index moments `t_1 < t_2 < …` to classical time:
1. **Classical-time indexing:** Elapsed classical intervals map to internal evolution stages via `Δt = t_{k+1} - t_k ↦ τ = ω Δt`, satisfying exact semigroup step-splitting `e^{-i(τ_1+τ_2)√G} = e^{-i τ_1 √G} e^{-i τ_2 √G}` across irregular timestamps while keeping `x(t) = Q a(t)` paired at every timestamp.
2. **Observation Commutant Rule:** For an exterior update `u` on `supp(G)`, extended by zero off that space, the mirrored update `X_u = Q u Q† ⊕ u` commutes with `R` and preserves pairing. It implements `z ↦ u z` on the compact state. More generally, a block-diagonal update `A ⊕ u` preserves `ℋ_+` exactly when `A Q = Q u`. Commutation with `R` also requires `Q† A = u Q†`. For example, adding to `A` a map from the unaddressed interior space into `im(Q)` leaves every paired input unchanged relative to the mirrored update, but can violate the second identity. The sufficient mirrored construction is [Lean-checked as `PolarData.R_comm_Xu`](../../lean/Mathlib/ObeliskMathlib/PolarBridge.lean#L207).
3. **Concrete observation interface (2026-11-22).** For real footprint returns, the reciprocal observer `a₊ = a₋ + η S Mᵀ (R + η M G Mᵀ)⁻¹ (y − M Re(S a₋))` writes back exactly through the observed footprints (`δx = η B Mᵀ v`). It acts on the compact state, so the pairing `x = Q a` is kept. It is a proximal minimizer, it is nonexpansive, and it keeps the unobserved imaginary quadrature. See [`reciprocal-observer.md`](reciprocal-observer.md).

## 8. Quantum Circuit Realization: 1-Qubit Compact vs. 3-Qubit Full Non-Invertible Space

*(Classical-light caveat, added 2026-12-05.)* The qubit circuits below are an encoding of the same linear-wave dynamics. Because the engine's states have positive Glauber P (classical light), these circuits do not indicate a quantum resource.

1. **1-qubit compact circuit (`z ∈ ℂ²`):** For the 2-cell 50%-overlap Barandes example, `e^{-i τ \sqrt{G}}` equals single-qubit rotation `R_x(Δ τ)` up to a global phase (`Δ = √(3/2) - √(1/2)`), and logical cell phases are `R_z(φ)` rotations. At `τ = τ_*`, `R_x(π/2)` maps `|0⟩` and `|1⟩` to `(|0⟩ - i|1⟩)/√2` and `-i(|0⟩ + i|1⟩)/√2` (identical `50/50` Z-basis probabilities, opposite relative phases), and a second `R_x(π/2)` completes `R_x(π)` (`|0⟩ ↔ |1⟩`). Similarly, `65,536 = 2^{16}` compact modes fit in `16` qubits of state dimension.
2. **Direct encoding of the full two-footprint construction (`claude:48f879ac`).** The one-qubit compact representation restricts to paired states and omits the polar swap `R`, the coherence projector `P_+`, the unaddressed interior kernel `ker(R)`, and the comparison between mirrored (`QuQ† ⊕ u`) and exterior-only (`I ⊕ u`) updates. The full construction has five dimensions, from three interior tiles and two exterior cells, so a direct qubit embedding requires three qubits. In that space `ker(R)` carries the unaddressed interior mode, and the two update types can give different `P_+` probabilities.

## 9. Six Foundational Theorems: Expressive Separation, Cone QFT Closure, Cylinder Equivalence Trap & the Density-Gradient Pyramid (`[R-033]`)

The complete theoretical analysis (`claude:48f879ac`, verified in [`engine/coherent_bridge/`](../../engine/coherent_bridge/bridge.py)) divides into six exact theorems:

### Theorems 1–3 (General Overlap Algebra `G = B† B`)
1. **Theorem 1 (Separation from memoryless maps of the current reading).** Let `X` be an equiprobable choice of the two initial preparations. Its mutual information with the full five-outcome reading at `τ_*` is zero because both preparations give the same distribution. At `2τ_*` the conditional exterior readout distinguishes them perfectly and carries one bit (TV `1`). The full five-outcome local read at that time carries about `0.715140` bits (TV `0.788675`). Any memoryless transition using only the midpoint reading would obey data processing and could not recover this information.

   The two return laws, up to exchanging preparation labels, are `(a, 1/6, b, 1/2, 0)` and `(b, 1/6, a, 0, 1/2)`, with `a = (1 + 1/√3)²/8` and `b = (1 − 1/√3)²/8` from the squared entries of `W`. The exterior outcomes supply `1/2` bit and the two outer interior outcomes have total mass `1/3` and posterior entropy `h₂(3a)` in bits. The central outcome carries no information. Thus `I = 1/2 + (1 − h₂(3a))/3` bits and `TV = 1/2 + a − b`.

   > **Audit correction (2026-11-22, `chatgpt:6b02e6bd`, re-verified).** A tracker that retains history, hidden state or the preparation label is outside the theorem. A dense classical state-space observer can reproduce the coherent bridge exactly.

2. **Theorem 2 (Built-In Integrity Self-Check):** Start from a paired state `W z` with `‖z‖ = 1`. For a unilateral cell update `u` leaving `u z` in the active cell subspace, the pairing defect is `‖x − Q a‖² = ‖z − u z‖²/2`, which vanishes exactly when `u z = z`. When `‖u z‖ = 1`, the defect equals `1 − C = 1 − Re⟨z, u† z⟩`.
3. **Theorem 3 (Symmetry-Protected Operations):** Every mirrored operation `X_u = Q u Q† ⊕ u ⊕ V_ker` and every coupling `K_M` built from `B_M = Q M` (`M` Hermitian on `supp(G)`) commutes with `R`, conserving the state's weight in each of `R`'s three eigenspaces (`ℋ_+, ℋ_-, ℋ_0`) at every step.

### Theorem 4 (Cone Angular Closure ⇒ Exact QFT & Independent Harmonic Qubit Pairs)
Because the cone's angular coordinate `θ ∈ [0, 2π)` closes on itself ([`canon/geometry.md`](../../canon/geometry.md) 1.3) and carries no pole label (1.5, `[R-007]`), rotation around the axis commutes with `B, G, Q, K, R` on any ring of equally spaced cells. Therefore:
- `G` is **exactly circulant** and diagonalized by the Discrete / Quantum Fourier Transform `e^{i k θ}` (whereas cutting the cone into an open strip yields a merely Toeplitz matrix whose boundary modes mix harmonics);
  > **Audit correction (2026-11-22, `chatgpt:6b02e6bd`, re-verified).** Closure is not needed for fast transforms or bounded conditioning. The open path `G = I + ¼ A_path` is diagonalized exactly by the type-I discrete sine transform (off-diagonal `1.6e-15`), with spectrum `1 + ½ cos(πk/(m+1))` inside `(½, 3/2)` and the same `O(m log m)` cost. What closure does give is the rotation group: Fourier modes `e^{ikθ}` and degenerate `±k` pairs. A cylinder has the same closure (see [`density-pyramid-cylinder-audit.md`](density-pyramid-cylinder-audit.md)).
- The closed cone splits into `m` **independent 2D qubit-like harmonic subsystems** `span{Q f_k, f_k}`, each rotating at its own frequency `√λ_k`. Only symmetry-breaking cell phase layers couple distinct harmonics `k ≠ k'`.

### Theorem 6 (The Angular-Width Cylinder Equivalence Trap)
On `Γ`, the surface area element is `√2 D dD dθ` (`D = 1 - h`). If footprints are specified by **fixed angular widths** `w_i` with **flat uniform indicator density** (and a shared normalized radial depth profile `ρ = r/D`), substituting `u = D² / 2` (`du = D dD`) transforms every shared area into:

`Area(F_i ∩ F_j) = √2 · |Δθ_{ij}| · |Δu_{ij}|`.

Because `√2` cancels in `G_{ij} = Area(F_i ∩ F_j) / √(Area(F_i) Area(F_j))`, **every flat angular-width layout on the cone has the exact same normalized overlap matrix `G` as a layout at heights `u = D²/2` on a cylinder!** This proves why prior `v2` experiments using flat angular-width footprints dropped the cone's taper and apex out of `G`.

### Theorem 5 & Route B (The Two Mechanisms by Which the Cone's Taper & Apex Do Real Mathematical Work)

To make the cone's taper `D = 1 - h` and apex `D → 0` count in `G` (breaking Theorem 6 while keeping Theorems 1–4), a realization must use at least one of two mechanisms:

1. **Mechanism A — Equal-Area Cells (Theorem 5, Multiresolution Harmonic Pyramid):**
   Fix every cell to have equal surface area `A` and equal log-depth span `ℓ = ln(D_b / D_a) = Δs`. Then a ring at depth `[D, e^ℓ D]` has cell angular width `w(D) = 2A / [√2 (e^{2ℓ} - 1) D²]`, so the ring holds:
   `m(D) = ⌊c D²⌋` cells, where `c = π √2 (e^{2ℓ} - 1) / A`
   (or `m(D) ∝ D` for fixed arc-length widths). A ring at depth `D` resolves angular harmonics only up to `|k| ≤ ⌊m(D)/2⌋`:
   - Fine harmonics `k` exist only in deeper rings `D ≥ D_k ≈ √(2k / c)`;
   - Near the apex (`c D² < 2`), `m(D) = 1` and **only the global harmonic `k = 0` survives** (matching apex uniqueness, `canon/geometry.md` 2.3). A cylinder has `m = const` at all heights and no pyramid.

   > **Audit correction (2026-11-22, `chatgpt:6b02e6bd` + [`density-pyramid-cylinder-audit.md`](density-pyramid-cylinder-audit.md)).**
   > - **The cylinder count depends on the band rule.** Under the *same* log bands `[D, e^ℓ D]` a fixed-radius cylinder's band area grows like `D`, so `m ∝ D`. `m` is constant only for fixed-height bands.
   > - **The apex cell is a declared extra choice.** When `cD² < 1`, no footprint of area `A` fits in the band at all; `⌊cD²⌋ = 0` there, and an apex cap of a different size must be declared.
   > - **Equal area alone does not break Theorem 6.** With flat cells, the pyramid ties its own cylinder transplant exactly (Theorem 8).
   > - **Under a fixed physical gradient budget the natural pyramid is `m ∝ D`**, not `m ∝ D²` (Result 10, a leading-order result checked numerically).

2. **Mechanism B — Square-Root Probability Density Gradients in `L²(Ω)` (`[R-011]`, `[R-033]`):**
   - **Why the state space is literally a Hilbert space:** The interior field lives in `L²(Ω, dV)` over the cone's 3D interior volume `dV = D² ρ dρ dD dθ` (`ρ = r / D ∈ [0, 1]`). Each cell's spatial mode is the **square root of a probability density** `φ_i = √p_i ∈ L²(Ω)` (`‖φ_i‖₂ = 1`, Born rule `p_i = |φ_i|²`), so the Gram matrix `G_{ij} = ⟨φ_i, φ_j⟩ = ∫_Ω √(p_i p_j) dV` is the **exact Bhattacharyya affinity matrix** between cell density distributions!
   - Replace the flat indicator `p_i` with a **3-factor density gradient** anchored to the cell's geometry:
     `φ_i(D, θ, ρ) ∝ g_i(D) · α(θ - θ_i) · f_i(r)`
     where:
     - `g_i(D)` is a meridional gradient between the cell's radial setpoint `D_a = 1 - a` and vertical setpoint `D_b = 1 - b` (e.g., the setpoint ledger's information-loss gradient `artanh(D) / ln 2` or linear/exponential ramp anchored to `[D_a, D_b]`);
     - `α(θ - θ_i)` is a smooth band-limited angular bump (eliminating the `1/k` harmonic leakage of hard indicator edges);
     - `f_i(r)` is a radial profile in physical radius `r = ρ D` peaking toward the cell's **interior meridional swap partner** `Φ(P) = (1 - h, θ, 1 - r)` (`canon/geometry.md` 5.1, finally giving the partner point a direct volume role!).
   - Because `g_i` is anchored to each cell's setpoints and/or `f_i(ρ D)` depends on actual radial distance from `Γ` under `dV = D² ρ dρ dD dθ`, **no single change of height variable `u(D)` can make `G` match a cylinder's overlap matrix** (`‖G_cone,grad - G_cyl,grad‖ > 0`, verified in `engine/coherent_bridge/`), while rotational invariance on each ring preserves Theorem 4's exact Fourier/QFT diagonalization!

> **Audit correction (2026-11-22, [`density-pyramid-cylinder-audit.md`](density-pyramid-cylinder-audit.md)).** The bold claim above does not hold. The earlier verification compared the cone against one cylinder, the identity height map. Against cylinders carrying the same cells: (1) Mechanism A with flat cells ties its cylinder twin exactly (Theorem 8, generalized Theorem 6). (2) Setpoint-anchored gradients `g_i`, smooth bumps `α` and any relative-radius profile also tie exactly (Theorem 8). (3) The partner-anchored physical-radius profile `f_i(r)` does feel the wall `r ≤ D`, but a re-weighted height axis absorbs it. On the canonical self-similar pyramid **one power law** `z ∝ D^{1.2711}` reproduces `G` to `4e-16`, and a fitted map closes this note's own 3-band example to `3e-15`. Per-ring QFT diagonalization is exact, as stated. The exact harmonic pyramid is real but belongs to the layout, which a cylinder can carry. Verified in `engine/coherent_bridge/test_density_pyramid.py`.

> **Peak locations fixed by `[R-034]` (2026-11-22).** A cell's two highest-density spots are `P_r` and `P_v`, the vertical projections of the axle's ends `Φ(P)` and `P` (canon `geometry 5.2–5.4`, `fields_and_state 2.10`). The partner sets the inward extent and is not itself a peak, so the partner-peaked `f_i` above is not a native profile. The native family, its exact 3D `G` and stiffness, and the finding that `G` is identical on every cone angle and on the same-`G` cylinder twin while stiffness is not, are in [`native-cell-profiles.md`](native-cell-profiles.md).

## 10. Honest Baselines & Next Frontier (Equal-Area Pyramid & Density-Gradient Benchmark)

1. **Matched baseline requirement:** An `m`-mode coherent bridge stores `m` explicit complex amplitudes (a structured complex-valued unitary state-space model in `L²(Ω) ⊕ ℂ^m`, not a `2^m`-state quantum computer). Any empirical `lab/` tracking claim MUST compare head-to-head against:
   - **Primary geometry rival:** Cylinder with equal-area cells (tests Theorem 5's `m(D) ∝ D²` taper pyramid against `m = const` closure-only);
   - **Sanity-check control:** Cone with flat angular-width cells (must tie the cylinder exactly by Theorem 6);
   - **Transplant control (Arm 2T, added 2026-11-22):** the cylinder carrying the cone arm's *own* cells with a fitted height map. It ties the cone arm exactly on every cell-level task ([`density-pyramid-cylinder-audit.md`](density-pyramid-cylinder-audit.md)), so a cone win over the equal-area cylinder that Arm 2T shares comes from layout or profile choices, not the cone;
   - **External ML baseline:** Matched complex SSM / FFT-unitary RNN or gradient-boosted hierarchical baseline with equal state/parameter budget.
