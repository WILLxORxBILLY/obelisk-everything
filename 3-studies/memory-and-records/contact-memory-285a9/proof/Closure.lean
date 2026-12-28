import Std
namespace Local
def g (a b c : Bool) := (a ^^ b) && (b ^^ c)
theorem image (a b c d e : Bool) :
 g a b c = true → g c d e = true → g b c d = true := by
 cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> decide
def h (a b c d e : Bool) := g (g a b c) (g b c d) (g c d e)
theorem stable (a b c d e f j : Bool) :
 g (h a b c d e) (h b c d e f) (h c d e f j) = h b c d e f := by
 cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases j <;> decide
theorem separated (a b c d e f j : Bool) :
 h a b c d e = true → h b c d e f = false ∧ h c d e f j = false := by
 cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> cases j <;> decide
theorem truth (a b c : Bool) :
 g a b c = true ↔ ((a=false ∧ b=true ∧ c=false) ∨ (a=true ∧ b=false ∧ c=true)) := by
 cases a <;> cases b <;> cases c <;> decide
#print axioms image
#print axioms stable
#print axioms separated
#print axioms truth
end Local
