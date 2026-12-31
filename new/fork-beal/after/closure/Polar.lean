import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

open Finset
set_option autoImplicit false

namespace ShiftBound

-- Each r i is the bias of the direction distribution on a nonzero frequency.
theorem spectral {I : Type} (s : Finset I) (r w : I → ℚ) (e : ℚ)
    (he : 0 ≤ e) (hr : ∀ i ∈ s, |r i| ≤ e)
    (hw : ∀ i ∈ s, 0 ≤ w i) (total : ∑ i ∈ s, w i ≤ 1) :
    |∑ i ∈ s, r i * w i| ≤ e := by
  calc
    _ ≤ ∑ i ∈ s, |r i * w i| := abs_sum_le_sum_abs _ _
    _ ≤ ∑ i ∈ s, e * w i := by
      apply sum_le_sum
      intro i hi
      rw [abs_mul, abs_of_nonneg (hw i hi)]
      exact mul_le_mul_of_nonneg_right (hr i hi) (hw i hi)
    _ ≤ e := by rw [← mul_sum]; exact (mul_le_of_le_one_right he total)

theorem sqrt_error (x y t : ℚ) (hx : 0 ≤ x) (hy : 0 ≤ y) (ht : 0 ≤ t)
    (h : |x^2 - y^2| ≤ t^2) : |x-y| ≤ t := by
  obtain ⟨l,u⟩ := abs_le.mp h
  apply abs_le.mpr
  constructor
  · by_contra! a
    nlinarith [mul_pos (show 0 < y-x-t by linarith)
      (show 0 < y-x+t by linarith), mul_nonneg hx (show 0 ≤ y-x by linarith)]
  · by_contra! a
    nlinarith [mul_pos (show 0 < x-y-t by linarith)
      (show 0 < x-y+t by linarith), mul_nonneg hy (show 0 ≤ x-y by linarith)]

-- A negative desired sign is reduced to this case by negating both children.
theorem keep (a b p u v t : ℚ) (parent : a+b=2*p)
    (ha : |u - abs a| ≤ t) (hb : |v - abs b| ≤ t)
    (pick : v ≤ u) (large : t < p) :
    p-t ≤ a ∧ 0 < a := by
  have h : |b| ≤ |a| + 2*t := by
    linarith [(abs_le.mp ha).2,(abs_le.mp hb).1]
  have hb' := le_abs_self b
  have ha' : 0 ≤ a := by
    by_contra! neg
    rw [abs_of_neg neg] at h
    linarith
  rw [abs_of_nonneg ha'] at h
  constructor <;> linarith

theorem walk (n : ℕ) (p t : ℚ) (h : (n:ℚ)*t < p) (ht : 0 ≤ t)
    (z : ℕ → ℚ) (start : z 0 = p)
    (step : ∀ i < n, t < z i → z i - t ≤ z (i+1)) : 0 < z n := by
  have bound : ∀ i ≤ n, p - i*t ≤ z i := by
    intro i hi
    induction i with
    | zero => simp [start]
    | succ i ih =>
      have ii := Nat.le_of_succ_le hi
      have hm := mul_le_mul_of_nonneg_right (show ((i+1:ℕ):ℚ) ≤ n by exact_mod_cast hi) ht
      push_cast at *
      have a := ih ii
      linarith [step i hi (by linarith)]
  linarith [bound n le_rfl]

-- Prefix norm charges. a and b are exact conditional root mean squares.
theorem rms (a b p : ℚ) (hp : 0 ≤ p) (e : a^2+b^2=2*p^2) :
    a+b ≤ 2*p := by
  by_contra! h
  nlinarith [sq_nonneg (a-b), mul_pos
    (show 0 < a+b-2*p by linarith) (show 0 < a+b+2*p by linarith)]

theorem reserve (x y z h e u v w : ℚ)
    (root : x+y=2*z) (left : u ≤ x+e) (right : v ≤ y+e) (lower : z-e ≤ w) :
    (u+(2*h+1)*e)+(v+(2*h+1)*e) ≤ 2*(w+(2*(h+1)+1)*e) := by linarith

#print axioms spectral
#print axioms sqrt_error
#print axioms keep
#print axioms walk
#print axioms rms
#print axioms reserve
end ShiftBound
