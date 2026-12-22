import DepthSquare

/-! The full square also has a closed seam realized with the original bond. Its two independent bits test equality of the row and column labels. -/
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
open Auxiliary
variable {s' : Send}
variable {k : Bool} {i : Fin 4}


variable {r : E}

def gateCode (r : E) (g : G) : E :=
  ⟨(2 * aa g + if (rowAt false r g).val/2 = (colAt false r g).val/2 then 0 else 4) % 8,
    by omega⟩

def squareWires (r : E) : Wiring := fun j => word (gateCode r (mark j))

theorem gate_law (b : Good r) (g h : G) :
    gateCode r (gmul g h) = D (gateCode r g) (gateCode r h) := by
  unfold Good at b; revert r g h; decide +kernel

theorem gate_word (b : Good r) (w : Path) :
    away false (labels (squareWires r)) w = gateCode r (home w) := by
  induction w with
  | nil => unfold Good at b; revert r; decide
  | cons i w h =>
    have j : labels (squareWires r) i = gateCode r (mark i) := words _
    rw [away,h,j,home,gate_law b]

theorem gate_eq (k : Bool) (b : Good r) (w : Path) :
    Diagonal (squareChart k r) w ↔ gateCode r (home w) = 0 := by
  rw [Diagonal,(square_coords _ _ _).1,(square_coords _ _ _).2,equal4]
  have l : ∀ k r g, r ≠ 0 ∧ r ≠ 2 →
      (rowAt k r g = colAt k r g ↔ gateCode r g = 0) := by decide +kernel
  exact l k r _ b

theorem gate_seam (k : Bool) (b : Good r) :
    SameSeam (squareChart k r) (squareWires r) := by
  intro w
  rw [together,Memory.closure,compiled,gate_word b,gate_eq k b]
  exact (by decide +kernel : ∀ r g, gateCode r g = 0 ↔ yes (gateCode r g) = true) _ _

theorem square_closure (k : Bool) (b : Good r) :
    Diagonal (squareChart k r) [] ∧ FlatProduct (squareChart k r) ∧ Cut (squareChart k r) := by
  refine ⟨(relation (gate_seam k b) _).mpr rfl,?_,seam_cut (gate_seam k b)⟩
  intro u v a d
  rw [gate_eq k b,(Joint.append true (wired false) _ _).1,gate_law b,
    (gate_eq k b u).mp a,(gate_eq k b v).mp d]
  rfl

#print axioms gate_law
#print axioms gate_word
#print axioms gate_eq
#print axioms gate_seam
#print axioms square_closure
end TwistStudy.Memory.React.Formation.Handoff.Meridian
