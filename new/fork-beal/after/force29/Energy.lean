import Std

namespace Walsh29
theorem positiveGap (a b : Int) (ha : a = 1 ∨ a = -1) :
    0 ≤ b * (b - a) := by
  by_cases h : b = 0
  · simp [h]
  by_cases g : b > 0
  · exact Int.mul_nonneg (by omega) (by omega)
  exact Int.mul_nonneg_of_nonpos_of_nonpos (by omega) (by omega)

def gap (u : Int × Int) := u.2 * (u.2 - u.1)
def energy : List (Int × Int) → Int
  | [] => 0
  | x :: xs => gap x + energy xs

theorem energyNonneg (z : List (Int × Int))
    (h : ∀ u ∈ z, u.1 = 1 ∨ u.1 = -1) : 0 ≤ energy z := by
  induction z with
  | nil => exact Int.le_refl 0
  | cons x xs ih =>
    exact Int.add_nonneg (positiveGap _ _ (h x (by simp)))
      (ih (fun y he => h y (by simp [he])))

theorem rigidity (z : List (Int × Int))
    (h : ∀ u ∈ z, u.1 = 1 ∨ u.1 = -1) (e : energy z = 0) :
    ∀ u ∈ z, u.2 = 0 ∨ u.2 = u.1 := by
  induction z with
  | nil => simp
  | cons x xs ih =>
    have hs : ∀ u ∈ xs, u.1 = 1 ∨ u.1 = -1 := fun y he => h y (by simp [he])
    have h₁ : 0 ≤ gap x := positiveGap _ _ (h x (by simp))
    have h₂ := energyNonneg xs hs
    rw [energy] at e
    intro u hu
    rcases List.mem_cons.mp hu with rfl | he
    · have eq : gap u = 0 := by omega
      unfold gap at eq
      rcases Int.mul_eq_zero.mp eq with t | t
      · exact .inl t
      · exact .inr (by omega)
    · exact ih hs (by omega) u he

theorem toggle (v w s : Bool) :
    ((v ^^ (s && w)) && (w ^^ s)) = ((v && w) ^^ (v && s)) := by
  revert v w s
  decide

theorem nest (i y b c t : Bool) :
    ((y && (i ^^ b)) && (c ^^ (t && i))) =
    ((i && y && (c ^^ (t && b) ^^ t)) ^^
     (y && b && (c ^^ (t && b) ^^ t))) := by
  revert i y b c t
  decide
end Walsh29
#print axioms Walsh29.positiveGap
#print axioms Walsh29.energyNonneg
#print axioms Walsh29.rigidity
#print axioms Walsh29.nest
