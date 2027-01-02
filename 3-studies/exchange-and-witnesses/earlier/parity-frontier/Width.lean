import Std

/-!
# Arithmetic for the three-row parity counts

The classification of tables and the interpretation of the recurrence as
singleton words are the combinatorial arguments in width.md. This file checks
the recurrence and the optimization of the resulting formulas over ℕ.
Factors of four clear fractions. The parameter extra is true for q ≥ 4.
-/
namespace ParityFrontier.Width

/-- Central count and count at one other consistent triple. -/
def walk : Nat → Nat × Nat
  | 0 => (1, 0)
  | t+1 => (3 * (walk t).2, (walk t).1 + 2 * (walk t).2)

theorem walk_formula (t : Nat) :
    if t % 2 = 0 then
      4 * (walk t).1 = 3^t + 3 ∧ 4 * (walk t).2 + 1 = 3^t
    else
      4 * (walk t).1 + 3 = 3^t ∧ 4 * (walk t).2 = 3^t + 1 := by
  induction t with
  | zero => decide
  | succ t ih =>
    simp only [walk, Nat.pow_succ]
    split at ih <;> split <;> omega

def left (n : Nat) : Nat := 3 * 2^(n-1) - 2
def right (n : Nat) : Nat := 1 + (walk n).1

theorem endpoint_formulas (n : Nat) (hn : 1 ≤ n) :
    4 * left n = 6 * 2^n - 8 ∧
    4 * right n = 3^n + (if n % 2 = 0 then 7 else 1) := by
  have h := walk_formula n
  have e : 2^n = 2^(n-1) * 2 := by
    rw [← Nat.pow_succ, Nat.succ_eq_add_one, Nat.sub_add_cancel hn]
  unfold left right
  split at h <;> split <;> omega

theorem endpoint_ties (n : Nat) (hn : 1 ≤ n) :
    (2^(n-1) ≤ left n ∧ (2^(n-1) = left n ↔ n = 1)) ∧
    ((walk n).2 ≤ right n ∧ ((walk n).2 = right n ↔ n % 2 = 1)) := by
  constructor
  · by_cases e : n = 1
    · subst n
      decide
    have h : 2^1 ≤ 2^(n-1) := Nat.pow_le_pow_right (by decide) (by omega)
    unfold left
    omega
  · have h := walk_formula n
    unfold right
    split at h <;> omega

def mixedCentral (extra : Bool) (t d : Nat) : Nat :=
  1 + 3 * 2^(d-1) + (if extra then (walk t).1 - (if t % 2 = 0 then 3 else 0) else 0)

def mixedOther (extra : Bool) (t d : Nat) : Nat :=
  2^(d-1) + (if extra then (walk t).2 - (if t % 2 = 0 then 0 else 1) else 0)

/-- Four times the convex upper bound from width.md, with d = n − t. -/
def bound (t d : Nat) : Nat := 3^t + 6 * 2^d + 1

theorem mixed_bound (extra : Bool) (t d : Nat) (ht : 1 ≤ t) (hd : 1 ≤ d) :
    mixedOther extra t d < mixedCentral extra t d ∧
    4 * mixedCentral extra t d ≤ bound t d := by
  have h := walk_formula t
  have e : 2^d = 2^(d-1) * 2 := by
    rw [← Nat.pow_succ, Nat.succ_eq_add_one, Nat.sub_add_cancel hd]
  have u : 3^1 ≤ 3^t := Nat.pow_le_pow_right (by decide) ht
  have v : 2^1 ≤ 2^d := Nat.pow_le_pow_right (by decide) hd
  unfold mixedOther mixedCentral bound
  cases extra <;> simp only [Bool.false_eq_true, ite_false, ite_true]
  · omega
  split at h
  · have w : 3^2 ≤ 3^t := Nat.pow_le_pow_right (by decide) (by omega)
    split <;> omega
  · split <;> omega

private theorem growth (k m : Nat) (base : 6 * 2^k < m * 3^k)
    (n : Nat) (hn : k ≤ n) : 6 * 2^n < m * 3^n := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hn
  induction d with
  | zero => exact base
  | succ d ih =>
    rw [Nat.add_succ, Nat.pow_succ, Nat.pow_succ, ← Nat.mul_assoc, ← Nat.mul_assoc]
    omega

/-- For n ≥ 4 even the sum of the two separate upper bounds suffices. -/
theorem bound_strict (n t d : Nat) (hn : 3 ≤ n) (ht : 1 ≤ t) (hd : 1 ≤ d)
    (hs : t + d = n) : bound t d < 4 * max (left n) (right n) := by
  by_cases he : n = 3
  · subst n
    have cases : (t = 1 ∧ d = 2) ∨ (t = 2 ∧ d = 1) := by omega
    rcases cases with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> decide
  have g := growth 3 2 (by decide) (n-1) (by omega)
  have a : 3^t ≤ 3^(n-1) := Nat.pow_le_pow_right (by decide) (by omega)
  have b : 2^d ≤ 2^(n-1) := Nat.pow_le_pow_right (by decide) (by omega)
  have c : 3^n = 3^(n-1) * 3 := by
    rw [← Nat.pow_succ, Nat.succ_eq_add_one, Nat.sub_add_cancel (show 1 ≤ n by omega)]
  have r := (endpoint_formulas n (by omega)).2
  have w := Nat.le_max_right (left n) (right n)
  unfold bound
  split at r <;> omega

theorem no_mixed_maximum (extra : Bool) (n t d : Nat) (hn : 3 ≤ n)
    (ht : 1 ≤ t) (hd : 1 ≤ d) (hs : t + d = n) :
    mixedOther extra t d < mixedCentral extra t d ∧
    mixedCentral extra t d < max (left n) (right n) := by
  have h := mixed_bound extra t d ht hd
  have k := bound_strict n t d hn ht hd hs
  omega

theorem width_two (extra : Bool) :
    mixedCentral extra 1 1 = left 2 ∧ mixedOther extra 1 1 < left 2 := by
  cases extra <;> decide

theorem endpoints :
    left 1 = right 1 ∧ left 2 = right 2 ∧ left 3 > right 3 ∧ left 4 = right 4 ∧
    ∀ n : Nat, 5 ≤ n → left n < right n := by
  refine ⟨by decide, by decide, by decide, by decide, ?_⟩
  intro n hn
  have g := growth 5 1 (by decide) n hn
  have h := endpoint_formulas n (by omega)
  split at h <;> omega

#print axioms walk_formula
#print axioms endpoint_formulas
#print axioms endpoint_ties
#print axioms mixed_bound
#print axioms bound_strict
#print axioms no_mixed_maximum
#print axioms width_two
#print axioms endpoints

end ParityFrontier.Width
