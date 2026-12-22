import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

namespace Phantom.Rate
open Real Filter
noncomputable section

def Band (a b k n : ℕ) : Prop :=
  2^(a*k^2) ≤ n ∧ n ≤ 2^(b*k^2)

theorem trade {a b k n d : ℕ} {β : ℝ} (hn : n ≤ 2^(b*k^2))
    (hd : 2^(a*k^2) ≤ d) (hβ : 0 ≤ β) (h : (b:ℝ)*β ≤ a) :
    (n:ℝ)^β ≤ d := by
  have hn' : (n:ℝ) ≤ 2^(b*k^2) := by exact_mod_cast hn
  have hd' : (2:ℝ)^(a*k^2) ≤ d := by exact_mod_cast hd
  refine (Real.rpow_le_rpow (Nat.cast_nonneg _) hn' hβ).trans (le_trans ?_ hd')
  rw [← Real.rpow_natCast_mul (by norm_num : (0:ℝ) ≤ 2), ← Real.rpow_natCast (2:ℝ) (a*k^2)]
  apply Real.rpow_le_rpow_of_exponent_le (by norm_num : (1:ℝ) ≤ 2)
  push_cast
  rw [mul_right_comm]
  exact mul_le_mul_of_nonneg_right h (sq_nonneg _)

theorem logBounds {a b k n : ℕ} (h : Band a b k n) :
    ((a:ℝ)*log 2)*(k:ℝ)^2 ≤ log n ∧ log n ≤ ((b:ℝ)*log 2)*(k:ℝ)^2 := by
  have hl : (2:ℝ)^(a*k^2) ≤ n := by exact_mod_cast h.1
  have hu : (n:ℝ) ≤ 2^(b*k^2) := by exact_mod_cast h.2
  have hp : (0:ℝ) < n := lt_of_lt_of_le (by positivity) hl
  have l := Real.log_le_log (by positivity) hl
  have u := Real.log_le_log hp hu
  rw [Real.log_pow] at l u
  push_cast at l u
  constructor <;> linarith

theorem sqrtBounds {a b k n : ℕ} (h : Band a b k n) :
    √((a:ℝ)*log 2)*k ≤ √(log n) ∧ √(log n) ≤ √((b:ℝ)*log 2)*k := by
  have hl : 0 < log 2 := Real.log_pos (by norm_num)
  obtain ⟨l,u⟩ := logBounds h
  have h₁ := Real.sqrt_le_sqrt l
  have h₂ := Real.sqrt_le_sqrt u
  rw [Real.sqrt_mul (by positivity), Real.sqrt_sq (Nat.cast_nonneg _)] at h₁ h₂
  exact ⟨h₁,h₂⟩

theorem choose_scale (A : ℕ) {ε : ℝ} (hp : 0 < ε) :
    ∃ a : ℕ, 0 < a ∧ ((a+1+A : ℕ):ℝ)*(1-ε) ≤ a := by
  obtain ⟨a,ha⟩ := exists_nat_gt (((A:ℝ)+1)/ε)
  have h := (div_lt_iff₀ hp).mp ha
  have h0 : 0 < (a:ℝ) := lt_trans (by positivity) ha
  refine ⟨a, by exact_mod_cast h0, ?_⟩
  push_cast
  nlinarith [mul_nonneg (Nat.cast_nonneg (α := ℝ) A) hp.le]

end
end Phantom.Rate
