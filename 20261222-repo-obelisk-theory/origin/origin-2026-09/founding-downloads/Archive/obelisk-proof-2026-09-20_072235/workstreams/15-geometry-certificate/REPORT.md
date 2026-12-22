# Geometry kernel certificate report

## Verdict

`Certificate.lean` kernel-checks a genuinely three-dimensional realization in

```lean
EuclideanSpace ℝ (Fin 3)
```

It proves the homothetic scaffold results requested from PROOF.md §3 for an arbitrary compact convex body with a chosen interior center. The target residual-volume identity is **derived** from Mathlib's Haar/Lebesgue homothety theorem and measure subtraction; it is not an axiom or a hypothesis.

A concrete closed unit 3-ball discharges every generic hypothesis, has exact volume `4π/3`, and at scale two has an exactly certified residual volume `28π/3`. This is an honest full-volume 3D witness. It is explicitly called a ball, **not** a cone.

The right circular solid cone from the prose is separately defined as `solidCone3 R H`. Its cone-specific compactness, convexity, interior-point, and base-times-height volume obligations remain open in this workstream. No cone theorem is claimed by substitution of the ball witness.

## Primitive definitions

```lean
abbrev Point3 := EuclideanSpace ℝ (Fin 3)

def scaffold (o : Point3) (scale : ℝ) (K : Set Point3) : Set Point3 :=
  AffineMap.homothety o scale '' K

def residual (o : Point3) (scale : ℝ) (K : Set Point3) : Set Point3 :=
  scaffold o scale K \ K

def outerBoundary (o : Point3) (scale : ℝ) (K : Set Point3) : Set Point3 :=
  frontier (scaffold o scale K)
```

These are editor-supplied formal definitions implementing the authorial scaffold/gap imagery. They are not empirical claims.

## Kernel-proved theorem statements

All quantification below is Lean's displayed quantification; `volume.real` is ordinary real-valued Lebesgue volume obtained from the finite ENNReal measure.

### Strict enclosure and boundary separation

```lean
theorem strict_enclosure
    {K : Set Point3} {o : Point3} (hconv : Convex ℝ K)
    (ho : o ∈ interior K) {scale : ℝ} (hscale : 1 < scale) :
    K ⊆ interior (scaffold o scale K)
```

```lean
theorem ideal_disjoint_outerBoundary
    {K : Set Point3} {o : Point3} (hconv : Convex ℝ K)
    (ho : o ∈ interior K) {scale : ℝ} (hscale : 1 < scale) :
    Disjoint K (outerBoundary o scale K)
```

The second result is strict outer-boundary separation: every point of `K` is in the scaffold interior, hence no point of `K` is on its frontier.

### Cubic scaling and positive residual volume

```lean
theorem scaffold_volume_cubic
    (K : Set Point3) (o : Point3) {scale : ℝ} (hscale : 0 ≤ scale) :
    volume (scaffold o scale K) =
      ENNReal.ofReal (scale ^ 3) * volume K
```

```lean
theorem residual_volume_cubic
    {K : Set Point3} {o : Point3} (hcompact : IsCompact K)
    (hconv : Convex ℝ K) (ho : o ∈ interior K)
    {scale : ℝ} (hscale : 1 < scale) :
    volume.real (residual o scale K) =
      (scale ^ 3 - 1) * volume.real K
```

```lean
theorem residual_volume_pos
    {K : Set Point3} {o : Point3} (hcompact : IsCompact K)
    (hconv : Convex ℝ K) (ho : o ∈ interior K)
    (hvol : 0 < volume.real K) {scale : ℝ} (hscale : 1 < scale) :
    0 < volume.real (residual o scale K)
```

The proof chain is: Mathlib's `Measure.addHaar_image_homothety` gives determinant scaling; `finrank ℝ Point3 = 3`; strict enclosure gives `K ⊆ scaffold`; compactness gives finiteness and measurability; `measureReal_sdiff` subtracts the ideal volume. Thus no displayed volume identity is assumed.

### Nesting and strict increase

```lean
theorem scaffold_mono
    {K : Set Point3} {o : Point3} (hconv : Convex ℝ K)
    (ho : o ∈ K) {scale₁ scale₂ : ℝ} (hscale₁ : 0 ≤ scale₁)
    (hscale₂ : 0 < scale₂) (h12 : scale₁ ≤ scale₂) :
    scaffold o scale₁ K ⊆ scaffold o scale₂ K
```

```lean
theorem residual_mono
    {K : Set Point3} {o : Point3} (hconv : Convex ℝ K)
    (ho : o ∈ K) {scale₁ scale₂ : ℝ} (hscale₁ : 0 ≤ scale₁)
    (hscale₂ : 0 < scale₂) (h12 : scale₁ ≤ scale₂) :
    residual o scale₁ K ⊆ residual o scale₂ K
```

```lean
theorem residual_volume_difference
    {K : Set Point3} {o : Point3} (hcompact : IsCompact K)
    (hconv : Convex ℝ K) (ho : o ∈ interior K)
    {scale₁ scale₂ : ℝ} (hscale₁ : 1 < scale₁)
    (hscale₂ : 1 < scale₂) :
    volume.real (residual o scale₂ K) -
        volume.real (residual o scale₁ K) =
      (scale₂ ^ 3 - scale₁ ^ 3) * volume.real K
```

```lean
theorem residual_volume_strictMono
    {K : Set Point3} {o : Point3} (hcompact : IsCompact K)
    (hconv : Convex ℝ K) (ho : o ∈ interior K)
    (hvol : 0 < volume.real K)
    {scale₁ scale₂ : ℝ} (hscale₁ : 1 < scale₁)
    (h12 : scale₁ < scale₂) :
    volume.real (residual o scale₁ K) <
      volume.real (residual o scale₂ K)
```

This certifies both set nesting and positive difference volume for strictly increasing scales when the body has positive volume.

## Concrete nonvacuous 3D witness

```lean
def unitBall3 : Set Point3 := Metric.closedBall 0 1
```

Kernel-proved facts:

- `unitBall3_compact : IsCompact unitBall3`
- `unitBall3_convex : Convex ℝ unitBall3`
- `zero_mem_unitBall3_interior : (0 : Point3) ∈ interior unitBall3`
- `unitBall3_volume_pos : 0 < volume.real unitBall3`
- `unitBall3_volume_exact : volume.real unitBall3 = Real.pi * 4 / 3`

The joint scale-two certificate is:

```lean
theorem unitBall3_scale_two_certificate :
    unitBall3 ⊆ interior (scaffold 0 2 unitBall3) ∧
    Disjoint unitBall3 (outerBoundary 0 2 unitBall3) ∧
    volume.real (residual 0 2 unitBall3) =
      7 * volume.real unitBall3 ∧
    0 < volume.real (residual 0 2 unitBall3)
```

and the explicit shell value is:

```lean
theorem unitBall3_scale_two_volume_exact :
    volume.real (residual 0 2 unitBall3) = 28 * Real.pi / 3
```

Positive ordinary 3D Lebesgue volume rules out a line-, plane-, or relabeled scalar-interval witness.

## Cone-specific written scope (not kernel-proved here)

The intended solid cone is recorded literally as

```lean
def solidCone3 (R H : ℝ) : Set Point3 :=
  {p | 0 ≤ p 2 ∧ p 2 ≤ H ∧
    p 0 ^ 2 + p 1 ^ 2 ≤ R ^ 2 * (1 - p 2 / H) ^ 2}
```

For `R > 0` and `H > 0`, a complete cone specialization still needs proofs of:

1. `IsCompact (solidCone3 R H)`;
2. `Convex ℝ (solidCone3 R H)`;
3. an explicit `o ∈ interior (solidCone3 R H)` (for example an axial point strictly between base and apex);
4. `0 < volume.real (solidCone3 R H)`;
5. optionally the exact formula `volume.real (solidCone3 R H) = Real.pi * R^2 * H / 3`.

Items 1–4 suffice to instantiate every generic enclosure, disjointness, nesting, positivity, and cubic-scaling theorem above. Item 5 is needed only for a closed-form numeric cone volume. These were not discharged within this workstream; the report does not present them as proved.

## Assumption classification

- **Author-stated qualitative role:** an ideal body, an enclosing scaffold, and residual space that can shrink or expand.
- **Editor-added representation:** Euclidean 3-space, convexity, compactness, an interior homothety center, Lebesgue volume, and homothetic evolution.
- **Mathematical hypotheses:** those displayed in each theorem (`Convex`, `IsCompact`, positive body volume, center in the interior, scale inequalities).
- **Empirical claims:** none. The certificate establishes coherence and mathematical consequences only.

Consequential hypotheses are visible. Without positive body volume, residual positivity does not follow from the formula (lower-dimensional compact convex sets are immediate zero-volume counterexamples). Without `o ∈ interior K`, strict enclosure can fail. Without convexity, radial contraction toward `o` need not stay in `K`, so scaffold nesting can fail.

## Verification and foundations

The final direct compiler invocation returned exit `0` using the pinned project and toolchain. See `verifier.log` for the actual captured output and command. Every exported theorem listed above reports only standard Mathlib/Lean foundations:

```text
[propext, Classical.choice, Quot.sound]
```

No `sorryAx`, custom target axiom, `sorry`, `admit`, or `native_decide` appears in the successful axiom reports.

`verify.sh` was written to scan forbidden proof escapes, compile the absolute source from the read-only pinned Mathlib project, and capture output. Its packaged invocation was blocked by execution policy at the `chmod` step and was not retried. Therefore the direct compiler exit is the executed verification; script execution itself remains unverified. Also, the only edit after that successful direct compile was adding `#check` commands that print theorem signatures; no theorem definition or proof body changed.

Two linter warnings remain (`unnecessarySimpa` and `unnecessarySeqFocus`); neither is a proof error.

## Artifacts

- `Certificate.lean` — definitions, generic theorems, explicit witness, cone definition, theorem signature checks, axiom reports.
- `verify.sh` — reproducible verifier (present, policy-blocked at packaged invocation).
- `verifier.log` — actual successful direct compiler output plus the blocked script attempt.
- `TELEMETRY.json` — observed command/status and obligation ledger.
- `Probe.lean` — retained API/proof probe; diagnostic only, not part of the certificate.
