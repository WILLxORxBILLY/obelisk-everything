import PortLetters
import ColumnWords

/-! Execute the count on ports using just letter matching, concatenation
and exchange. The compiler makes a new word from the two input histories. -/
namespace Obelisk.Transfer.Program
open Obelisk.One Obelisk.Grouping
noncomputable section
def gateCode : ColumnWords.Gate → Code
  | .control => .U
  | .advance => .V
  | .undoControl => .uBack
  | .undoAdvance => .vBack

def lower : List ColumnWords.Gate → Code
  | [] => skip
  | x :: xs => .join (gateCode x) (lower xs)

def counter (p w : Words.Word) := lower (ColumnWords.loop p w)

theorem lower_effect (l : List ColumnWords.Gate) :
    denote (lower l) = ColumnWords.run l := by
  induction l with
  | nil => exact skip_effect
  | cons x xs ih =>
    rw [lower,denote,ih,ColumnWords.run]
    cases x <;> rfl

theorem counter_effect (p w : Words.Word) :
    denote (counter p w) =
      Shears.central (CountFromContrast.count (Words.bag p) (Words.bag w)) := by
  rw [counter,lower_effect,ColumnWords.loop_count]

variable {P : Type} {H : Op P} (h : Axiom H) {i o e : P}
variable (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include h io ie oe

theorem port_count (p w : Words.Word) (z : ℤ × ℤ) :
    run H i o e (counter p w) (encode h i o e z) =
      encode h i o e (z.1,z.2 + CountFromContrast.count (Words.bag p) (Words.bag w)) := by
  rw [execute h io ie oe,counter_effect,Shears.translates]

theorem equality (p w q v : Words.Word) (z : ℤ × ℤ) :
    run H i o e (counter p w) (encode h i o e z) =
      run H i o e (counter q v) (encode h i o e z) ↔
    CountFromContrast.count (Words.bag p) (Words.bag w) =
      CountFromContrast.count (Words.bag q) (Words.bag v) := by
  rw [port_count h io ie oe,port_count h io ie oe,(injective h io ie oe).eq_iff]
  simp

theorem dark (p w : Words.Word) (z : ℤ × ℤ) :
    run H i o e (counter p w) (encode h i o e z) = encode h i o e z ↔
    CountFromContrast.count (Words.bag p) (Words.bag w) = 0 := by
  rw [port_count h io ie oe,(injective h io ie oe).eq_iff]
  cases z
  simp
end
end Obelisk.Transfer.Program
#print axioms Obelisk.Transfer.Program.counter_effect
#print axioms Obelisk.Transfer.Program.port_count
#print axioms Obelisk.Transfer.Program.equality
#print axioms Obelisk.Transfer.Program.dark
