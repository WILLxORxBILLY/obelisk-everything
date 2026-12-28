import Differences

/-! A pair of opposite zero responses eliminates the constant and additive
parts of a nonnegative response on a group where every input has a half. -/
namespace Forcing.Reconstruction
noncomputable section

theorem dark_pool {α : Type*} [AddCommGroup α] {H : α → α}
    (ha : ∀ x y, H (x+y) = H x + H y) (onto : Function.Surjective H)
    {w : α → ℝ} (h : ∀ x y, w (x+y+H y) + w x = w (x+y) + w (x+H y))
    (half : ∀ x : α, ∃ y, y+y=x) (pos : ∀ x, 0 ≤ w x)
    {z : α} (dark : w z = 0) (opp : w (-z) = 0) :
    w 0 = 0 ∧ (∀ x, w (-x)=w x) ∧ (∀ x y, w (x+y)+w (x-y)=2*w x+2*w y) := by
  have dif := general_difference ha onto h
  have zero : w 0 = 0 := by
    have d := dif z z
    rw [sub_self,dark,opp] at d
    linarith only [d,pos (z+z),pos 0]
  have double (y : α) : w (y+y) = 3*w y + w (-y) := by
    have d := dif y y
    rw [sub_self,zero] at d
    linarith only [d]
  -- Halving shrinks the even part twice as fast as the odd part.
  have bound (m : ℕ) (x : α) :
      (2:ℝ)^m * (w x - w (-x)) ≤ w x + w (-x) := by
    induction m generalizing x with
    | zero => rw [pow_zero]; linarith only [pos (-x)]
    | succ m ih =>
      obtain ⟨y,rfl⟩ := half x
      rw [pow_succ,neg_add,double,double,neg_neg]
      linarith only [ih y]
  have le (x : α) : w x ≤ w (-x) := by
    by_contra! hlt
    have d := sub_pos.mpr hlt
    obtain ⟨m,hm⟩ := pow_unbounded_of_one_lt ((w x + w (-x))/(w x - w (-x)))
      (show (1:ℝ) < 2 by norm_num)
    exact (not_lt_of_ge (bound m x)) ((div_lt_iff₀ d).mp hm)
  have even (x : α) : w (-x) = w x := by
    have e := le (-x)
    rw [neg_neg] at e
    exact le_antisymm e (le x)
  refine ⟨zero,even,fun x y => ?_⟩
  rw [dif,even,zero]
  ring

end
end Forcing.Reconstruction
#print axioms Forcing.Reconstruction.dark_pool
