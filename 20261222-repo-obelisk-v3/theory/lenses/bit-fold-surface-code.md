---
title: Interval-XOR Bit Fold and the Planar CSS Surface Code (known constructions)
status: lens
layer: lens
sources:
  - obelisk-v2/2031/bit-preserving-fold.md
  - obelisk-v2/2031/bit-fold-literature-2026-11-17/
  - engine/quantum/
  - OBELISK_ORTHOGONAL_QUANTUM_PASS_20261121.md
breaks_ceilings:
  - order3-non-pairwise
---

# Interval-XOR Bit Fold and the Planar CSS Surface Code

This lens records two known constructions next to each other: the classical bit-preserving interval fold from `obelisk-v2/2031/`, and the standard planar CSS (Calderbank–Shor–Steane) surface code (Kitaev 2003; Bravyi–Kitaev 1998; Dennis et al. 2002). The surface-code theorem in §2 is textbook and uses nothing about the cone. *(Corrected 2026-12-05: this note was previously filed as `proved-theorem` and described the fold as the meridional swap `Φ`. The fold v2 defined and proved is interval XOR, and `Φ` does not preserve the code; see §1.)*

## 1. The classical bit-preserving fold is interval XOR, not `Φ`

**What v2 defined and proved** (`obelisk-v2/2031/bit-preserving-fold.md`, in the read-only v2 archive). A cell `P = (r, θ, h)` corresponds to the same-angle boundary interval `P_[b,a]` with `b = 1 − r`, `a = h`, `0 ≤ b ≤ a < 1`. For `b ≤ c ≤ a`, the fold composes adjacent intervals by XOR:

`(P_[b,c], x), (P_[c,a], y) → (P_[b,a], x ⊕ y)`.

Fix a public threshold `τ` and put `g(t) = 1{t ≥ τ}`, `U_B(a, b) = B · (g(a) ⊕ g(b))` with `B ~ Bernoulli(1/2)`. The field is the coboundary of a threshold function, i.e. a cut code, and v2's Theorem 1 proves that arbitrary finite subdivision and later contiguous coarsening preserve the bit. v2 makes no claim of literature novelty; its literature pass places the construction in the cut-code and secret-sharing lineage. v2 also says explicitly that "the canonical geometric reflection is a separate, invertible map".

**What the meridional swap `Φ: (a, b) ↦ (b, a)` does to the surface code.** An earlier version of this section said that a bit-preserving fold maps a boundary state across `Γ` by `Φ` "while preserving the logical parity coset". That was a mis-transcription of v2, and under the natural identification it is false. Identify `Φ` with the diagonal reflection of the engine's planar layout (`engine/quantum/surface_code.py`, horizontal edge `h(r, c) ↔ h(c, r)` and vertical edge `v(r, c) ↔ v(c, r)`). For `L = 3, 4, 5` the reflection maps the rows of `H_X` into the row space of `H_Z` and not into that of `H_X`, maps `H_Z` into the row space of `H_X`, and sends `Z̄` to `X̄`. So `Φ` exchanges the two check types and the two logical operators. It does not preserve the code or its logical coset.

What `Φ` does realize is the surface code's known X↔Z (electric–magnetic) duality. Composed with transversal Hadamard, the diagonal reflection is a code automorphism that implements logical Hadamard. This is the known fold-transversal structure (Moussa 2016; Breuckmann & Burton 2022). That is the correct, citable statement about `Φ` here, and it is not an Obelisk-specific result.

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

All algebraic invariants (`H_X H_Z^⊤ = 0 mod 2`, `k = 1`, `d_X = d_Z = L`, and logical operator anti-commutation `{X̄, Z̄} = 0`) are machine-verified for `L = 2, 3, 4, 5` in [`engine/quantum/`](../../engine/quantum/). This is the standard Bravyi–Kitaev planar code, as the engine docstring says.

## 3. Relation to the `order3-non-pairwise` ceiling

The stabilizer checks have weight `3` (boundary) or `4` (bulk). They are the syndrome, not the encoded bit. The logical information lives in weight-`L` strings (`Z̄`, `X̄`), so "order 3" is not the right description of it. For `L ≥ 3` the distance is `d = L > 2`, so no Pauli operator of weight one or two distinguishes logical states: each such operator either anticommutes with some stabilizer (expectation `0`) or lies in the stabilizer group (a fixed value). At `L = 2`, `d = 2` and a weight-two logical operator exists. In that sense the code is a standard example of information invisible to all 1- and 2-qubit marginals, which is why it is listed against the `order3-non-pairwise` ceiling and as row 6 of [`order3-contextuality-holonomy.md`](../dynamics/order3-contextuality-holonomy.md).
