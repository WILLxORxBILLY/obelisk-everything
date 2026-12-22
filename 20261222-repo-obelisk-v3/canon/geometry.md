# Geometry and Reference

Single canonical authority for the fixed reference `A`, apex designation, cylindrical coordinates, the 45° canonical cone `C`, universal two-setpoint admissibility, departure `d`, scale contraction `T_c`, the meridional swap `Φ`, and each cell's axle `P → Φ(P)` with its vertical projection onto `Γ₀`.

| Status | Meaning |
|---|---|
| `Foundational Stipulation` | Given by founder ruling; every stipulation cites `[R-NNN]` in [`canon/rulings.jsonl`](rulings.jsonl). |
| `Definition` | Names a mathematical object or quantity. |
| `Derived Theorem` | Proved from statements above it (machine-checked in [`lean/Canon/`](../lean/Canon/)). |
| `Corollary` | Follows directly from a statement above it. |
| `Boundary / Edge Case` | Limiting or degenerate case checked explicitly. |

## 1. Fixed reference and coordinates

**1.1 Fixed axiom `A`.** `Foundational Stipulation` `[R-001]`
Each reference space is indexed by one independently given, externally established, fixed axiom `A`. Changing `A` defines a different space. Nothing inside the space selects, evaluates, or alters `A`.

**1.2 Apex designation.** `Foundational Stipulation` `[R-001]`
The unique apex point `r = 0, h = 1` of the canonical cone designates `A` and is called the **reference location**. This is a fixed geometric assignment, not an operation.

**1.3 Coordinates.** `Definition`
Ambient locations are written in cylindrical coordinates `(r, θ, h)` with radius `r ≥ 0` from the centerline, angular coordinate `θ ∈ [0, 2π)` about the centerline, and height `h` along it. On the centerline `r = 0` (including the apex), `θ` is non-unique.

**1.4 Common unit scale.** `Foundational Stipulation` `[R-001]`
`r` and `h` share one common Euclidean unit scale in which the canonical cone has height `1` and base radius `1`.

**1.5 Unlabeled angle.** `Foundational Stipulation` `[R-007]`
`θ` is purely geometric. No value or direction of `θ` carries a primitive pole label; primitive angular orientation is polarity only.

**1.6 Height orientation.** `Foundational Stipulation` `[R-001]`
Height is oriented increasingly from the base `h = 0` toward the apex `h = 1`, inducing the total preorder `P ≼_h Q ⇔ h_P ≤ h_Q` with Euclidean distance `|h_2 - h_1|` along the centerline.

## 2. Canonical cone and exterior sites

**2.1 Apex-depth coordinate.** `Definition`
`D(h) = 1 - h`. On the canonical 45° cone, `D(h)` equals the surface radius at height `h`.

**2.2 Canonical solid cone `C`.** `Definition`
`C = { (r, θ, h) : 0 ≤ h ≤ 1, 0 ≤ r ≤ 1 - h }`.
Named parts: **conical surface** (`r = 1 - h`), **base** (`h = 0, 0 ≤ r ≤ 1`), **base rim** (`r = 1, h = 0`), **centerline** (`r = 0, 0 ≤ h ≤ 1`), and **apex** (`r = 0, h = 1`).

**2.3 Unique apex and 45° sides.** `Corollary`
At `h = 1`, `0 ≤ r ≤ 1 - h` forces `r = 0`, so the apex is unique. In any constant-`θ` half-plane, `r + h = 1` has rise `1` and run `1` in the common unit (1.4), making 45° with both the base and the centerline.

**2.4 Exterior site.** `Definition`
An **exterior site** is a fixed coordinate location `P = (r, θ, h)` with `0 ≤ h < 1` and `r ≥ 1 - h`.

**2.5 Exterior sites are off the centerline.** `Corollary`
Since `0 ≤ h < 1`, `r ≥ 1 - h > 0`, so every exterior site has a unique `θ` and lies strictly below the apex.

## 3. Universal two-setpoint admissibility and departure

**3.1 Setpoints and arms.** `Definition`
For an exterior site `P = (r, θ, h)`:
- **radial setpoint:** `P_r = (1 - h, θ, h)` (constant `θ, h`);
- **vertical setpoint:** `P_v = (r, θ, 1 - r)` (constant `r, θ`).

The **radial arm** is the segment `P → P_r` and the **vertical arm** is `P → P_v`. A setpoint is **valid** when it belongs to `C`.

**3.2 Universal two-setpoint admissibility.** `Foundational Stipulation` `[R-005]`
An exterior site `P` satisfies two-setpoint admissibility iff both `P_r` and `P_v` are valid points of `C` at the site's own `θ` along orthogonal projection directions. No outer cylinder is postulated; admissibility alone determines which exterior sites are cells.

**3.3 Derived radial admissibility bound.** `Derived Theorem`
An exterior site `P = (r, θ, h)` (`0 ≤ h < 1, r ≥ 1 - h`) has both setpoints in `C` iff `1 - h ≤ r ≤ 1` (hence `0 < r ≤ 1`).

*Proof.* `P_r = (1 - h, θ, h)` satisfies `0 ≤ h < 1` and `r = 1 - h`, so `P_r ∈ C` always. `P_v = (r, θ, 1 - r)` satisfies `r = 1 - (1 - r)` identically, so `P_v ∈ C ⇔ 0 ≤ 1 - r ≤ 1 ⇔ 0 ≤ r ≤ 1`. Combined with `r ≥ 1 - h > 0`, this gives `1 - h ≤ r ≤ 1`. ∎

**3.4 Cell and cell domain `E`.** `Definition`
A **cell** is a fixed admissible exterior site. By 3.3, the cell domain is:
`E = { (r, θ, h) : 0 ≤ h < 1, 1 - h ≤ r ≤ 1 }`.
Together, `C ∪ E = { (r, θ, h) : 0 ≤ h < 1, 0 ≤ r ≤ 1 } ∪ { apex }` (derived unit-radius envelope, not a postulated wall).

**3.5 Orthogonal arms of equal length.** `Derived Theorem`
For every cell `P = (r, θ, h) ∈ E`, the radial and vertical projection directions are orthogonal and both arms have equal Euclidean length:
`dist(P, P_r) = dist(P, P_v) = r + h - 1 = r - D(h)`.

*Proof.* `P` and `P_r` share `(θ, h)`, giving `r - (1 - h) = r + h - 1 ≥ 0`. `P` and `P_v` share `(r, θ)`, giving `h - (1 - r) = r + h - 1`. Since `r > 0` (2.5), the radial direction is well-defined and orthogonal to the centerline. ∎

**3.6 Departure.** `Definition`
**Departure** is `d : E → [0, 1)`, `d(P) = r + h - 1 = r - D(h)`. It induces the total preorder `P ≼_d Q ⇔ d(P) ≤ d(Q)` with equivalence `P ∼_d Q ⇔ d(P) = d(Q)` whose ordered quotient is `[0, 1)`.

**3.7 Departure bounds and base closure.** `Corollary`
For every cell, `0 ≤ d ≤ h < 1`, with `d = 0 ⇔ r = 1 - h` (the conical surface below the apex). At `h = 0`, `1 ≤ r ≤ 1` forces `r = 1` and `d = 0` (base rim only).

## 4. Scale coordinate and apex contraction

**4.1 Scale coordinate `s`.** `Definition`
For `0 ≤ h < 1`, `s(h) = -log(1 - h) = -log D(h)` (natural logarithm; equivalently `D = e^{-s}`, `h = 1 - e^{-s}`). Undefined at `h = 1`.

**4.2 Contraction `T_c`.** `Definition`
For `0 < c ≤ 1`, `T_c(r, θ, h) = (c·r, θ, 1 - c·(1 - h))` is Euclidean scaling by `c` about the apex.

**4.3 Scale theorem.** `Derived Theorem`
For `0 < c, c' ≤ 1`:
1. `T_c` fixes the apex and maps `C` onto `{ p ∈ C : h ≥ 1 - c }`.
2. For `h < 1`, `D(h') = c·D(h)` and `s(h') = s(h) - log c` with `-log c ≥ 0`.
3. `T_c ∘ T_{c'} = T_{c·c'}` and scale shifts add: `-log(c·c') = (-log c) + (-log c')`.
4. `s(0) = 0`, `s` is strictly increasing on `[0, 1)`, and `s → ∞` as `h → 1⁻`.
5. For every cell `P ∈ E`, `T_c(P) ∈ E` satisfies `1 - c ≤ h' < 1`, `1 - h' ≤ r' ≤ c`, and `d' = c·d`. For `c < 1`, `T_c(E)` is a proper subset of `E`.

*Proof.* Direct algebraic substitution in `(r', h') = (c·r, 1 - c·(1 - h))`: `1 - h' = c(1 - h)`, `r' - (1 - h') = c(r - (1 - h)) = c·d`, and `r' ≤ c ≤ 1`. Since `c < 1` excludes `r' = 1`, `T_c(E) ⊊ E`. ∎

## 5. Meridional swap `Φ` and volumes

**5.1 Meridional swap.** `Derived Theorem`
Let `E° = { (r, θ, h) : 0 ≤ h < 1, 1 - h < r ≤ 1 }`, `I° = { (r, θ, h) : 0 ≤ h < 1, 0 < r < 1 - h }`, and `Γ₀ = { (r, θ, h) : 0 ≤ h < 1, r = 1 - h }`. Define:
`Φ(r, θ, h) = (1 - h, θ, 1 - r)` (equivalently `(r, D) ↦ (D, r)`).
1. **Involution & bijection:** `Φ(E°) = I°`, `Φ(I°) = E°`, and `Φ ∘ Φ = id`.
2. **Fixed interface:** `Φ(p) = p` for every `p ∈ Γ₀`.
3. **Apex extension:** `Φ` extends continuously to the apex (fixing it), since Euclidean apex distance `√(r² + (1 - h)²)` is preserved.
4. **Centerline exclusion:** `Φ` has no continuous extension to `r = 0, 0 ≤ h < 1`, because `(ε, θ, h) ↦ (1 - h, θ, 1 - ε)` depends on `θ` as `ε → 0⁺`.
5. **Meridional isometry:** At fixed `θ`, `Φ` is reflection across `r + h = 1` with `DΦ = [[0, -1], [-1, 0]]`, `det DΦ = -1`, preserving unsigned meridional area.
6. **3D Jacobian and volumes:** `Φ` is not a 3D Euclidean isometry on any open set; its cylindrical volume factor is `J_3D = (1 - h)/r ∈ (0, 1)` on `E°`. The 3D volumes are `vol(C) = π/3` and `vol(E) = 2π/3` (ratio `vol(E) / vol(C) = 2`).

*Proof.* Items 1–4 follow immediately from swapping `r` and `1 - h`. Item 5: reflection across unit normal `(1, 1)/√2` sends `(r, h) ↦ (1 - h, 1 - r)`. Item 6: `r' dr' dθ' dh' = (1 - h) |det DΦ| dr dθ dh = ((1 - h)/r) r dr dθ dh`. Integrating `π(1 - h)²` over `[0, 1]` yields `vol(C) = π/3`, and `π(1 - (1 - h)²)` yields `vol(E) = 2π/3`. ∎

**5.2 Cell axle.** `Foundational Stipulation` `[R-033]` `[R-034]`
The **axle** of a cell `P ∈ E` is the two-sided segment from `P` to its swap partner `Φ(P)`, at the cell's own `θ`. Its exterior end is `P ∈ E`; its interior end is `Φ(P) ∈ C`. The axle's two ends map, by vertical projection onto `Γ₀` (5.3), to the cell's two highest-density spots (`fields_and_state 2.10`).

**5.3 Vertical projection onto the boundary.** `Definition`
For `0 ≤ r ≤ 1`, `π_v(r, θ, h) = (r, θ, 1 - r)`: the point of the conical surface at the same `(r, θ)`.

**5.4 Axle-end theorem.** `Derived Theorem`
Write a cell as `P = (1 - b, θ, a)` (`fields_and_state 3.2`), with departure `d = a - b`. Then:
1. `Φ(P) = (1 - a, θ, b)`, `π_v(P) = P_v = (1 - b, θ, b)` and `π_v(Φ(P)) = P_r = (1 - a, θ, a)`. The axle's exterior end projects to the vertical setpoint and its interior end to the radial setpoint.
2. In the meridional `(r, h)` plane, `P`, `P_r`, `Φ(P)`, `P_v` are the vertices of a square of side `d`. Its diagonal `P_r P_v` lies along `Γ₀` and has length `√2 d`; its diagonal `P Φ(P)` (the axle) is perpendicular to `Γ₀`.
3. The two diagonals share the midpoint `M = (1 - (a + b)/2, θ, (a + b)/2) ∈ Γ₀`. In `(r, h)` components, `Φ(P) - M = -(d/2)(1, 1)`: the inward unit normal of `Γ` times the length `d/√2`, and `P - M = (d/2)(1, 1)` points outward by the same length.
4. **Coalescence.** `d = 0 ⇔ P = Φ(P) = P_r = P_v = M`; then the axle is a single point of `Γ₀`.

*Proof.* (1) `Φ(r, θ, h) = (1 - h, θ, 1 - r)` with `(r, h) = (1 - b, a)`; `π_v` keeps `r` and sets `h = 1 - r`. (2) `P` and `P_r` share `h = a`, `P` and `P_v` share `r = 1 - b`, `Φ(P)` and `P_r` share `r = 1 - a`, `Φ(P)` and `P_v` share `h = b`; each side has length `a - b`. (3) Average the coordinates of either pair; `(1 - a) - (1 - (a + b)/2) = b - (a + b)/2 = -d/2`. (4) Every coordinate difference above is a multiple of `d`. ∎

## 6. Boundary and edge cases

- **`h = 0` (base):** `r = 1`, `d = 0`, `P_r = P_v = P = (1, θ, 0)` on the base rim. `Boundary / Edge Case`
- **`h → 1⁻` (apex limit):** `D → 0⁺`, `s → ∞`, `d < 1`. No cell has `h = 1`. At fixed `0 < r ≤ 1`, `P_r → apex` while `P_v = (r, θ, 1 - r)` stays fixed below the apex and `d → r`. `Boundary / Edge Case`
- **`r = 1` (outer bound):** `P_v = (1, θ, 0)` on base rim, `d = h` (maximum departure at height `h`). `Boundary / Edge Case`
- **`r = 1 - h` (interface `Γ₀`):** `d = 0`, `P_r = P_v = P = Φ(P)`; the axle and both peak spots coalesce at `P` (5.4). Shared by `C` and `E`. `Boundary / Edge Case`

## Scope table (what is NOT stipulated here)

| Topic | Status in `canon/geometry.md` | Where it lives |
|---|---|---|
| Dynamical laws, propagation speed, field equations | Unspecified | `theory/dynamics/` |
| Semantic meaning of height `h` or scale `s` (entropy, energy, compatibility) | Unspecified (`[R-017]`) | Domain realizations / `theory/lenses/` |
| Quantum 4D lift (`H_2(C)`), Bloch sphere, Minkowski cone | Not stipulated in canon (`[R-030]`) | `theory/lenses/quantum-4d-bridge.md` |
| Fields, state, moments, `L1`/`L2`/`L3`/`G` | Defined separately | `canon/fields_and_state.md`, `canon/measurement.md` |
| Native cell density profile: family, widths, angular extent, relative peak strengths, taper, normalization, `d → 0` treatment | Model choices (`[R-034]`) | `theory/dynamics/`, `engine/coherent_bridge/` |
| Engine realization of `A` | Selected implementation realization, not a stipulation (`[R-038]`): a declared, fixed apex boundary parameter `apex_alpha` (self-adjoint extension at the apex); its value comes from the domain's reference specification and is never fitted. `L1`'s mechanism stays open (`measurement 3.1`) | [`theory/dynamics/apex-reference-extension.md`](../theory/dynamics/apex-reference-extension.md), `engine/coherent_bridge/apex_engine.py` |
