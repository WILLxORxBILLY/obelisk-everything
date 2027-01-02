import Transport
import Realization
import Index
import Connect

set_option autoImplicit false

namespace Assembly
open Support Support.Atlas

variable {G D X E : Type} [MetricSpace D] [ConnectedSpace D]

-- The hyperplane is invariant under the lift because it is a cone in
-- the B coordinate. No connectedness premise on this preimage is needed.
theorem lastEdge {K : Type} [Zero K]
    (act : G → D → D) (Z : Set D) [DiscreteTopology Z]
    (R : C(unitInterval × D,D)) (radial : Transport.Radial act Z R)
    (coef : D → K) (preserved : ∀ t x, coef x = 0 → coef (R (t,x)) = 0)
    (row : Set D) (existsRow : row.Nonempty) (vanish : ∀ z ∈ row, coef z = 0)
    (closed : IsClosed row) (rel : IsOpen {z : {x // coef x = 0} | z.val ∈ row})
    (star : D) (cross : star ∉ row) : coef star ≠ 0 := by
  obtain ⟨centre,_,endpt,_⟩ := DiskGeometry.unique_zero Z (fun x => R (1,x))
    (R.continuous.comp (continuous_const.prodMk continuous_id)) radial.2.2.1 radial.2.2.2
  let S := {x : D // coef x = 0}
  let U := {z : S | z.val ∈ row}
  have both : IsClopen U := ⟨closed.preimage continuous_subtype_val,rel⟩
  have along (x : D) (hx : coef x = 0) : x ∈ row ↔ centre ∈ row := by
    let p : unitInterval → S := fun t => ⟨R (t,x),preserved t x hx⟩
    have cont : Continuous p :=
      (R.continuous.comp (continuous_id.prodMk continuous_const)).subtype_mk _
    have whole := both.preimage cont
    have e : p 0 ∈ U ↔ p 1 ∈ U := by
      change (0 : unitInterval) ∈ p ⁻¹' U ↔ (1 : unitInterval) ∈ p ⁻¹' U
      rcases isClopen_iff.mp whole with empty|full
      · rw [empty]; simp
      · rw [full]; simp
    change R (0,x) ∈ row ↔ R (1,x) ∈ row at e
    rw [radial.2.1,endpt] at e
    exact e
  obtain ⟨x,hx⟩ := existsRow
  exact fun h => cross ((along star h).mpr ((along x (vanish x hx)).mp hx))

variable [Group G] [DecidableEq E] [TopologicalSpace X]
    (c : Atlas G X E)

-- For each finite subgroup the invariant positive plane, radial lift
-- and terminal set may differ. The disk and its zero section are common.
theorem geometry (laws : c.Laws) (smooth : c.Smoothing) (link : c.Strata)
    (fixed : ∀ x g, c.fix x g ↔ c.move g x = x)
    (patch : ∀ x, IsOpen {y | c.chart x y}) (self : ∀ x, c.chart x x)
    (act : G → D → D)
    (i : C(X,D)) (p : C(D,X)) (retract : ∀ x, p (i x) = x)
    (ieq : ∀ g x, act g (i x) = i (c.move g x))
    (peq : ∀ g x, c.move g (p x) = p (act g x))
    (radial : ∀ H : FinSub G, ∃ Z : Set D, DiscreteTopology Z ∧
      ∃ R : C(unitInterval × D,D), Transport.Radial (fun h : H.val => act h.val) Z R) :
    c.Geometry := by
  have fixedSpace (H : FinSub G) : ContractibleSpace {x // c.Fixed (· ∈ H.val) x} := by
    obtain ⟨Z,disc,R,hR⟩ := radial H
    have eq : c.Fixed (· ∈ H.val) = fun x => ∀ h : H.val, c.move h.val x = x := by
      funext x
      apply propext
      exact ⟨fun u h => (fixed _ _).mp (u h.val h.property),
        fun u g hg => (fixed _ _).mpr (u ⟨g,hg⟩)⟩
    rw [eq]
    exact Transport.contract _ (fun h : H.val => c.move h.val) i p retract
      (fun h => ieq h.val) (fun h => peq h.val) Z R hR
  refine ⟨laws,smooth,link,?_,?_⟩
  · intro H
    have := fixedSpace H
    obtain ⟨x,hx⟩ := (inferInstance : Nonempty {x // c.Fixed (· ∈ H.val) x}).some
    exact ⟨x,hx⟩
  · intro H
    have := fixedSpace H
    exact Connect.chains c patch self _

#print axioms lastEdge
#print axioms geometry
end Assembly
