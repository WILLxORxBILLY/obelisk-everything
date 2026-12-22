import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Ring

/-!
The obstruction is scalar. For a rotation with trace -1/2,
the planar trace is -3/2. After the first step every planar trace
has an odd numerator when written over the indicated power of two.
-/
namespace Obelisk.Dynamics

/-- Simultaneous induction keeps the two consecutive scaled traces integral
and the second one odd. -/
theorem trace_scaled (T : ℕ → ℝ) (h₀ : T 0 = 2) (h₁ : T 1 = -3 / 2)
    (step : ∀ n, T (n+2) = (-3/2) * T (n+1) - T n) (n : ℕ) :
    ∃ a b : ℤ, 2^n * T n = (a : ℝ) ∧
      2^(n+1) * T (n+1) = (b : ℝ) ∧ b % 2 = 1 := by
  induction n with
  | zero =>
    refine ⟨2, -3, ?_⟩
    norm_num [h₀, h₁]
  | succ n ih =>
    obtain ⟨a,b,ha,hb,hodd⟩ := ih
    refine ⟨b, -3*b - 4*a, hb, ?_, by omega⟩
    change 2^(n+2) * T (n+2) = _
    push_cast
    rw [step n, ← hb, ← ha, pow_succ, pow_succ]
    ring

/-- Any real sequence with this recurrence fails to return to its initial
trace at a positive integer step. -/
theorem trace_no_return (T : ℕ → ℝ) (h₀ : T 0 = 2) (h₁ : T 1 = -3 / 2)
    (step : ∀ n, T (n+2) = (-3/2) * T (n+1) - T n)
    (n : ℕ) (hn : 0 < n) : T n ≠ 2 := by
  obtain ⟨k,rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hn)
  obtain ⟨_,b,_,hb,hodd⟩ := trace_scaled T h₀ h₁ step k
  intro heq
  rw [heq] at hb
  have h : (2 : ℤ)^(k+1) * 2 = b := by exact_mod_cast hb
  omega

/-- The addition and subtraction formulas provide the trace recurrence. -/
theorem cos_trace_step (θ : ℝ) (h : 2 * Real.cos θ = -3 / 2) (n : ℕ) :
    2 * Real.cos (↑(n+2 : ℕ) * θ) =
      (-3/2) * (2 * Real.cos (↑(n+1 : ℕ) * θ)) - 2 * Real.cos (n * θ) := by
  let x := ↑(n+1 : ℕ) * θ
  have plus : ↑(n+2 : ℕ) * θ = x + θ := by unfold x; push_cast; ring
  have minus : (n : ℝ) * θ = x - θ := by unfold x; push_cast; ring
  change 2 * Real.cos (↑(n+2 : ℕ) * θ) =
      (-3/2) * (2 * Real.cos x) - 2 * Real.cos (n * θ)
  rw [plus, minus, ← h, Real.cos_add, Real.cos_sub]
  ring

theorem cos_no_return (θ : ℝ) (h : 2 * Real.cos θ = -3 / 2)
    (n : ℕ) (hn : 0 < n) : 2 * Real.cos (n * θ) ≠ 2 :=
  trace_no_return (fun j => 2 * Real.cos (j * θ)) (by simp)
    (by simpa using h) (cos_trace_step θ h) n hn

end Obelisk.Dynamics
#print axioms Obelisk.Dynamics.trace_scaled
#print axioms Obelisk.Dynamics.trace_no_return
#print axioms Obelisk.Dynamics.cos_trace_step
#print axioms Obelisk.Dynamics.cos_no_return
