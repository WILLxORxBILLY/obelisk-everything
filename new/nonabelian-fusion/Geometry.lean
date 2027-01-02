import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Analysis.InnerProductSpace.Basic

set_option autoImplicit false
namespace DiskGeometry

-- The height used in the application is artanh of the fiber norm.
theorem complete_disk {D Y : Type*} [MetricSpace D] [MetricSpace Y] [ProperSpace Y]
    (π : D → Y) (height : D → ℝ)
    (base : ∀ x y, dist (π x) (π y) ≤ dist x y)
    (rad : ∀ x y, height x ≤ height y + dist x y)
    (bundle : ∀ K : Set Y, IsCompact K → ∀ M : ℝ,
      IsCompact {x : D | π x ∈ K ∧ height x ≤ M}) :
    ProperSpace D ∧ CompleteSpace D := by
  have proper : ProperSpace D := by
    constructor
    intro y r
    apply (bundle _ (isCompact_closedBall (π y) r) (height y+r)).of_isClosed_subset
      Metric.isClosed_closedBall
    intro x hx
    have h := Metric.mem_closedBall.mp hx
    exact ⟨Metric.mem_closedBall.mpr ((base x y).trans h),
      (rad x y).trans (add_le_add_right h _)⟩
  exact ⟨proper,complete_of_proper⟩

-- Continuous radial endpoint into a discrete subset of the disk.
theorem unique_zero {D : Type*} [TopologicalSpace D] [ConnectedSpace D]
    (Z : Set D) [DiscreteTopology Z] (endpt : D → D) (cont : Continuous endpt)
    (lands : ∀ x, endpt x ∈ Z) (fixed : ∀ x ∈ Z, endpt x = x) :
    ∃ z ∈ Z, (∀ x, endpt x = z) ∧ (∀ x ∈ Z, x = z) := by
  let F : D → Z := fun x => ⟨endpt x,lands x⟩
  have hc : Continuous F := cont.subtype_mk lands
  obtain ⟨d⟩ := (inferInstance : Nonempty D)
  have h (x : D) : endpt x = endpt d :=
    congrArg Subtype.val ((isPreconnected_range hc).subsingleton
      (Set.mem_range_self x) (Set.mem_range_self d))
  exact ⟨_,lands d,h,fun x hx => (fixed x hx).symm.trans (h x)⟩

-- No fixed point on the base is assumed. The terminal disk point
-- need not lie on the zero section. The output is a Mathlib homotopy.
theorem fixed_contractible {H Y D : Type*} [TopologicalSpace D] [ConnectedSpace D]
    [TopologicalSpace Y] (actD : H → D → D) (actY : H → Y → Y)
    (i : C(Y,D)) (π : C(D,Y)) (retract : ∀ x, π (i x) = x)
    (ieq : ∀ g x, actD g (i x) = i (actY g x))
    (peq : ∀ g x, actY g (π x) = π (actD g x))
    (R : C(unitInterval × D,D))
    (eqv : ∀ g t x, actD g (R (t,x)) = R (t,actD g x))
    (start : ∀ x, R (0,x) = x)
    (Z : Set D) [DiscreteTopology Z] (lands : ∀ x, R (1,x) ∈ Z)
    (fixed : ∀ x ∈ Z, R (1,x) = x) :
    ContractibleSpace {y : Y // ∀ g, actY g y = y} := by
  obtain ⟨z,_,finish,_⟩ := unique_zero Z (fun x => R (1,x))
    (R.continuous.comp (continuous_const.prodMk continuous_id)) lands fixed
  have hz (g : H) : actY g (π z) = π z := by
    have t : actD g z = z :=
      (congrArg (actD g) (finish z).symm).trans ((eqv g 1 z).trans (finish _))
    rw [peq,t]
  let S := {y : Y // ∀ g, actY g y = y}
  let f : unitInterval × S → Y := fun w => π (R (w.1,i w.2.val))
  have cf : Continuous f := π.continuous.comp (R.continuous.comp
    (continuous_fst.prodMk (i.continuous.comp (continuous_subtype_val.comp continuous_snd))))
  have keep (w : unitInterval × S) (g : H) : actY g (f w) = f w := by
    unfold f
    rw [peq,eqv,ieq,w.2.property]
  apply (contractible_iff_id_nullhomotopic _).mpr
  refine ⟨⟨π z,hz⟩,⟨⟨⟨fun w => ⟨f w,keep w⟩,cf.subtype_mk keep⟩,?_,?_⟩⟩⟩
  · intro x
    apply Subtype.ext
    change π (R (0,i x.val)) = x.val
    rw [start,retract]
  · intro x
    apply Subtype.ext
    change π (R (1,i x.val)) = π z
    exact congrArg π (finish _)

#print axioms complete_disk
#print axioms unique_zero
#print axioms fixed_contractible
end DiskGeometry
