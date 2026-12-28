import Bearer
namespace Rook
open Bearer
abbrev Point := Fin 9
def R (a b : Point) := decide (a ≠ b ∧ (a.val / 3 = b.val / 3 ∨ a.val % 3 = b.val % 3))
def uniqueThird (a b : Point) := ∃ c, R a c = true ∧ R b c = true ∧
  ∀ d, R a d = true → R b d = true → d = c
instance (a b : Point) : Decidable (uniqueThird a b) := by unfold uniqueThird; infer_instance
instance (a b c : Point) : Decidable (Bears R a b c) := by unfold Bears; infer_instance

set_option maxRecDepth 8000
set_option maxHeartbeats 2000000
theorem grid :
    (∀ x, R x x = false) ∧ (∀ x y, R x y = R y x) ∧
    R 0 1 = true ∧
    (∀ x y, R x y = true → uniqueThird x y ∧
      (∃ t, t ≠ x ∧ t ≠ y ∧ R x t ≠ R y t) ∧ (∀ z, ¬ Bears R x y z)) ∧
    (∀ x y, x ≠ y → ∃ t, R x t ≠ R y t) := by decide

theorem third : Outside.Third R := by
  have sep : ∀ a b, a ≠ b → R a ≠ R b := by
    intro a b h g
    obtain ⟨t,n⟩ := grid.2.2.2.2 a b h
    exact n (congrFun g t)
  intro x y p
  obtain ⟨t,a,b,c⟩ := (grid.2.2.2.1 x y p).2.1
  exact ⟨t,sep _ _ a,sep _ _ b,c⟩
end Rook
#print axioms Rook.grid
#print axioms Rook.third
