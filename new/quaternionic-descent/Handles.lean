import Std
namespace Handles

/-! Integer multiplicities of hidden orientation blocks, with any common
denominator. The rigidity statement allows any number of empty sectors. -/
def collision (xs : List Nat) := (xs.map (fun a => a*a)).sum

theorem headstep (x : Nat) (xs : List Nat) :
    collision (x::xs) = x*x + collision xs := by simp [collision]

theorem sq_bound (xs : List Nat) : collision xs ≤ xs.sum * xs.sum := by
  induction xs with
  | nil => simp [collision]
  | cons x xs ih =>
    rw [headstep, List.sum_cons, Nat.add_mul, Nat.mul_add, Nat.mul_add]
    omega

theorem rigidity (xs : List Nat) :
    collision xs = xs.sum*xs.sum ↔ (xs.filter (fun a => a != 0)).length ≤ 1 := by
  induction xs with
  | nil => simp [collision]
  | cons x xs ih =>
    by_cases hx : x = 0
    · simp [hx, headstep, ih]
    · rw [headstep, List.sum_cons, Nat.add_mul, Nat.mul_add, Nat.mul_add]
      rw [List.filter_cons, ite_eq_left (bne_iff_ne.mpr hx), List.length_cons]
      have b := sq_bound xs
      have h : xs.sum = 0 ↔ (xs.filter (fun a => a != 0)).length = 0 := by
        clear b ih
        induction xs with
        | nil => simp
        | cons a rest h =>
          by_cases ha : a = 0
          · simp [ha, h]
          · simp [ha]
      by_cases z : xs.sum = 0
      · have t := h.mp z
        simp [z, t] at b ⊢
        omega
      · have t := Nat.mul_pos (Nat.pos_of_ne_zero hx) (Nat.pos_of_ne_zero z)
        omega

theorem max_bound (xs : List Nat) (b : Nat) (h : ∀ x ∈ xs, x ≤ b) :
    collision xs ≤ b * xs.sum := by
  induction xs with
  | nil => simp [collision]
  | cons x xs ih =>
    rw [headstep, List.sum_cons, Nat.mul_add]
    exact Nat.add_le_add (Nat.mul_le_mul_right x (h x (by simp)))
      (ih (fun y hy => h y (by simp [hy])))

theorem calibrated (xs : List Nat) (b p delta : Nat) (h : ∀ x ∈ xs, x ≤ b)
    (overlap : p ≤ collision xs + 2*delta) : p ≤ b*xs.sum + 2*delta := by
  have m := max_bound xs b h
  omega

#print axioms rigidity
#print axioms calibrated
end Handles
