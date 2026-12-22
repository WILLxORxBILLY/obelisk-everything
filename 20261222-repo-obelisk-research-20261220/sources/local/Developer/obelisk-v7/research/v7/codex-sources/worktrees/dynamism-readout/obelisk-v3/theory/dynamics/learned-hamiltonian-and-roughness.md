---
title: Learned Pairing-Preserving Dynamics K_H, Cell Stiffness A, Roughness L = S^-1 A S^-1, and the L2 Gate
status: conditional-result
layer: dynamics
sources:
  - Downloads/obelisk_competitive_advantage_bundle.zip
  - engine/coherent_bridge/roughness.py
  - engine/coherent_bridge/test_roughness.py
  - canon/rulings.jsonl#R-026
  - canon/rulings.jsonl#R-031
  - canon/rulings.jsonl#R-033
breaks_ceilings: []
---

# Learned Pairing-Preserving Dynamics `K_H`, Cell Stiffness `A`, Roughness `L`, and the `L2` Gate

**Plain words.** Three results about Obelisk's own cells and footprints. First, the coherent bridge keeps the interior paired to the cells (`x = Q a`) under *any* learned cell Hamiltonian `H`, not only `√G`. Second, the physical gradient energy of the paired interior is a cell-space quadratic form `a† L a` with `L = S⁻¹ A S⁻¹`, where `A` is the cells' stiffness matrix. `A` depends on the physical metric, so it is where geometry can enter after `G` has been matched. Third, putting each cell's activation on the coupling, `B_α = B diag(α)`, makes an unactivated cell write nothing (`[R-026]`).

**Proof status.** The file is a conditional result: the operator identities below are proved, and the layout-comparison numbers are not. `K_H W = W H`, `[R, K_H] = 0`, `L2` gating `α_i = 0` writing nothing, and whitened roughness `c† A c = a† L a` with `L = S⁺ A S⁺` positive semidefinite whenever `A` is positive semidefinite are **Lean-checked with 0 `sorry`** (only the 3 standard axioms) in [`lean/Mathlib/ObeliskMathlib/PolarBridge.lean`](../../lean/Mathlib/ObeliskMathlib/PolarBridge.lean) and [`lean/Mathlib/ObeliskMathlib/HilbertStructure.lean`](../../lean/Mathlib/ObeliskMathlib/HilbertStructure.lean), and checked numerically in [`engine/coherent_bridge/test_roughness.py`](../../engine/coherent_bridge/test_roughness.py). None is canon. The constructions come from `chatgpt:6b02f5e5` (`obelisk_competitive_advantage_bundle.zip`). Full-Obelisk 3D volume stiffness and rival-geometry identifiability results on native canon cells are recorded in [`lab/native_cell_rival_geometry/README.md`](../../lab/native_cell_rival_geometry/README.md).

**Withdrawn (2026-11-22).** An earlier version of this note, imported in `f33315d`, also claimed that `45°` is resolvable from data, gave a table of rival-prior error floors (`~4%` vs a `60°` cone, `~8%` vs `30°`, `~11%` vs a flat disk, `~65%` vs a cylinder, `~50%` after moving the apex by `0.3`), quoted a soft-prior sample-efficiency benchmark, and carried an apex-holonomy section and a native `2×2` matrix-cone averaging section. Those numbers came from a 32-point cone-surface grid Laplacian, a stand-in that uses only the surface slope metric and the closed angle and leaves out canon cells, their two setpoints, the `[R-033]` density modes, the footprints, `G`, the bridge and the reciprocal observer. They are withdrawn and must not be cited. A rival-geometry result counts only when it runs on the actual cell construction.

## 1. Pairing-preserving dynamics for any learned `H` (`K_H W = W H`)

Setting (from [`coherent-polar-bridge.md`](coherent-polar-bridge.md) §1–2): real footprint columns `B`, `G = B†B`, `S = √G`, `Q = B G^{-1/2}` (a partial isometry with `Q†Q = Π_cell`), and `W = (Q; Π_cell)/√2`. The fixed generator `K = [[0, B], [B†, 0]]` satisfies `K W = W S`.

**Claim.** For any Hermitian `H` on `supp(G)` (`H = Π_cell H Π_cell`), put `J = H − S` and

`K_H = [[Q J Q†, B], [B†, J]]`.

Then (1) `K_H W = W H`, hence `e^{-iτ K_H} W = W e^{-iτ H}`: the interior stays exactly `x(τ) = Q a(τ)` at every `τ`; and (2) `[R, K_H] = 0`, with `R = [[0, Q], [Q†, 0]]`. On the apex path the engine's `joint_generator` returns `W H Wᴴ`, so `K_H W = W H` holds by that definition; a numerical residue there is roundoff of the definition. The identity being proved is the block formula above. Pairing leakage of `Ω = W ρ Wᴴ` is likewise an invariant of the representation (`current_pairing_leakage`), not a measured defect.

*Proof.* (1) Top block: `Q J Q†Q/√2 + BΠ/√2 = Q(J + S)Π/√2 = Q H/√2`, using `B = Q S`. Bottom block: `B†Q/√2 + JΠ/√2 = (S + J)/√2 = H/√2`, using `B†Q = S`. Both equal the blocks of `W H`. (2) `R K_H = [[Q B†, Q J], [Q†Q J Q†, Q†B]] = [[Q S Q†, Q J], [J Q†, S]]` and `K_H R = [[B Q†, Q J Q†Q], [J Q†, B†Q]]`, the same matrix because `J = Π J Π`. ∎

`K = K_S` is the case `H = S`. A learned `H` (for example a function of `L` plus a residual, §2) changes the cell dynamics but never the pairing.

## 2. Cell stiffness `A` and roughness `L = S⁻¹ A S⁻¹`

Each cell's mode is a function `φ_i` on the interior (in `[R-033]`'s realization, `φ_i = √p_i ∈ L²(Ω, dV)`). Its **stiffness matrix** is the Dirichlet form of the physical metric,

`A_ij = ∫_Ω ⟨∇φ_i, ∇φ_j⟩ dV`,

with `dV = r dr dD dθ` and `|∇φ|² = (∂_r φ)² + (∂_D φ)² + r⁻²(∂_θ φ)²` in canon's cylindrical coordinates (`D = 1 − h`).

**Claim.** When the footprint columns are the modes themselves (`B` = the `φ_i` sampled on the interior, so `G_ij = ⟨φ_i, φ_j⟩`), the paired interior `x = Q a = B S⁻¹ a` has gradient energy

`∫ |∇x|² dV = a† (S⁻¹ A S⁻¹) a = a† L a`, with `L = S⁻¹ A S⁻¹`.

*Proof.* `x = Σ_i φ_i c_i` with `c = S⁻¹ a`. Bilinearity of the Dirichlet form gives `∫|∇x|² = c† A c = a† S⁻¹ A S⁻¹ a` (`S` is real symmetric). ∎

**Why it matters.** `G` is built from the measure alone, so a change of coordinates that carries the measure along can reproduce it (`cylinder-transplant-equivalence`, [`density-pyramid-cylinder-audit.md`](density-pyramid-cylinder-audit.md) Theorems 7–8). `A` also uses the metric, which such a change does not preserve. The audit's §8 shows this on surface cell modes (same `G`, worst-cell gradient energy 122 on the cone and 5290 on its cylinder twin). For the 3D native profiles fixed by `[R-034]`, [`native-cell-profiles.md`](native-cell-profiles.md) computes `A` and `L` exactly: `G` is identical on every cone angle and on the same-`G` cylinder twin, and only `A` carries the geometry.

## 3. `L2` per-cell gate on the coupling (`B_α = B diag(α)`)

Give each cell an activation `α_i ∈ [0, 1]` and use `B_α = B diag(α)` in place of `B` everywhere (bridge generator, polar factors, reciprocal observer).

**Claim.** If `α_i = 0`, column `i` of `B_α` is zero, so `e_i ∈ ker(B_α) = ker(G_α) = ker(Q_α)`. The cell's component is then fixed by free evolution under `K_α` and by `R_α`, and it produces no interior write: its correction `η B_α M† v` has zero contribution from cell `i`.

*Proof.* Column `i` of `B diag(α)` is `α_i B e_i = 0`. Then `G_α e_i = B_α†B_α e_i = 0`, and `Q_α e_i = B_α (G_α⁺)^{1/2} e_i = 0` because `e_i ∈ ker(G_α)` is also in the kernel of the pseudo-inverse square root `(G_α⁺)^{1/2}`. The cell blocks of `K_α` and `R_α` act on `e_i` through `B_α` and `Q_α` only. ∎

The gate must sit on `B`, not only on the observer's mask, because free evolution moves amplitude between cells and interior between readings.

> **`[R-037]` (2026-11-22).** The theorem stands, but the gate is no longer how activation enters. Activation is read from the state, `I_i = Tr(R E_i)`, and amplitude that free evolution moves into a cell *is* that cell becoming activated. See [`l2-l3-activation-and-departure.md`](../lenses/l2-l3-activation-and-departure.md) §2.
