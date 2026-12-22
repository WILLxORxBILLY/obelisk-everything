/-
Kernel certificate for the genuinely three-dimensional geometric core of
PROOF.md §3.  This file deliberately does not call a ball a cone: the concrete
witness below is a Euclidean 3-ball, while `solidCone3` records the intended
cone set separately without asserting the still-unformalized cone volume.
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

/-- The residual geometric region between scaffold and ideal. -/
def residual (o : Point3) (scale : ℝ) (K : Set Point3) : Set Point3 :=
  scaffold o scale K \ K

/-- The outer boundary of the scaffold. -/
def outerBoundary (o : Point3) (scale : ℝ) (K : Set Point3) : Set Point3 :=
  frontier (scaffold o scale K)

/-- A convex ideal is strictly enclosed by every dilation of factor greater than one. -/
theorem strict_enclosure
    {K : Set Point3} {o : Point3} (hconv : Convex ℝ K)
    (ho : o ∈ interior K) {scale : ℝ} (hscale : 1 < scale) :
    K ⊆ interior (scaffold o scale K) := by
  simpa [scaffold] using
    hconv.subset_interior_image_homothety_of_one_lt ho scale hscale

/-- Hence the ideal is disjoint from the scaffold's outer boundary. -/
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

/-- A concrete nonvacuous 3D body used to discharge all generic hypotheses. -/
def unitBall3 : Set Point3 := closedBall 0 1

 theorem unitBall3_compact : IsCompact unitBall3 := by
  exact ProperSpace.isCompact_closedBall 0 1

 theorem unitBall3_convex : Convex ℝ unitBall3 := by
  exact convex_closedBall 0 1

 theorem zero_mem_unitBall3_interior : (0 : Point3) ∈ interior unitBall3 := by
  change (0 : Point3) ∈ interior (closedBall 0 1)
  exact ball_subset_interior_closedBall (by simp)

/-- Its ordinary Lebesgue volume is strictly positive, certifying that the
witness has full three-dimensional measure rather than lying in a line/plane. -/
theorem unitBall3_volume_pos : 0 < volume.real unitBall3 := by
  rw [measureReal_def]
  apply ENNReal.toReal_pos
  · exact (Metric.measure_closedBall_pos volume (0 : Point3) one_pos).ne'
  · exact unitBall3_compact.measure_lt_top.ne

/-- Exact full-dimensional volume of the concrete witness. -/
theorem unitBall3_volume_exact : volume.real unitBall3 = Real.pi * 4 / 3 := by
  rw [measureReal_def, unitBall3, EuclideanSpace.volume_closedBall_fin_three]
  rw [ENNReal.toReal_mul, ENNReal.toReal_pow]
  rw [ENNReal.toReal_ofReal (by positivity : (0 : ℝ) ≤ 1)]
  rw [ENNReal.toReal_ofReal (by positivity : 0 ≤ Real.pi * 4 / 3)]
  norm_num

/-- The scale-two spherical scaffold is strict and has positive residual volume. -/
theorem unitBall3_scale_two_certificate :
    unitBall3 ⊆ interior (scaffold 0 2 unitBall3) ∧
    Disjoint unitBall3 (outerBoundary 0 2 unitBall3) ∧
    volume.real (residual 0 2 unitBall3) = 7 * volume.real unitBall3 ∧
    0 < volume.real (residual 0 2 unitBall3) := by
  constructor
  · exact strict_enclosure unitBall3_convex zero_mem_unitBall3_interior (by norm_num)
  constructor
  · exact ideal_disjoint_outerBoundary unitBall3_convex zero_mem_unitBall3_interior (by norm_num)
  constructor
  · convert residual_volume_cubic unitBall3_compact unitBall3_convex
      zero_mem_unitBall3_interior (by norm_num : (1 : ℝ) < 2) using 1 <;> norm_num
  · exact residual_volume_pos unitBall3_compact unitBall3_convex
      zero_mem_unitBall3_interior unitBall3_volume_pos (by norm_num)

/-- Consequently the scale-two shell has exact ordinary volume `28π/3`. -/
theorem unitBall3_scale_two_volume_exact :
    volume.real (residual 0 2 unitBall3) = 28 * Real.pi / 3 := by
  rw [residual_volume_cubic unitBall3_compact unitBall3_convex
    zero_mem_unitBall3_interior (by norm_num : (1 : ℝ) < 2)]
  rw [unitBall3_volume_exact]
  ring

/-- The explicit intended solid right circular cone from PROOF.md §2–3.
No theorem below identifies the ball witness with this cone. -/
def solidCone3 (R H : ℝ) : Set Point3 :=
  {p | 0 ≤ p 2 ∧ p 2 ≤ H ∧ p 0 ^ 2 + p 1 ^ 2 ≤ R ^ 2 * (1 - p 2 / H) ^ 2}

-- Cone-specific obligations intentionally left outside the proved scope:
-- compactness, convexity, an explicit interior center for R,H>0, and its
-- Lebesgue-volume formula.  Once supplied, the generic theorems above apply
-- verbatim to `solidCone3 R H`.

#check strict_enclosure
#check ideal_disjoint_outerBoundary
#check scaffold_volume_cubic
#check residual_volume_cubic
#check residual_volume_pos
#check scaffold_mono
#check residual_mono
#check residual_volume_difference
#check residual_volume_strictMono
#check unitBall3_volume_exact
#check unitBall3_scale_two_certificate
#check unitBall3_scale_two_volume_exact

#print axioms strict_enclosure
#print axioms ideal_disjoint_outerBoundary
#print axioms scaffold_volume_cubic
#print axioms residual_volume_cubic
#print axioms residual_volume_pos
#print axioms scaffold_mono
#print axioms residual_mono
#print axioms residual_volume_difference
#print axioms residual_volume_strictMono
#print axioms unitBall3_volume_exact
#print axioms unitBall3_scale_two_certificate
#print axioms unitBall3_scale_two_volume_exact

end ObeliskGeometry
