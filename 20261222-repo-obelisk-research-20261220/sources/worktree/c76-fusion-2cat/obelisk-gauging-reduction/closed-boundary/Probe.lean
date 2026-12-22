import Obelisk
import ObeliskV6.Analysis.Gauging.C76GaugingSeparation
open ObeliskV6.Bridges
open Obelisk.Readings.ClosureMemory
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms C76Gauging.transport
#print axioms C76Gauging.collision
#print axioms ObeliskV6.Bridges.CosetTransport.end_iff
def DualCount (f : E → E → E) :=
  ((List.finRange 8).filter (fun a => f a a == 0)).length

theorem guarded (i : Fin 4) (l : Fin 3) :
    (∃ A, CosetTransport.Decorates GluingRecovery.zero QuaternionFourClass.tt i l A ∧
      CosetTransport.Table A D ∧ DualCount D = 6) ∧
    (∃ A, CosetTransport.Decorates C76Gauging.C76 QuaternionFourClass.tt i l A ∧
      CosetTransport.Table A H ∧ DualCount H = 2) := by
  obtain ⟨⟨A,ha,ta,_⟩,⟨B,hb,tb,_⟩⟩ := C76Gauging.transport i l
  exact ⟨⟨A,ha,ta,by decide +kernel⟩,⟨B,hb,tb,by decide +kernel⟩⟩
#print axioms guarded

open ObeliskSearch
theorem one_future (s t : Unit → Prop) :
    SameFuture (fun _ _ : Unit => True) s t ↔ (s () ↔ t ()) := by
  have a : Irredundant (fun _ _ : Unit => True) := fun i j h =>
    False.elim (h (Subsingleton.elim i j))
  rw [memory_iff a]
  simp [Hit]
  have e (u : Unit → Prop) : (∃ p, u p) ↔ u () := by
    constructor
    · rintro ⟨⟨⟩,h⟩; exact h
    · exact fun h => ⟨(),h⟩
  rw [e s,e t]
#print axioms one_future

namespace Boundary
open CosetTransport
open QuaternionFourClass (G tt univ)
open GluingRecovery (Matches)

-- The zero phase denotes the identity 1-endomorphism. Gauge is the naturality
-- equation for an invertible 2-cell, with two unrestricted point phases.
def Returns (u : T) := Gauge (composeT true u u) (fun _ _ => 0)

theorem swap_return {t : Bool} {u : T} (h : Valid t true u) :
    Returns u ↔ t = false := by
  obtain ⟨a,e,hu⟩ := CosetTransport.complete h
  have p : Valid t (shift a) u := by rw [e]; exact h
  have k := multiply a a p p hu hu
  rw [e] at k
  have z : Represents t false (fun _ _ => 0) 0 := by
    refine ⟨rfl,fun _ => 0,fun s g => ⟨0,?_⟩⟩
    simp [canon,phase,shift]
  have c := classes (mul_valid h h)
    (show Valid t (true ^^ true) (fun _ _ => 0) from by
      intro s g j; refine ⟨0,?_⟩; simp [factor]) k z
  have test : ∀ t a, shift a = true → (prod t a a = 0 ↔ t = false) := by decide +kernel
  rw [← test t a e,c]
  exact ⟨fun y => ⟨rfl,y⟩,fun y => y.2⟩

theorem any_decoration (t : Bool) (i : Fin 4) (l : Fin 3) (A : Dec)
    (ok : Decorates (bulk t) tt i l A) :
    (∃ u, Allowed A true u) ∧ ∀ u, Allowed A true u → (Returns u ↔ t = false) := by
  have same : Matches (bulk t) (bulk t) := by
    have e : (fun a b c d => bulk t a b c d - bulk t a b c d) = GluingRecovery.zero := by
      funext a b c d
      simp [GluingRecovery.zero]
    unfold Matches
    rw [e]; exact GluingRecovery.flat univ
  obtain ⟨v,h⟩ := reduce_all same tt QuaternionDomainWall.tt_central rfl i l A ok
  constructor
  · refine ⟨fun s g => canon t 4 s g + (v (s ^^ true) g - v s g),?_⟩
    apply (h _ _).mpr
    have r : adjust v true (fun s g => canon t 4 s g + (v (s ^^ true) g - v s g)) =
        canon t 4 := by funext s g; simp [adjust]
    rw [r]; exact canonical t 4
  · intro u hu
    have r := swap_return ((h true u).mp hu)
    unfold Returns at *
    rw [← natural v true true u u] at r
    simpa only [Bool.xor_self,show ∀ w : T, adjust v false w = w by
      intro w; funext s g; simp [adjust]] using r

theorem every_axis (t : Bool) (i : Fin 4) (l : Fin 3) :
    (∃ A, Decorates (bulk t) tt i l A) ∧
    ∀ A, Decorates (bulk t) tt i l A →
      (∃ u, Allowed A true u) ∧ ∀ u, Allowed A true u → (Returns u ↔ t = false) :=
  ⟨⟨model t l,base t tt QuaternionDomainWall.tt_central rfl i l⟩,any_decoration t i l⟩

theorem actual_bulk : bulk true = C76Gauging.C76 ∧ bulk false = GluingRecovery.zero :=
  ⟨rfl,rfl⟩
end Boundary
#print axioms Boundary.swap_return
#print axioms Boundary.any_decoration
#print axioms Boundary.every_axis
#print axioms Boundary.actual_bulk
