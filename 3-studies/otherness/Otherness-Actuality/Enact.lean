import Evidence
import Memory
noncomputable section
set_option autoImplicit false
namespace Otherness.Actuality
open Otherness.Return Otherness.Invariant
variable {V : Type} [AddCommGroup V] [Module Return.F V]
  {B : LinearMap.BilinForm Return.F V}

def allowed (B : LinearMap.BilinForm Return.F V) (E : V → V → Prop) :=
  (∀ x y, E x y → B x y = 1) ∧
  (∀ q x y, E (turn B q x) (turn B q y) ↔ E x y)

def enact (B : LinearMap.BilinForm Return.F V) (flag : Bool) (x y : V) :=
  flag = true ∧ B x y = 1

theorem rivals (a : B.IsAlt) (f : Bool) : allowed B (enact B f) := by
  exact ⟨fun _ _ h => h.2,fun q x y => by simp only [enact,isometry a]⟩

theorem event {x y : V} (h : B x y = 1) (f : Bool) :
    (∃ u v, enact B f u v) ↔ f = true :=
  ⟨by rintro ⟨_,_,e⟩; exact e.1,fun e => ⟨x,y,e,h⟩⟩

theorem undecidableFromTable {Y : Type} {x y : V} (h : B x y = 1)
    (read : LinearMap.BilinForm Return.F V → Y) :
    ¬ recovers (fun _ : Bool => read B) (fun f => ∃ u v, enact B f u v) := by
  intro ok
  have eq := (fibres _ _).mp ok true false rfl
  have bad := (event h false).mp (eq.mp ((event h true).mpr rfl))
  contradiction

theorem dichotomy (a : B.IsAlt) (nd : B.Nondegenerate) {E : V → V → Prop}
    (law : allowed B E) (existsEvent : ∃ x y, E x y) :
    ∀ x y, E x y ↔ B x y = 1 := by
  classical
  obtain ⟨s,t,e⟩ := existsEvent
  have h := law.1 s t e
  obtain ⟨ns,nt,ne⟩ := edge_nonzero a h
  let G := fun u v => if E u v then u+v else u
  have nat : Memory.Natural B G := by
    intro q x y _
    unfold G
    rw [law.2]
    split
    · exact (Memory.linearTurn _ _ _ _).symm
    · rfl
  have witness : G s t = s+t := by simp [G,e]
  intro x y
  have k := Memory.oneWitness (x:=x) (y:=y) a nd nat h (by rw [witness]; exact mt sum_zero.mp ne)
    (by rw [witness]; exact fun p => nt (add_eq_left.mp p))
    (by rw [witness]; exact fun p => ns (add_eq_right.mp p))
  refine ⟨law.1 x y,fun edge => ?_⟩
  by_contra no
  have eq := k edge
  simp only [G,no,ite_false] at eq
  exact (edge_nonzero a edge).2.1 (add_eq_left.mp eq.symm)

end Otherness.Actuality
