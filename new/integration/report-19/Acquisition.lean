import Std

namespace Acquisition19

/-- Lives are grouped in pairs. Only the largest live pair is queried.
  The two possible children are sorted before the next step. -/
def price (a b c : Nat) : Nat := a+b+c+(a-c-1)

theorem price_start (t : Nat) : price (t+1) (t+1) (t+1) = 3*t+3 := by
  unfold price; omega

theorem price_finish (a : Nat) (ha : a > 0) : price a 0 0 = 2*a-1 := by
  unfold price; omega

theorem lower_other (a b c : Nat) (hab : a ≥ b) (hbc : b ≥ c) (hb : b > 0) :
    price a (b-1) (c-1) + 1 ≤ price a b c := by
  unfold price; omega

theorem lower_largest (a b c : Nat) (hab : a ≥ b) (hbc : b ≥ c) (hb : b > 0) :
    price (max (a-1) b) (max c (min b (a-1))) (min c (a-1)) + 1 ≤ price a b c := by
  unfold price; omega

/-- The abstract two-answer recurrence suffices for every budget. -/
inductive Play : Nat → Nat → Nat → Nat → Prop where
  | finish (a : Nat) (ha : a > 0) : Play a 0 0 (2*a-1)
  | largest {a b c k : Nat} (h : a ≥ b) (u : b ≥ c) (p : b > 0)
      (rest : Play (max (a-1) b) (max c (min b (a-1))) (min c (a-1)) k) :
      Play a b c (k+1)
  | other {a b c k : Nat} (h : a ≥ b) (u : b ≥ c) (p : b > 0)
      (rest : Play a (b-1) (c-1) k) : Play a b c (k+1)

theorem play_bound {a b c k : Nat} (run : Play a b c k) : k ≤ price a b c := by
  induction run with
  | finish a ha => rw [price_finish a ha]; exact Nat.le_refl _
  | largest h u p _ ih => exact Nat.le_trans (Nat.succ_le_succ ih) (lower_largest _ _ _ h u p)
  | other h u p _ ih => exact Nat.le_trans (Nat.succ_le_succ ih) (lower_other _ _ _ h u p)

theorem all_budgets {t k : Nat} (run : Play (t+1) (t+1) (t+1) k) : k ≤ 3*t+3 :=
  (price_start t) ▸ play_bound run

theorem three_lives (t calls left : Nat) (majority : 3*(t+1) ≤ calls+left)
    (endgame : left ≤ 1) : 3*t+3 ≤ 1+calls := by omega

theorem two_lives (t calls left : Nat) (balance : 2*(t+1) ≤ calls+left)
    (endgame : left ≤ 1) : 2*t+1 ≤ calls := by omega

theorem separation (trueLoss seen flips T : Nat) (d : 2*T < trueLoss)
    (budget : flips ≤ T) (triangle : trueLoss ≤ seen + flips) : T < seen := by omega

theorem seal_rounding (q t a j five : Nat)
    (weighted : a + 5*j ≤ 12*q)
    (otherTen : 10*(2*t+1)+five ≤ a)
    (complement : 2*t+1 ≤ j)
    (bound : 5*(2*t+1) ≤ five)
    (parity : five % 2 = 0) : 5*(2*t+1) / 3 + 1 ≤ q := by omega

theorem append_six (d : Nat) :
    (5*(d+6))/3 + 1 = 5*d/3 + 1 + 10 := by omega

theorem leading_pole (i j a b : Nat) (hab : b < a) (ne : i ≠ j)
    (hi : i = a ∨ i ≤ b) (hj : j = a ∨ j ≤ b)
    (other : i ≠ a ∨ j ≠ b) : 2*i+j < 2*a+b := by omega

theorem walk_step (p p' w : Int) (h : p-2*w ≤ p') :
    2*p+w-5*w ≤ 2*p' := by omega

theorem total_progress (p d b : Nat → Int) (start : d 0 - 5*b 0 ≤ 2*p 0)
    (step : ∀ i, (d (i+1)-d i)-5*(b (i+1)-b i) ≤ 2*(p (i+1)-p i)) :
    ∀ j, d j-5*b j ≤ 2*p j := by
  intro j
  induction j with
  | zero => exact start
  | succ n ih => have x := step n; omega

theorem timeout (w d flips misses bad p : Int) (bound : p ≤ w)
    (duration : 4*w ≤ d) (charge : d-5*bad ≤ 2*p)
    (cover : bad ≤ 524288*flips+misses)
    (paid : 2097152*flips ≤ w) : 3*w ≤ 20*misses := by omega

theorem sphere : 2^8 < 32*(1+8) ∧ 2^11 < 32*(1+11+55) := by decide

def triangle : Nat → Nat
  | 0 => 1
  | t+1 => triangle t + t + 2

theorem prefix_total (t : Nat) :
    2*triangle t = (t+1)*(t+2) := by
  induction t with
  | zero => rfl
  | succ n ih =>
    rw [triangle]
    simp only [Nat.add_mul, Nat.mul_add, Nat.one_mul, Nat.mul_one] at ih ⊢
    omega

theorem count_levels (d : Nat → Nat) (h : ∀ j, j+1 ≤ d j)
    (s : Nat → Nat) (z : s 0 = d 0) (next : ∀ j, s (j+1) = s j + d (j+1)) :
    ∀ t, triangle t ≤ s t := by
  intro t
  induction t with
  | zero => rw [z]; exact h 0
  | succ n ih =>
    have a := h (n+1)
    rw [triangle,next]
    omega
#print axioms prefix_total
#print axioms all_budgets
#print axioms three_lives
#print axioms seal_rounding
#print axioms leading_pole
#print axioms total_progress
#print axioms timeout
end Acquisition19
