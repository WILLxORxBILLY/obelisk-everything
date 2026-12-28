import Std
namespace Gate
def fire (b j k : Bool) := decide (b.toNat + j.toNat + k.toNat = 1)
def onlyH (b h j k : Bool) := h && !(fire b j k)
theorem handoff (b h j k : Bool) (first : fire b j k = true) (absent : h = false) :
    onlyH (!b) (!h) (!j) (!k) = true := by
  revert b h j k
  decide
theorem allFour :
    (onlyH false true false false ≠ onlyH true true false false) ∧
    (onlyH false true false false ≠ onlyH false false false false) ∧
    (onlyH false true false false ≠ onlyH false true true false) ∧
    (onlyH false true false false ≠ onlyH false true false true) := by decide
theorem degreeGate (n : Nat) (h : Bool) :
    (n+6 < n+6+h.toNat ∧ ¬ n+8 < n+6+h.toNat) ↔ h = true := by
  cases h <;> simp <;> omega

def legal (used l r : Bool) := (!used) && !(xor l r)
theorem consume (l r : Bool) : legal true l r = false := by rfl
theorem neighborParity (l r : Bool) : legal false l r = true ↔ l = r := by
  revert l r
  decide
theorem count (vertices edges earlier : Nat) (h : edges + 1 = vertices)
    (sum : edges = 2 * earlier) : vertices = 2 * earlier + 1 := by omega
end Gate
