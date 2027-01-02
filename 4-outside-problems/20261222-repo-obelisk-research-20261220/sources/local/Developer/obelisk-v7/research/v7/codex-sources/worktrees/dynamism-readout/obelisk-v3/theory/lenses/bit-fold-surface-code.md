---
title: Bit-Preserving Fold & Planar CSS Quantum Surface Code Lift
status: proved-theorem
layer: lens
sources:
  - obelisk-v2/2031/
  - engine/quantum/
  - OBELISK_ORTHOGONAL_QUANTUM_PASS_20261121.md
breaks_ceilings:
  - order3-non-pairwise
---

# Bit-Preserving Fold & Planar CSS Quantum Surface Code Lift

Shows that the classical `bit-preserving-fold` construction from `obelisk-v2/2031/` lifts cleanly to a **planar CSS (Calderbank–Shor–Steane) quantum stabilizer code** (Kitaev surface-code family) on the discretized meridional `(a, b)` cell lattice.

## 1. Classical bit-preserving fold on the cell lattice

Discretize the meridional cell triangle `{ 0 ≤ b ≤ a < 1 }` into an `L × L` lattice of cells (edges carrying binary bits `x ∈ 𝔽_2^n`).
- Each elementary plaquette (2D face in `(a, b)` spanned by four adjacent cells) imposes an even-parity cycle check (`H_Z x = 0 mod 2`, zero discrete curl / holonomy).
- Each interior vertex (meeting of four adjacent cells) imposes a dual star/divergence check (`H_X z = 0 mod 2`, zero discrete divergence).
- A **bit-preserving fold** maps a boundary state across `Γ` via the meridional swap `Φ: (a, b) ↦ (b, a)` while preserving the logical parity coset (`x ↦ x + im(H_X^⊤)`).

## 2. Exact CSS orthogonality theorem (`H_X H_Z^⊤ = 0 mod 2`)

Place one physical qubit on every edge `e` of an `L × L` planar grid with rough (open) top/bottom boundaries and smooth (closed) left/right boundaries:
- **Vertex (`X`-type) stabilizers:** For each vertex `v`, `A_v = ∏_{e ∋ v} X_e` (rows of parity-check matrix `H_X`).
- **Plaquette (`Z`-type) stabilizers:** For each face `f`, `B_f = ∏_{e ∈ ∂f} Z_e` (rows of parity-check matrix `H_Z`).

**Theorem (Commutativity / CSS Condition):**
Every vertex `v` and every plaquette `f` share either `0` edges or `2` edges. Consequently:

`H_X H_Z^⊤ = 0 (mod 2)`

so every `A_v` commutes with every `B_f` (`[A_v, B_f] = 0`).

**Code parameters `[[n, k, d]]` for the `L × L` planar surface patch:**
- Physical qubits: `n = L² + (L - 1)²`
- Independent stabilizers: `n - 1` (`L(L-1)` vertex checks + `L(L-1)` plaquette checks)
- Logical qubits: `k = n - (rank H_X + rank H_Z) = 1`
- Logical `Z̄`: minimum-weight path connecting smooth-to-smooth boundaries (`d_Z = L`)
- Logical `X̄`: minimum-weight dual path (min-cut) connecting rough-to-rough boundaries (`d_X = L`)
- Code distance: `d = min(d_X, d_Z) = L`.

All algebraic invariants (`H_X H_Z^⊤ = 0 mod 2`, `k = 1`, `d_X = d_Z = L`, and logical operator anti-commutation `{X̄, Z̄} = 0`) are machine-verified for `L = 2, 3, 4, 5` in [`engine/quantum/`](../../engine/quantum/).

## 3. Why this breaks the `order3-non-pairwise` ceiling

In the surface code, every stabilizer check has weight `3` (boundary) or `4` (bulk). A single-qubit or pairwise marginal measurement yields `⟨X_e⟩ = ⟨Z_e⟩ = ⟨Z_e Z_{e'}⟩ = 0` on logical code states — completely blind to the encoded bit! The encoded logical information lives strictly in **non-local topological parity strings** spanning the lattice, matching the statistical-order (row 6) case of (`theory/dynamics/order3-contextuality-holonomy.md`).
