# Actual cone geometry certificate

## Verdict

`ConeCertificate.lean` compiles with the pinned Lean 4.34.0/Mathlib environment and closes worker15's cone-specific obligations for the **unit solid right circular cone** in `EuclideanSpace ℝ (Fin 3)`. It does not substitute a ball and does not assume compactness, convexity, interior, or positive volume.

The specialization is deliberately `R = H = 1`. The exact formula `πR²H/3` was optional and is not claimed here. Positivity is proved instead from a concrete contained three-dimensional open ball.

## Geometric definitions and semantic scope

```lean
abbrev Point3 := EuclideanSpace ℝ (Fin 3)

def horizontal (p : Point3) : EuclideanSpace ℝ (Fin 2) :=
  !₂[p 0, p 1]

def solidCone3 (R H : ℝ) : Set Point3 :=
  {p | 0 ≤ p 2 ∧ p 2 ≤ H ∧
    ‖horizontal p‖ ≤ R * (1 - p 2 / H)}

def unitCone3 : Set Point3 := solidCone3 1 1

noncomputable def unitConeCenter : Point3 := !₂[0, 0, (1 / 2 : ℝ)]
```

The Euclidean norm on `horizontal p` gives circular, not square, cross-sections. Thus `solidCone3 R H` is literally the closed solid right circular cone with base at `z=0` and apex at `z=H` for positive parameters.

As required by the source semantics:

- `unitCone3` is the semantic carrier `K`.
- Its frontier is the target boundary, a mathematical reference rather than a materially occupied object.
- `scaffold unitConeCenter scale unitCone3` is the selected actual enclosing-scaffold representation.
- The scaffold's whole solid interior is not asserted to be material.

These representation choices are editor-added mathematics, not empirical claims.

## Machine-proved cone obligations

The following are proved without target-shaped hypotheses:

```lean
theorem unitCone3_compact : IsCompact unitCone3

theorem unitCone3_convex : Convex ℝ unitCone3

theorem unitConeCenter_mem_interior :
  unitConeCenter ∈ interior unitCone3

theorem unitCone3_volume_pos :
  0 < volume.real unitCone3
```

Proof structure:

1. **Compactness.** The defining inequalities are closed because coordinate evaluation, horizontal projection, and norm are continuous. Boundedness follows from `0 ≤ z ≤ 1`, `‖horizontal p‖ ≤ 1-z ≤ 1`, coordinate bounds, and the Euclidean norm-square identity. Heine–Borel then gives compactness.
2. **Convexity.** For a convex combination, the height constraints are linear. The horizontal radius constraint follows from linearity of `horizontal`, the triangle inequality, nonnegative coefficients, and the two endpoint cone inequalities.
3. **Explicit interior point.** The machine proof establishes
   ```lean
   ball unitConeCenter (1 / 8) ⊆ unitCone3.
   ```
   Hence the axial point `(0,0,1/2)` is in the cone interior.
4. **Positive 3D volume.** Open balls in Euclidean three-space have positive Lebesgue measure. Monotonicity through the displayed contained ball and compactness/finite measure produce `0 < volume.real unitCone3`. This is not an assumed cone-volume formula.

## Specialized worker15 consequences

The generic homothety results through `residual_volume_strictMono` were copied from worker15's `Certificate.lean` with attribution, then instantiated with the actual unit cone:

- `unitCone3_strict_enclosure`: for `1 < scale`, the cone lies in the scaffold interior.
- `unitCone3_disjoint_outerBoundary`: the cone is disjoint from the outer scaffold boundary.
- `unitCone3_residual_volume_cubic`: residual volume is `(scale^3 - 1) * volume.real unitCone3`.
- `unitCone3_residual_volume_pos`: every scale above one has positive residual volume.
- `unitCone3_residual_mono`: residual sets nest with increasing nonnegative scales.
- `unitCone3_residual_volume_strictMono`: residual volume strictly increases with scale above one.

The non-vacuous joined theorem is:

```lean
theorem unitCone3_scale_two_certificate :
    unitCone3 ⊆ interior (scaffold unitConeCenter 2 unitCone3) ∧
    Disjoint unitCone3 (outerBoundary unitConeCenter 2 unitCone3) ∧
    residual unitConeCenter 1 unitCone3 ⊆
      residual unitConeCenter 2 unitCone3 ∧
    volume.real (residual unitConeCenter 2 unitCone3) =
      7 * volume.real unitCone3 ∧
    0 < volume.real unitCone3 ∧
    0 < volume.real (residual unitConeCenter 2 unitCone3)
```

It joins strict enclosure, boundary separation, nesting, cubic residual volume, positive cone volume, and positive residual volume for the cone itself.

## General positive `R,H` argument (written only)

The machine certificate intentionally stops at `R=H=1`. For arbitrary `R>0`, `H>0`, the same norm-defined `solidCone3 R H` has the following standard proof:

- It is closed by continuity of all three defining inequalities.
- It is bounded because `0≤z≤H` and `‖horizontal p‖≤R(1-z/H)≤R`; finite-dimensional Heine–Borel gives compactness.
- It is convex: the right side is affine in `z`, while the horizontal norm is convex by the triangle inequality. Multiplication by positive `R/H` preserves the required inequality.
- At `o=(0,0,H/2)`, choose any positive radius
  `ε < min(H/4, R*H/(4*(H+R)))`. A point within `ε` has valid height, horizontal radius below `ε`, and available cone radius at least `R/2-(R/H)ε > ε`; hence `ball o ε` lies in the cone.
- The contained ball gives positive three-dimensional Lebesgue volume.

This paragraph is a written general proof, not represented as a machine theorem. The exact `πR²H/3` formula remains open/optional.

## Verification

Final command:

```text
/Users/founder/exports/obelisk-proof-2026-09-20_072235/workstreams/07-formal/toolchain/lean-4.34.0-darwin_aarch64/bin/lake env lean /Users/founder/exports/obelisk-proof-2026-09-20_072235/workstreams/21-cone-certificate/ConeCertificate.lean
```

Working directory:

```text
/Users/founder/exports/obelisk-proof-2026-09-20_072235/workstreams/12-real-analysis-certificate/mathlib4
```

Final exit: `0`.

All printed specialized and reused-generic theorem dependencies are exactly:

```text
[propext, Classical.choice, Quot.sound]
```

A source scan found no `sorry`, `admit`, `sorryAx`, custom `axiom`, or `native_decide`. Compiler linter warnings are non-fatal and do not introduce proof assumptions. Full compiler output, signatures, and axiom reports are in `verifier.log`; command/status details are in `VERIFICATION.md`.

## Artifacts

- `ConeCertificate.lean` — accepted source and axiom-print commands.
- `verifier.log` — actual final compiler output.
- `VERIFICATION.md` — verification transcript and command ledger.
- `TELEMETRY.json` — observed telemetry and obligation ledger.
- `Probe.lean` — diagnostic API probe only; not part of the accepted certificate.
