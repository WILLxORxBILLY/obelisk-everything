import Joint.Probe
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
namespace Directions
set_option maxHeartbeats 2000000

def frac (j : Nat) : ℚ := (1/2 : ℚ)^j
def factors : Nat → ℚ
  | 0 => 1
  | j+1 => factors j * (1 - frac (j+1)^2)

theorem frac_step (n : Nat) : frac (n+1) = frac n / 2 := by
  unfold frac
  rw [pow_succ,mul_one_div]

theorem frac_range (n : Nat) : 0 < frac n ∧ frac n ≤ 1 := by
  induction n with
  | zero => norm_num [frac]
  | succ n ih => rw [frac_step]; constructor <;> linarith

theorem factors_estimate (n : Nat) :
    2 + frac n ^ 2 ≤ 3 * factors n ∧ factors n ≤ 1 := by
  induction n with
  | zero => norm_num [factors,frac]
  | succ n ih =>
    obtain ⟨a,b⟩ := frac_range n
    have c : 0 ≤ 1 - frac n ^ 2 := by nlinarith
    have d : 0 ≤ 1 - (frac n / 2)^2 := by nlinarith
    rw [factors,frac_step]
    constructor
    · nlinarith only [mul_le_mul_of_nonneg_right ih.1 d, mul_nonneg (sq_nonneg (frac n)) c]
    · nlinarith only [mul_le_mul_of_nonneg_right ih.2 d,sq_nonneg (frac n)]

theorem strict_estimate (n : Nat) : 2 < 3 * factors n := by
  have a := (frac_range n).1
  nlinarith only [(factors_estimate n).1,mul_pos a a]

theorem upper_factor (n : Nat) : factors (n+1) ≤ 3/4 := by
  induction n with
  | zero => norm_num [factors,frac]
  | succ n ih =>
    rw [factors]
    have h : 0 ≤ factors (n+1) := by linarith [strict_estimate (n+1)]
    nlinarith only [ih,mul_nonneg h (sq_nonneg (frac (n+1+1)))]

def ratio (linear minus : Bool) (s : Nat) : ℚ :=
  if linear then 2 * factors s else match s with
  | 0 => 1
  | n+1 => 2 * (if minus then 1 + frac (n+1) else 1 - frac (n+1)) * factors n

theorem middle (n : Nat) (minus : Bool) :
    1 < ratio false minus (n+2) ∧ ratio false minus (n+2) < 2 := by
  have a := strict_estimate (n+1)
  have b := upper_factor n
  have c : 0 < frac (n+2) := (frac_range _).1
  have d : frac (n+2) ≤ 1/4 := by
    rw [frac_step,frac_step]
    linarith [(frac_range n).2]
  have e : 0 ≤ factors (n+1) := by linarith
  have x := mul_le_mul_of_nonneg_right d e
  have y := mul_nonneg c.le e
  cases minus <;> simp only [ratio,Bool.false_eq_true,ite_false,ite_true] <;>
    constructor <;> linarith

theorem ratio_cases (linear minus : Bool) (s : Nat) :
    ratio linear minus s = 1 ∨ (1 < ratio linear minus s ∧ ratio linear minus s ≤ 2)
      ∨ ratio linear minus s = 3 := by
  cases linear
  · match s with
    | 0 => exact .inl rfl
    | 1 => cases minus <;> norm_num [ratio,factors,frac]
    | n+2 => exact .inr (.inl ⟨(middle n minus).1,(middle n minus).2.le⟩)
  · right; left
    simp only [ratio,ite_true]
    constructor <;> linarith [strict_estimate s,(factors_estimate s).2]

theorem exponent_sandwich (linear minus : Bool) (s k : Nat) (N : ℚ)
    (formula : N = 2^(k*(k-1)/2) * ratio linear minus s) :
    2^(k*(k-1)/2) ≤ N ∧ N ≤ 3 * 2^(k*(k-1)/2) := by
  have t : 1 ≤ ratio linear minus s ∧ ratio linear minus s ≤ 3 := by
    rcases ratio_cases linear minus s with h|h|h <;> constructor <;> linarith
  rw [formula]
  have u : (0:ℚ) ≤ 2^(k*(k-1)/2) := by positivity
  constructor
  · simpa using mul_le_mul_of_nonneg_left t.1 u
  · rw [mul_comm (3:ℚ)]
    exact mul_le_mul_of_nonneg_left t.2 u

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms frac_step
#print axioms frac_range
#print axioms factors_estimate
#print axioms strict_estimate
#print axioms upper_factor
#print axioms middle
#print axioms ratio_cases
#print axioms exponent_sandwich
end Directions
