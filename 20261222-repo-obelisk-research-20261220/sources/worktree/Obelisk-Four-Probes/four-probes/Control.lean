import Four
/-! Replacing the hidden comparisons while preserving the two complete rows. -/
set_option autoImplicit false
namespace Four
set_option maxRecDepth 4096
set_option maxHeartbeats 2000000

def coords (i : Idx) : Nat := (D 8 i).toNat + 2*(D 16 i).toNat + 4*(D 32 i).toNat +
  8*(xor (D 4 i) (D 5 i)).toNat + 16*(xor (xor (D 39 i) (D 5 i)) (D 32 i)).toNat +
  32*(D 4 i).toNat

def p (i : Idx) : Idx := Fin.ofNat 64 (coords i)
def alt (i j : Idx) := table false (p i) (p j)
def fixed : List Idx := [0,4,5,6,7,8,16,24,32,36,37,38,39,40,48,56]

theorem bijective : (∀ i j : Idx, p i = p j → i = j) ∧ (∀ j : Idx, ∃ i, p i = j) := by
  decide +kernel

theorem sameSixteen :
    ∀ i : Idx, i ∈ fixed ↔ ∀ t, alt i t = D i t := by decide +kernel

theorem sameTarget :
    alt 4 39 = true ∧ (∀ t, alt 4 t = D 4 t ∧ alt 39 t = D 39 t) ∧
    (∀ t, diff alt 4 39 t = F t) ∧ (∀ t, alt 34 t = F t) := by
  decide +kernel

end Four
#print axioms Four.bijective
#print axioms Four.sameSixteen
#print axioms Four.sameTarget
