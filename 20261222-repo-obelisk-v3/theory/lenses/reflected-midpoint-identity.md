---
title: Reflected Midpoint Identity and Branch-Basis Balance
status: conditional-result
layer: lens
sources:
  - canon/geometry.md
  - theory/lenses/symmetry-and-geometry.md
  - reports/20261124-cursor-sessions-closeout.md
  - turn-master-1/history/CODEX_SHARES/zx/record/turns/turn_008.md (read-only archive)
  - turn-master-1/history/CODEX_SHARES/zx/record/turns/turn_009.md (read-only archive)
breaks_ceilings: []
---

# Reflected midpoint identity and branch-basis balance

**Plain words.** Take any exterior cell and its meridional reflection inside the cone, and put a probability weight `p` on the exterior point and `1 − p` on its interior partner. Their probability-weighted position lies on the conical boundary if and only if `p = 1/2`, which is also the unique point where the binary interior/exterior measurement entropy equals `1` bit. Quantum coherence between the two branches does not enter this position mean, and equal total interior/exterior mass without reflected pairing does not suffice.

This note distills the exact derivation from the archived `zx` thread (turns 8–9) and distinguishes it from both the axial geometric centroids (`h = 1/4` for the cone vs. `h = 5/8` for the exterior `E`; corrected 2026-12-05 from an earlier `7/12`) and the spectral fold entropy (`0` at `r = D`) recorded elsewhere in `obelisk-v3`.

## 1. Reflected pair midpoint (hand proof)

Write `D = 1 − h`. Fix an exterior cell `P_E = (r, h)` at a fixed azimuth `θ` with `0 < D < r ≤ 1`, and its meridional reflection `P_I = Φ(P_E) = (D, 1 − r)` ([`canon/geometry.md`](../../canon/geometry.md) §6.5).

With weight `1/2` at each partner, the probability-weighted center in the meridional plane is

```
C = (P_E + P_I) / 2 = ( (r + D) / 2,  1 − (r + D) / 2 ),
```

which satisfies `r_C + h_C = 1`, the exact equation of the conical boundary `Γ`. In setpoint coordinates `a = h`, `b = 1 − r`, the center height is

```
h_C = (a + b) / 2,
```

the midpoint of that cell's two boundary heights (not necessarily `h = 1/2`).

## 2. Qubit branch-basis equivalence and 1-bit entropy (hand proof)

Encode the two reflected locations as orthogonal basis states `|E⟩, |I⟩` with general density matrix

```
ρ = [ p   c   ]
    [ c*  1−p ],        |c|² ≤ p(1 − p),
```

and diagonal position observables `r̂ = diag(r, D)` and `ĥ = diag(1 − D, 1 − r)`.

**Proposition (hand proof).** For every `0 < D < r ≤ 1` and every valid density matrix `ρ`:

```
⟨r̂ + ĥ − 1⟩ = Tr(ρ (r̂ + ĥ − I)) = p(r − D) + (1 − p)(D − r) = (2p − 1)(r − D).
```

Since `r − D > 0` and the binary branch-measurement entropy `H(E/I) = −p log_2 p − (1 − p) log_2(1 − p)` attains its unique maximum `1` bit at `p = 1/2`,

```
⟨r̂ + ĥ − 1⟩ = 0    ⟺    p = 1/2    ⟺    H(E/I) = 1 bit.
```

**Role of coherence and distinction from other entropies:**
- Off-diagonal coherence `c` does not enter `⟨r̂ + ĥ − 1⟩`. A coherent balanced superposition (`|c| = 1/2`, von Neumann entropy `S(ρ) = 0`) and an incoherent balanced mixture (`c = 0`, `S(ρ) = 1` bit) have the exact same boundary midpoint and the exact same `1`-bit `E/I` branch-measurement entropy.
- The equivalence holds **classically** (setting `c = 0`); the qubit form only shows that balance coexists with coherence without deriving a coupling or quantum advantage.
- This `1`-bit branch entropy is a **different distribution** from the spectral-fold eigenvalue entropy of `M = D I + r Q_θ` (which is `0` at `r = D`) and from the uniform cylindrical-volume branch-label entropy `H_2(1/3) ≈ 0.9183` bits ([`symmetry-and-geometry.md`](symmetry-and-geometry.md) §2).

## 3. Field extension and limitations

Let `μ_E` be a normalized probability measure on `E°`, set `μ_I = Φ_* μ_E` to be its reflected interior partner, and form `μ = ½(μ_E + μ_I)`. Because `Φ` negates `r + h − 1`,

```
∫ (r + h − 1) dμ = 0.
```

**Limitations:**
- **Reflected pairing is essential.** Merely putting total probability `1/2` in the interior and `1/2` in the exterior without pairing `μ_I = Φ_* μ_E` does **not** place the center on `Γ`.
- **3D Cartesian centroid can lie inside the cone.** For a reflected field distributed across multiple azimuths `θ`, every individual pair's midpoint lies on `Γ`, but averaging `(x, y, h)` in 3D Cartesian space pulls the combined centroid inward (e.g., an axisymmetric ring on `Γ` has its 3D centroid on the centerline inside the cone).
- **No dynamics or semantics derived.** The identity does not select a coupling between interior and exterior fields or assign an operational meaning to height `h`.

## 4. Proof versus numerical evidence

- **Proof status:** Elementary exact algebra in the meridional plane and on `2 × 2` Hermitian matrices (hand proof above, recovered from `zx/record/turns/turn_008.md` and `turn_009.md`).
- **Numerical evidence:** The archived thread reports checking `4,495` rational `(r, D)` pairs in its scratch pass; no standalone checker script exists in `obelisk-v3/engine/checks_2031/`.
