import Mathlib.Tactic.Linarith
import Mathlib.Data.Rat.Defs

namespace Packets
set_option autoImplicit false

def miss (a b : Bool) : Nat := if a || b then 0 else 1
theorem matchPair (a b u v : Bool) :
    miss u b + miss (!u) (xor b v) =
    miss a (xor b (u && v)) + miss (!a) (xor b (u && v)) := by
  cases a <;> cases b <;> cases u <;> cases v <;> decide

theorem sweep (a b : Bool) :
    miss a b + miss a (!b) + miss (!a) b + miss (!a) (!b) = 1 := by
  cases a <;> cases b <;> decide

theorem domination (x y : ℕ) (hx : x ≤ 2) (hy : y ≤ 2) :
    (1 - (x : ℤ)) * y ≤ if x < y then 2 else 0 := by
  by_cases h : x < y
  · rw [ite_eq_left h]
    nlinarith
  · rw [ite_eq_right h]
    by_cases h0 : y = 0
    · simp [h0]
    exact mul_nonpos_of_nonpos_of_nonneg (by omega) (by omega)

theorem unflaggable (z e corr loss win bad : ℚ)
    (hz : z ≤ 1 / 64) (he : e ≤ 1/4 + z + z/4)
    (h : (1-3*e)/4 ≤ corr) (hg : loss ≤ 1/32)
    (hw : corr - loss ≤ 2 * win) (hb : bad ≤ 1 / (16*31)) :
    1/128 < win ∧ bad < win := by constructor <;> linarith

theorem sorted (i j a b : ℕ) (le : a ≤ b) :
    (if i < a then 1 else 0 : Nat) + (if j < a then 1 else 0) ≤
    (if i < b then 1 else 0 : Nat) + (if j < b then 1 else 0) := by
  split_ifs <;> omega

#print axioms matchPair
#print axioms sweep
#print axioms domination
#print axioms unflaggable
#print axioms sorted
end Packets
