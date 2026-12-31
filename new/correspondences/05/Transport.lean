import Std
namespace Transport

-- A local port schematically implements one coordinate of a tensor measurement.
theorem trilinear (a b c d e f : Bool) :
    ((a ^^ b) && (c ^^ d) && (e ^^ f)) =
     ((a && c && e) ^^ (a && c && f) ^^ (a && d && e) ^^ (a && d && f) ^^
      (b && c && e) ^^ (b && c && f) ^^ (b && d && e) ^^ (b && d && f)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl

-- A failed line must have consumed at least h errors.
def bad (h : Nat) (l : List Nat) : Nat := (l.filter (fun n => h ≤ n)).length
theorem count (h : Nat) (l : List Nat) : h * bad h l ≤ l.sum := by
  induction l with
  | nil => simp [bad]
  | cons a l ih =>
    by_cases ha : h ≤ a
    · simp [bad, ha, Nat.mul_add] at ih ⊢
      omega
    · simp [bad, ha] at ih ⊢
      omega

theorem productRadius (a b : Nat) (l : List Nat)
    (few : l.sum < a * b) : bad a l < b := by
  exact Nat.lt_of_mul_lt_mul_left (Nat.lt_of_le_of_lt (count a l) few)

-- Normalization by three. A deviation below one cannot cross a midpoint.
def code (a b : Bool) : Int := (if a then 1 else -1) + 2*(if b then 1 else -1)
theorem separated (a b c d : Bool) (x : Int) (N : Int)
    (p : -N < x - N * code a b ∧ x - N * code a b < N)
    (q : -N < x - N * code c d ∧ x - N * code c d < N) : a = c ∧ b = d := by
  cases a <;> cases b <;> cases c <;> cases d <;>
    simp [code] at * <;> omega

theorem restore (a b : Bool) : ((a ^^ b) ^^ a) = b := by
  cases a <;> cases b <;> rfl

#print axioms trilinear
#print axioms count
#print axioms productRadius
#print axioms separated
#print axioms restore
end Transport
