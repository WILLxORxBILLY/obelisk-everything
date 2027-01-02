import FacePort

/-! Explicit port realizations of the four faces, and an operational
decoder. The comparison uses the visible displacement and coincidence
of the two projected setpoints, plus the initial labeling. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {t : Bool} {s : Send}
variable {A : Dec} {u v w : Path}
variable {P : Chart} {f h : Depth}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}
open ObeliskV6.Bridges.QuaternionBoundaries (emb)
variable {k : Bool} {i : Fin 4}

open ObeliskV6.Bridges.QuaternionBoundaries (chi)

def pulse (i : Fin 4) (g : G) : E := if g = emb i (pq g) then 0 else 4
def wires (i : Fin 4) : Wiring := fun j => word (pulse i (mark j))

theorem pulses (i : Fin 4) (w : Path) :
    away false (labels (wires i)) w = pulse i (home w) := by
  induction w with
  | nil => revert i; decide
  | cons j w h =>
    rw [away,h,home]
    have n : labels (wires i) j = pulse i (mark j) := words _
    rw [n]
    exact (by decide +kernel : ∀ i g z, D (pulse i g) (pulse i z) = pulse i (gmul g z)) i _ _

theorem shape_seam (h : Shape P i) : SameSeam P (wires i) := by
  intro w
  rw [together,h,Memory.closure,compiled,pulses]
  exact (by unfold Graph; decide +kernel : ∀ i g, Graph i g ↔ yes (pulse i g) = true) i _

theorem displacement (r : Reuse m x) (w : Path) :
    plus x.1 (eval (moves m) x w).1 = Context.visible (home w) := by
  induction w with
  | nil => exact (by decide : ∀ a, plus a a = Context.visible 0) _
  | cons j w h =>
    rw [eval,(abc r).vis,home]
    exact (by decide +kernel : ∀ a b g j, plus a b = Context.visible g →
      plus a (plus b (symbol j)) = Context.visible (gmul (mark j) g)) _ _ _ _ h

def character (i : Fin 4) (a : Field) := decide (chi i (⟨a.val,by omega⟩) = 1)
def decodePair (i : Fin 4) (x : Point) (b : Bool) (y : Point) (j : Label) (p : Site) :=
  pair j (b ^^ !(character i (plus x.1 y.1) ^^ !(decide (Obelisk.pairX p = Obelisk.pairY p))))

theorem recover_live (r : Reuse m x) (a : Inside P) (g : Shape P i)
    (s : Label) (b : Bool) (h : Hist s) :
    decodePair i x b (eval (moves m) x h.path) h.last (P h.path) = live b h := by
  unfold decodePair live color
  rw [displacement r,(parity_from_face a g h.path).1]
  have e : ∀ i y, character i (Context.visible y) = decide (chi i (pq y) = 1) := by decide
  rw [e]; rfl

theorem measured_result (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (J : Join m x A P c e)
    (cl : FlatProduct P) (n : OpenPair P) (test : Test P) :
    Excludes m ∧ Matches F twist ∧ Table A H ∧ Changes F z₀ a₀ ∧ Feet P ∧ Both m c e ∧
    (∀ s b d, Descends (moves m) x s b d) ∧
    ∃ i, Shape P i ∧ (∀ j, Shape P j → i = j) ∧ HalfTurn F tt i ∧ HalfTurn F (U tt) i ∧
      SameSeam P (wires i) ∧ ∀ s b (h : Hist s),
      decodePair i x b (eval (moves m) x h.path) h.last (P h.path) = live b h := by
  obtain ⟨g,w,t,y,d,_,_,j,⟨i,z⟩,k⟩ := measured hf hz a ha r J cl n test
  obtain ⟨l,q⟩ := actual_wall w i
  exact ⟨k,w,t,y,d,j,fun s b d => (key_results r s b d).2.2.1.mpr g,i,z,
    fun _ h => graph_unique z h,l,q,shape_seam z,recover_live r J.bounds z⟩

#print axioms pulses
#print axioms shape_seam
#print axioms displacement
#print axioms recover_live
#print axioms measured_result
end TwistStudy.Memory.React.Formation.Handoff.Meridian
