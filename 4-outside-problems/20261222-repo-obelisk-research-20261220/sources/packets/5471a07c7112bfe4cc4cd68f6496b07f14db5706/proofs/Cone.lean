/-
Kernel certificate for the genuinely three-dimensional geometric core of
PROOF.md §3. The generic homothety results through `residual_volume_strictMono`
are copied from workstream 15 with attribution. This file closes their open
obligations using the actual unit right circular solid cone, not a ball.
-/
import Mathlib

open Set MeasureTheory Metric
open scoped ENNReal

namespace ObeliskGeometry

/-- Genuine Euclidean three-space, not a scalar interval. -/
abbrev Point3 := EuclideanSpace ℝ (Fin 3)

/-- The homothetic worked scaffold about `o` at scale `scale`. -/
def scaffold (o : Point3) (scale : ℝ) (K : Set Point3) : Set Point3 :=
  AffineMap.homothety o scale '' K

/-- The residual geometric region between scaffold and axiomatic reference body. -/
def residual (o : Point3) (scale : ℝ) (K : Set Point3) : Set Point3 :=
  scaffold o scale K \ K

/-- The outer boundary of the scaffold. -/
def outerBoundary (o : Point3) (scale : ℝ) (K : Set Point3) : Set Point3 :=
  frontier (scaffold o scale K)

/-- A convex axiomatic reference body is strictly enclosed by every dilation of factor greater than one. -/
theorem strict_enclosure
    {K : Set Point3} {o : Point3} (hconv : Convex ℝ K)
    (ho : o ∈ interior K) {scale : ℝ} (hscale : 1 < scale) :
    K ⊆ interior (scaffold o scale K) := by
  simpa [scaffold] using
    hconv.subset_interior_image_homothety_of_one_lt ho scale hscale

/-- Hence the axiomatic reference body is disjoint from the scaffold's outer boundary.
The legacy theorem identifier uses `ideal`; H34516's ideal representation is the scaffold. -/
theorem ideal_disjoint_outerBoundary
    {K : Set Point3} {o : Point3} (hconv : Convex ℝ K)
    (ho : o ∈ interior K) {scale : ℝ} (hscale : 1 < scale) :
    Disjoint K (outerBoundary o scale K) := by
  rw [Set.disjoint_left]
  intro x hxK hxfrontier
  have hxint : x ∈ interior (scaffold o scale K) :=
    strict_enclosure hconv ho hscale hxK
  rw [outerBoundary, frontier] at hxfrontier
  exact hxfrontier.2 hxint

/-- In Euclidean 3-space, homothety scales Lebesgue volume by exactly `scale^3`. -/
theorem scaffold_volume_cubic
    (K : Set Point3) (o : Point3) {scale : ℝ} (hscale : 0 ≤ scale) :
    volume (scaffold o scale K) = ENNReal.ofReal (scale ^ 3) * volume K := by
  simpa [scaffold, finrank_euclideanSpace, abs_of_nonneg (pow_nonneg hscale 3)] using
    (MeasureTheory.Measure.addHaar_image_homothety volume o scale K)

/-- Compact convex bodies with an interior center have the claimed real-valued
residual-volume identity; it is derived from Haar/Lebesgue scaling and measure
subtraction, not postulated. -/
theorem residual_volume_cubic
    {K : Set Point3} {o : Point3} (hcompact : IsCompact K)
    (hconv : Convex ℝ K) (ho : o ∈ interior K)
    {scale : ℝ} (hscale : 1 < scale) :
    volume.real (residual o scale K) = (scale ^ 3 - 1) * volume.real K := by
  have hsubInt : K ⊆ interior (scaffold o scale K) := strict_enclosure hconv ho hscale
  have hsub : K ⊆ scaffold o scale K := hsubInt.trans interior_subset
  have hscCompact : IsCompact (scaffold o scale K) := by
    exact hcompact.image (AffineMap.homothety_continuous o scale)
  rw [residual, measureReal_sdiff hsub hcompact.isClosed.measurableSet
    hscCompact.measure_lt_top.ne]
  have hscale0 : 0 ≤ scale := (zero_lt_one.trans hscale).le
  rw [measureReal_def, scaffold_volume_cubic K o hscale0]
  rw [ENNReal.toReal_mul, ENNReal.toReal_ofReal (pow_nonneg hscale0 3)]
  rw [← measureReal_def]
  ring

/-- Positive-body volume and a factor `scale>1` force a positive residual region. -/
theorem residual_volume_pos
    {K : Set Point3} {o : Point3} (hcompact : IsCompact K)
    (hconv : Convex ℝ K) (ho : o ∈ interior K)
    (hvol : 0 < volume.real K) {scale : ℝ} (hscale : 1 < scale) :
    0 < volume.real (residual o scale K) := by
  rw [residual_volume_cubic hcompact hconv ho hscale]
  have hfactor2 : 0 < scale ^ 2 + scale + 1 := by nlinarith [sq_nonneg scale]
  have hfactor : 0 < scale ^ 3 - 1 := by
    nlinarith [mul_pos (sub_pos.mpr hscale) hfactor2]
  exact mul_pos hfactor hvol

/-- Larger positive homothety factors give genuinely nested scaffolds. -/
theorem scaffold_mono
    {K : Set Point3} {o : Point3} (hconv : Convex ℝ K)
    (ho : o ∈ K) {scale₁ scale₂ : ℝ} (hscale₁ : 0 ≤ scale₁)
    (hscale₂ : 0 < scale₂) (h12 : scale₁ ≤ scale₂) :
    scaffold o scale₁ K ⊆ scaffold o scale₂ K := by
  rintro y ⟨x, hx, rfl⟩
  refine ⟨AffineMap.homothety o (scale₁ / scale₂) x, ?_, ?_⟩
  · rw [AffineMap.homothety_eq_lineMap]
    exact hconv.lineMap_mem ho hx ⟨div_nonneg hscale₁ hscale₂.le,
      (div_le_one hscale₂).2 h12⟩
  · rw [← AffineMap.homothety_mul_apply]
    congr 1
    field_simp

/-- Nesting of scaffolds induces nesting of the residual regions. -/
theorem residual_mono
    {K : Set Point3} {o : Point3} (hconv : Convex ℝ K)
    (ho : o ∈ K) {scale₁ scale₂ : ℝ} (hscale₁ : 0 ≤ scale₁)
    (hscale₂ : 0 < scale₂) (h12 : scale₁ ≤ scale₂) :
    residual o scale₁ K ⊆ residual o scale₂ K := by
  exact sdiff_subset_sdiff (scaffold_mono hconv ho hscale₁ hscale₂ h12) Subset.rfl

/-- Difference of residual volumes at two scales obeys the cubic law. -/
theorem residual_volume_difference
    {K : Set Point3} {o : Point3} (hcompact : IsCompact K)
    (hconv : Convex ℝ K) (ho : o ∈ interior K)
    {scale₁ scale₂ : ℝ} (hscale₁ : 1 < scale₁) (hscale₂ : 1 < scale₂) :
    volume.real (residual o scale₂ K) - volume.real (residual o scale₁ K) =
      (scale₂ ^ 3 - scale₁ ^ 3) * volume.real K := by
  rw [residual_volume_cubic hcompact hconv ho hscale₂,
    residual_volume_cubic hcompact hconv ho hscale₁]
  ring

/-- At strictly larger scales, a positive-volume body gains positive residual volume. -/
theorem residual_volume_strictMono
    {K : Set Point3} {o : Point3} (hcompact : IsCompact K)
    (hconv : Convex ℝ K) (ho : o ∈ interior K) (hvol : 0 < volume.real K)
    {scale₁ scale₂ : ℝ} (hscale₁ : 1 < scale₁) (h12 : scale₁ < scale₂) :
    volume.real (residual o scale₁ K) < volume.real (residual o scale₂ K) := by
  have hscale₂ : 1 < scale₂ := hscale₁.trans h12
  have hsum : 0 < scale₂ ^ 2 + scale₂ * scale₁ + scale₁ ^ 2 := by positivity
  have hcubic : 0 < scale₂ ^ 3 - scale₁ ^ 3 := by
    nlinarith [mul_pos (sub_pos.mpr h12) hsum]
  have hd := residual_volume_difference hcompact hconv ho hscale₁ hscale₂
  nlinarith [mul_pos hcubic hvol]

/-!
Cone specialization of the generic certificate above (copied with attribution
from workstream 15).  `solidCone3` is the semantic carrier `K`; its frontier is
the target boundary.  `scaffold` is the actual enclosing scaffold representation,
while the carrier and target boundary are explicitly non-material references.
No ball is identified with the cone.
-/

/-- Orthogonal projection to the circular cross-section plane. -/
def horizontal (p : Point3) : EuclideanSpace ℝ (Fin 2) :=
  !₂[p 0, p 1]

/-- The literal closed solid right circular cone of base radius `R`, height `H`,
base at `z=0`, and apex at `z=H`.  The core certificate below specializes to
`R=H=1`; no general positivity claim for invalid parameters is made. -/
def solidCone3 (R H : ℝ) : Set Point3 :=
  {p | 0 ≤ p 2 ∧ p 2 ≤ H ∧ ‖horizontal p‖ ≤ R * (1 - p 2 / H)}

/-- Unit-radius, unit-height specialization used for all discharged obligations. -/
def unitCone3 : Set Point3 := solidCone3 1 1

/-- Explicit axial point strictly between the base and apex. -/
noncomputable def unitConeCenter : Point3 := !₂[0, 0, (1 / 2 : ℝ)]

lemma horizontal_continuous : Continuous horizontal := by
  unfold horizontal
  fun_prop

lemma horizontal_norm_le (p : Point3) : ‖horizontal p‖ ≤ ‖p‖ := by
  have hfull := EuclideanSpace.norm_sq_eq p
  have hhorizontal := EuclideanSpace.norm_sq_eq (horizontal p)
  simp [horizontal, Fin.sum_univ_succ, Real.norm_eq_abs] at hfull hhorizontal
  change ‖horizontal p‖ ^ 2 = p 0 ^ 2 + p 1 ^ 2 at hhorizontal
  nlinarith [sq_nonneg (p 2), norm_nonneg p, norm_nonneg (horizontal p)]

lemma unitCone3_isClosed : IsClosed unitCone3 := by
  change IsClosed {p : Point3 |
    0 ≤ p 2 ∧ p 2 ≤ 1 ∧ ‖horizontal p‖ ≤ 1 * (1 - p 2 / 1)}
  simpa only [Set.setOf_and, div_one, one_mul, Pi.sub_apply] using
    (isClosed_le continuous_const (PiLp.continuous_apply 2 _ 2)).inter
    ((isClosed_le (PiLp.continuous_apply 2 _ 2) continuous_const).inter
      (isClosed_le horizontal_continuous.norm
        (continuous_const.sub (PiLp.continuous_apply 2 _ 2))))

lemma unitCone3_isBounded : Bornology.IsBounded unitCone3 := by
  rw [isBounded_iff_forall_norm_le]
  refine ⟨2, ?_⟩
  intro p hp
  change 0 ≤ p 2 ∧ p 2 ≤ 1 ∧ ‖horizontal p‖ ≤ 1 * (1 - p 2 / 1) at hp
  norm_num at hp
  have hr : ‖horizontal p‖ ≤ 1 := by linarith [norm_nonneg (horizontal p)]
  have hx : |p 0| ≤ 1 := by
    have := PiLp.norm_apply_le (horizontal p) (0 : Fin 2)
    simpa [horizontal, Real.norm_eq_abs] using this.trans hr
  have hy : |p 1| ≤ 1 := by
    have := PiLp.norm_apply_le (horizontal p) (1 : Fin 2)
    simpa [horizontal, Real.norm_eq_abs] using this.trans hr
  have hsq := EuclideanSpace.norm_sq_eq p
  simp [Fin.sum_univ_succ, Real.norm_eq_abs] at hsq
  rw [abs_le] at hx hy
  nlinarith [sq_abs (p 0), sq_abs (p 1), norm_nonneg p]

/-- The actual unit solid cone is compact. -/
theorem unitCone3_compact : IsCompact unitCone3 := by
  exact Metric.isCompact_iff_isClosed_bounded.2
    ⟨unitCone3_isClosed, unitCone3_isBounded⟩

/-- The actual unit solid cone is convex. -/
theorem unitCone3_convex : Convex ℝ unitCone3 := by
  intro x hx y hy a b ha hb hab
  change 0 ≤ x 2 ∧ x 2 ≤ 1 ∧ ‖horizontal x‖ ≤ 1 * (1 - x 2 / 1) at hx
  change 0 ≤ y 2 ∧ y 2 ≤ 1 ∧ ‖horizontal y‖ ≤ 1 * (1 - y 2 / 1) at hy
  norm_num at hx hy
  change 0 ≤ (a • x + b • y) 2 ∧ (a • x + b • y) 2 ≤ 1 ∧
    ‖horizontal (a • x + b • y)‖ ≤
      1 * (1 - (a • x + b • y) 2 / 1)
  norm_num
  constructor
  · simp only [PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]
    nlinarith
  constructor
  · simp only [PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]
    nlinarith
  · have htri : ‖horizontal (a • x + b • y)‖ ≤
        ‖a • horizontal x‖ + ‖b • horizontal y‖ := by
      have heq : horizontal (a • x + b • y) =
          a • horizontal x + b • horizontal y := by
        ext i
        fin_cases i <;> simp [horizontal]
      rw [heq]
      exact norm_add_le _ _
    have haNorm : ‖a‖ = a := by simpa [Real.norm_eq_abs] using abs_of_nonneg ha
    have hbNorm : ‖b‖ = b := by simpa [Real.norm_eq_abs] using abs_of_nonneg hb
    rw [norm_smul, norm_smul, haNorm, hbNorm] at htri
    simp only [PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]
    nlinarith

lemma unitConeCenter_horizontal : horizontal unitConeCenter = 0 := by
  ext i
  fin_cases i <;> simp [horizontal, unitConeCenter]

/-- A concrete open 3-ball lies in the cone, proving genuine axial interior. -/
lemma unitConeCenter_ball_subset :
    ball unitConeCenter (1 / 8 : ℝ) ⊆ unitCone3 := by
  intro p hp
  rw [mem_ball, dist_eq_norm] at hp
  have hzNorm := PiLp.norm_apply_le (p - unitConeCenter) (2 : Fin 3)
  have hzabs : |p 2 - 1 / 2| < (1 / 8 : ℝ) := by
    have : ‖p 2 - (1 / 2 : ℝ)‖ ≤ ‖p - unitConeCenter‖ := by
      simpa [unitConeCenter] using hzNorm
    rw [Real.norm_eq_abs] at this
    exact this.trans_lt hp
  have hhorizontal : ‖horizontal p‖ < (1 / 8 : ℝ) := by
    have hproj : ‖horizontal (p - unitConeCenter)‖ ≤ ‖p - unitConeCenter‖ :=
      horizontal_norm_le (p - unitConeCenter)
    have heq : horizontal (p - unitConeCenter) = horizontal p := by
      ext i
      fin_cases i <;> simp [horizontal, unitConeCenter]
    rw [heq] at hproj
    exact hproj.trans_lt hp
  change 0 ≤ p 2 ∧ p 2 ≤ 1 ∧ ‖horizontal p‖ ≤ 1 * (1 - p 2 / 1)
  norm_num
  constructor
  · rw [abs_lt] at hzabs
    linarith
  constructor
  · rw [abs_lt] at hzabs
    linarith
  · rw [abs_lt] at hzabs
    norm_num at hzabs ⊢
    linarith

/-- The displayed axial center is in the topological interior of the cone. -/
theorem unitConeCenter_mem_interior : unitConeCenter ∈ interior unitCone3 := by
  rw [mem_interior_iff_mem_nhds, Metric.mem_nhds_iff]
  exact ⟨1 / 8, by norm_num, unitConeCenter_ball_subset⟩

/-- The unit cone has positive ordinary three-dimensional Lebesgue volume,
derived from its contained open ball rather than an assumed cone-volume formula. -/
theorem unitCone3_volume_pos : 0 < volume.real unitCone3 := by
  rw [measureReal_def]
  apply ENNReal.toReal_pos
  · exact ((Metric.measure_ball_pos volume unitConeCenter
      (by norm_num : (0 : ℝ) < 1 / 8)).trans_le
        (measure_mono unitConeCenter_ball_subset)).ne'
  · exact unitCone3_compact.measure_lt_top.ne

/-- Strict enclosure specialized to the actual unit cone. -/
theorem unitCone3_strict_enclosure {scale : ℝ} (hscale : 1 < scale) :
    unitCone3 ⊆ interior (scaffold unitConeCenter scale unitCone3) :=
  strict_enclosure unitCone3_convex unitConeCenter_mem_interior hscale

/-- Target-boundary/scaffold-boundary disjointness for the actual unit cone. -/
theorem unitCone3_disjoint_outerBoundary {scale : ℝ} (hscale : 1 < scale) :
    Disjoint unitCone3 (outerBoundary unitConeCenter scale unitCone3) :=
  ideal_disjoint_outerBoundary unitCone3_convex unitConeCenter_mem_interior hscale

/-- Cubic residual-volume law specialized to the actual unit cone. -/
theorem unitCone3_residual_volume_cubic {scale : ℝ} (hscale : 1 < scale) :
    volume.real (residual unitConeCenter scale unitCone3) =
      (scale ^ 3 - 1) * volume.real unitCone3 :=
  residual_volume_cubic unitCone3_compact unitCone3_convex
    unitConeCenter_mem_interior hscale

/-- Every actual unit-cone scaffold at scale greater than one has positive gap. -/
theorem unitCone3_residual_volume_pos {scale : ℝ} (hscale : 1 < scale) :
    0 < volume.real (residual unitConeCenter scale unitCone3) :=
  residual_volume_pos unitCone3_compact unitCone3_convex
    unitConeCenter_mem_interior unitCone3_volume_pos hscale

/-- Nested actual unit-cone residual regions. -/
theorem unitCone3_residual_mono {scale₁ scale₂ : ℝ}
    (hscale₁ : 0 ≤ scale₁) (hscale₂ : 0 < scale₂) (h12 : scale₁ ≤ scale₂) :
    residual unitConeCenter scale₁ unitCone3 ⊆
      residual unitConeCenter scale₂ unitCone3 :=
  residual_mono unitCone3_convex (interior_subset unitConeCenter_mem_interior)
    hscale₁ hscale₂ h12

/-- Strictly increasing scale gives strictly increasing actual cone-gap volume. -/
theorem unitCone3_residual_volume_strictMono {scale₁ scale₂ : ℝ}
    (hscale₁ : 1 < scale₁) (h12 : scale₁ < scale₂) :
    volume.real (residual unitConeCenter scale₁ unitCone3) <
      volume.real (residual unitConeCenter scale₂ unitCone3) :=
  residual_volume_strictMono unitCone3_compact unitCone3_convex
    unitConeCenter_mem_interior unitCone3_volume_pos hscale₁ h12

/-- Non-vacuous joined scale-two certificate for the cone itself, not a ball. -/
theorem unitCone3_scale_two_certificate :
    unitCone3 ⊆ interior (scaffold unitConeCenter 2 unitCone3) ∧
    Disjoint unitCone3 (outerBoundary unitConeCenter 2 unitCone3) ∧
    residual unitConeCenter 1 unitCone3 ⊆ residual unitConeCenter 2 unitCone3 ∧
    volume.real (residual unitConeCenter 2 unitCone3) =
      7 * volume.real unitCone3 ∧
    0 < volume.real unitCone3 ∧
    0 < volume.real (residual unitConeCenter 2 unitCone3) := by
  refine ⟨unitCone3_strict_enclosure (by norm_num),
    unitCone3_disjoint_outerBoundary (by norm_num), ?_, ?_,
    unitCone3_volume_pos, unitCone3_residual_volume_pos (by norm_num)⟩
  · exact unitCone3_residual_mono (by norm_num) (by norm_num) (by norm_num)
  · convert unitCone3_residual_volume_cubic (by norm_num : (1 : ℝ) < 2) using 1 <;>
      norm_num

#check solidCone3
#check unitCone3_compact
#check unitCone3_convex
#check unitConeCenter_mem_interior
#check unitCone3_volume_pos
#check unitCone3_strict_enclosure
#check unitCone3_disjoint_outerBoundary
#check unitCone3_residual_volume_cubic
#check unitCone3_residual_volume_pos
#check unitCone3_residual_mono
#check unitCone3_residual_volume_strictMono
#check unitCone3_scale_two_certificate

#print axioms unitCone3_compact
#print axioms unitCone3_convex
#print axioms unitConeCenter_mem_interior
#print axioms unitCone3_volume_pos
#print axioms unitCone3_strict_enclosure
#print axioms unitCone3_disjoint_outerBoundary
#print axioms unitCone3_residual_volume_cubic
#print axioms unitCone3_residual_volume_pos
#print axioms unitCone3_residual_mono
#print axioms unitCone3_residual_volume_strictMono
#print axioms unitCone3_scale_two_certificate

-- Dependencies of the reused generic results invoked by the specialization.
#print axioms strict_enclosure
#print axioms ideal_disjoint_outerBoundary
#print axioms residual_volume_cubic
#print axioms residual_volume_pos
#print axioms residual_mono
#print axioms residual_volume_strictMono

end ObeliskGeometry
