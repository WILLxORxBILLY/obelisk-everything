import Std
namespace Diversity

def candidates (ten : Bool) : Nat → List Nat
  | 2 => if ten then [31,48,63] else [12,15,24,25,28,31]
  | 3 => if ten then [31,48,63,480] else [12,15,24,25,28,31,240,243]
  | 4 => if ten then [31,292,480] else [12,15,146,240,243]
  | _ => []

def width (ten : Bool) := if ten then 10 else 9

def compatible (ten : Bool) (j : Nat) : Bool :=
  (candidates ten j).all fun a => (candidates ten j).all fun b =>
    decide (a / 2^(width ten+1-j) = b / 2^(width ten+1-j) → a / 2^(width ten-j) = b / 2^(width ten-j))

theorem siblingTest (ten : Bool) (j : Nat) : compatible ten j = true := by
  match j with
  | 0 | 1 | 2 | 3 | 4 => cases ten <;> decide +kernel
  | _+5 => rfl

theorem absent (ten : Bool) (j : Nat) : 487 ∉ candidates ten j := by
  match j with
  | 0 | 1 | 2 | 3 | 4 => cases ten <;> decide +kernel
  | _+5 => simp [candidates]

theorem diversity (ten : Bool) (j a b p q : Nat)
    (ha : 1 ≤ a) (hb : 1 ≤ b)
    (left : a = 1 → p ∈ candidates ten j)
    (right : b = 1 → q ∈ candidates ten j)
    (same : p / 2^(width ten+1-j) = q / 2^(width ten+1-j))
    (fork : p / 2^(width ten-j) ≠ q / 2^(width ten-j)) : 3 ≤ a+b := by
  have h := siblingTest ten j
  simp only [compatible, List.all_eq_true, decide_eq_true_eq] at h
  by_cases x : a = 1
  · by_cases y : b = 1
    · exact (fork (h p (left x) q (right y) same)).elim
    · omega
  · omega

theorem late (covered : Nat) (h : covered ≤ 1) : 2 * covered < 4 := by omega
theorem four (a b : Nat) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (left : a ≠ 1) (right : b ≠ 1) : 4 ≤ a+b := by omega
end Diversity
