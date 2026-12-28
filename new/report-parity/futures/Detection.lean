import Signs
import FaceSpan

/-! From a watched final label to the three local identities on six sites. -/
namespace Detection
open Turns Cross Paths Signs
set_option autoImplicit false
set_option maxHeartbeats 60000000
set_option maxRecDepth 60000
set_option synthInstance.maxSize 4096

def Spans (S : G → Prop) := ∀ r, ∃ z, S z ∧ B z r = true

variable {c : Table} {S : G → Prop}

theorem hitsAll (span : Spans S) : FaceSpan.Hitting (seen S) := by
  have geom : ∀ i j : Site, i ≠ j → ∀ z : G, B z (edge i j) = true →
      ∃ k, Tri i j k ∧ (z = edge i k ∨ z = edge j k) := by decide +kernel
  intro i j ne
  obtain ⟨z,h,b⟩ := span (edge i j)
  obtain ⟨k,t,rfl|rfl⟩ := geom i j ne z b
  · exact ⟨k,t,.inl h⟩
  · exact ⟨k,t,.inr h⟩

theorem triangle (o : Turns.Order c) (ok : Pass c S) :
    FaceSpan.A (face c) (seen S) := by
  have geom : ∀ i j k, Tri i j k →
      B (edge k i) (edge k j) = true ∧ T (edge k j) (edge k i) = edge i j ∧
      T (edge i j) (edge i j) = edge i j ∧ T (edge i j) (edge k i) = edge k j ∧
      T (edge i j) (edge k j) = edge k i := by decide +kernel
  intro i j k t sel
  obtain ⟨xy,prod,fix,tx,ty⟩ := geom i j k t
  have v := (vanishes c (edge i j) _ _ xy).mp
    (ok _ _ _ (by unfold label; rw [prod,fix]; exact sel))
  rw [prod,off _ _ (self _),tx,ty,sym o (edge k j) (edge k i)] at v
  unfold Axial.err face
  rw [rev j i]
  exact (show ∀ u v w : Bool, (u ^^ false) = (v ^^ w ^^ u) →
    (v ^^ w) = false by decide) _ _ _ v

theorem diagonal (o : Turns.Order c) (ok : Pass c S) :
    FaceSpan.D (face c) (seen S) := by
  have geom : ∀ i j k l, Four i j k l →
      B (edge i l) (edge l j) = true ∧ T (edge l j) (edge i l) = edge i j ∧
      T (edge k l) (edge i j) = edge i j ∧ T (edge k l) (edge i l) = edge i k ∧
      T (edge k l) (edge l j) = edge k j ∧ B (edge i j) (edge k l) = false := by
    decide +kernel
  intro i j k l f sel
  obtain ⟨xy,prod,fix,tx,ty,q⟩ := geom i j k l f
  have v := (vanishes c (edge k l) _ _ xy).mp
    (ok _ _ _ (by unfold label; rw [prod,fix]; exact sel))
  rw [prod,off _ _ q,tx,ty,sym o (edge l j) (edge k l)] at v
  unfold face
  rw [rev l k]
  exact (show ∀ u v w t : Bool, (v ^^ false) = (w ^^ t ^^ u) →
    (u ^^ v) = (w ^^ t) by decide) _ _ _ _ v

theorem path (o : Turns.Order c) (ok : Pass c S) :
    FaceSpan.P (face c) (seen S) := by
  have geom : ∀ i j k l, Four i j k l →
      B (edge l k) (edge k j) = true ∧ T (edge k j) (edge l k) = edge l j ∧
      T (edge i l) (edge l j) = edge i j ∧ T (edge i l) (edge l k) = edge i k ∧
      T (edge i l) (edge k j) = edge k j ∧ B (edge k j) (edge i l) = false := by
    decide +kernel
  intro i j k l f sel
  obtain ⟨xy,prod,last,tx,ty,q⟩ := geom i j k l f
  have v := (vanishes c (edge i l) _ _ xy).mp
    (ok _ _ _ (by unfold label; rw [prod,last]; exact sel))
  rw [prod,off _ _ q,tx,ty,sym o (edge l j) (edge i l),sym o (edge l k) (edge i l)] at v
  unfold face
  exact (show ∀ u v w t : Bool, (w ^^ v) = (t ^^ false ^^ u) →
    (u ^^ v) = (w ^^ t) by decide) _ _ _ _ v

theorem structure_of_pass (o : Turns.Order c) (span : Spans S) (ok : Pass c S) :
    FaceSpan.Cyclic (face c) ∧ PathsAgree (face c) :=
  FaceSpan.force (Signs.reverse o) (by intro i j h; unfold seen; rw [rev j i]; exact h)
    (triangle o ok) (diagonal o ok) (path o ok) (hitsAll span)

#print axioms hitsAll
#print axioms triangle
#print axioms diagonal
#print axioms path
#print axioms structure_of_pass
end Detection
