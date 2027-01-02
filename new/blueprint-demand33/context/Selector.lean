import Std

namespace Selector

/-- Ordered local reads see a linear functional on the unordered line. -/
def detector (x y : Bool) : Bool := (x ^^ y) ^^ (x && y)

theorem wellDefined (x y : Bool) :
    detector x y = (x || y) ∧ detector x y = detector y x ∧
    detector x y = detector x (x ^^ y) := by
  cases x <;> cases y <;> decide

/-- Every ternary zero-sum binary response contains a zero. -/
theorem oneMisses (x y : Bool) : x = false ∨ y = false ∨ (x ^^ y) = false := by
  cases x <;> cases y <;> decide

theorem noOneRead (f : Bool → Bool) (x y u v : Bool)
    (off : f x = false ∧ f y = false ∧ f (x ^^ y) = false)
    (on : f u = true ∧ f v = true ∧ f (u ^^ v) = true) : False := by
  have q : f false = false := by
    rcases oneMisses x y with h|h|h
    · exact h ▸ off.1
    · exact h ▸ off.2.1
    · exact h ▸ off.2.2
  have t : f false = true := by
    rcases oneMisses u v with h|h|h
    · rw [← h,on.1]
    · rw [← h,on.2.1]
    · rw [← h,on.2.2]
  simp [q] at t

theorem needsChange (c a b : Bool) :
    ¬ ∀ x y : Bool, (c ^^ (a && x) ^^ (b && y)) = detector x y := by
  cases c <;> cases a <;> cases b <;> decide

/-- Hit h is invariant, while η(a,x+h a) = η(a,x) + h for a charged. -/
def signTurn (s r e h inverse : Bool) := s ^^ (h && (r ^^ e ^^ inverse))

theorem inverseLaw (s r e h : Bool) :
    signTurn (signTurn s r e h false) r (e ^^ h) h true = s ∧
    signTurn (signTurn s r e h false) r (e ^^ h) h false = (s ^^ h) := by
  cases s <;> cases r <;> cases e <;> cases h <;> decide

theorem noGlobal (a b c d e f g h i : Bool)
    (r : (a ^^ b ^^ c) = false ∧ (d ^^ e ^^ f) = false ∧ (g ^^ h ^^ i) = false)
    (s : (a ^^ d ^^ g) = false ∧ (b ^^ e ^^ h) = false ∧ (c ^^ f ^^ i) = true) : False := by
  revert s r
  revert a b c d e f g h i
  decide +kernel

#print axioms wellDefined
#print axioms noOneRead
#print axioms needsChange
#print axioms inverseLaw
#print axioms noGlobal
end Selector
