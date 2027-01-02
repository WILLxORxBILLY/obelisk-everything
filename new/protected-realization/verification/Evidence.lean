import Std
namespace Evidence
-- The Z shot map is onto all four bit pairs. First output is c0.
theorem onto (a b : Bool) : ∃ x y : Bool, x = a ∧ (x ^^ y) = b := by
  exact ⟨a,a ^^ b,rfl,by cases a <;> cases b <;> rfl⟩
-- Arrange two subsets of a 256-position block with prescribed cardinalities.
theorem cells (a b : Nat) (ha : a ≤ 256) (hb : b ≤ 256) :
    ∃ w x y z : Nat, w+x+y+z=256 ∧ x+z=a ∧ y+z=b := by
  by_cases h : a ≤ b
  · exact ⟨256-b,0,b-a,a,by omega,by omega,by omega⟩
  · exact ⟨256-a,a-b,0,b,by omega,by omega,by omega⟩
-- An independent encoder cannot merge any two different partial contributions.
theorem distinguish (a b k : Nat) (h : a < b) (hb : b ≤ 256)
    (hk : k = 400 ∨ k = 391) :
    ∃ u : Nat, u ≤ 768 ∧ a+u ≤ k ∧ b+u > k := by
  exact ⟨k-a,by omega,by omega,by omega⟩
theorem capacity :
    2^8 < 257 ∧ 257 ≤ 2^9 ∧ 2^16 < 257^2 ∧ 257^2 ≤ 2^17 ∧
    4*(17+9) = 104 := by decide
theorem singleMissing :
    7*256 + 255 = 2047 ∧
    351+49 ≤ 400 ∧ 342+49 ≤ 391 ∧
    351+50 > 400 ∧ 342+50 > 391 := by decide
-- A pre-submission selector with identical public observations makes the same choice.
theorem sameDecision {α : Type} (accept : α → Bool) (a b : α) (h : a = b) :
    accept a = accept b := congrArg accept h
end Evidence
#print axioms Evidence.onto
#print axioms Evidence.cells
#print axioms Evidence.distinguish
#print axioms Evidence.capacity
#print axioms Evidence.singleMissing
#print axioms Evidence.sameDecision
