import PxMinimum
import PxCost
set_option autoImplicit false
noncomputable section
namespace PxCost
open PauliWord Obelisk.BinarySign Signed
theorem good {p : Prop} (h : p) : fail p = 0 := by simp [fail,h]
theorem bad {p : Prop} (h : ¬p) : fail p = 1 := by simp [fail,h]
theorem optimum : cost P₁₂ P₁₂ P₁₁ P₁₁ = 2 := by
  obtain ⟨a,b,c,d,ac,ad,bc,bd,⟨_,ab⟩,⟨_,cd⟩⟩ := optimalWords
  unfold Sq at a b c d
  unfold Cm at ac ad bc bd ab cd
  unfold cost
  rw [good a,good b,good c,good d,good ac,good ad,good bc,good bd,bad ab,bad cd]
theorem minimum :
    (∀ p q s t, 2 ≤ cost p q s t) ∧ ∃ p q s t, cost p q s t = 2 :=
  ⟨lower,_,_,_,_,optimum⟩
end PxCost
end
