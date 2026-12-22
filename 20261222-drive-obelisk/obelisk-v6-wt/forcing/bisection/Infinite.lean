import Mathlib.Tactic.Ring

/-!
The integer trace of the X control restricted to the transverse plane
has characteristic polynomial t² + 2t + 9 before normalization.
No rotation coordinates or real-valued trigonometric functions are needed.
-/
namespace Obelisk.Bisection.Raw

/-- The positive-index obstruction uses only the second seed. -/
theorem trace_mod_three (p : ℕ → ℤ) (h₁ : p 1 = -2)
    (step : ∀ n, p (n+2) = -2 * p (n+1) - 9 * p n)
    (n : ℕ) : p (n+1) % 3 = 1 := by
  induction n with
  | zero => rw [h₁]; decide
  | succ n ih =>
    change p (n+2) % 3 = 1
    rw [step n]
    omega

theorem trace_no_return (p : ℕ → ℤ) (h₁ : p 1 = -2)
    (step : ∀ n, p (n+2) = -2 * p (n+1) - 9 * p n)
    (n : ℕ) (hn : 0 < n) : p n ≠ 2 * 3^n := by
  cases n with
  | zero => omega
  | succ k =>
    have h := trace_mod_three p h₁ step k
    rw [pow_succ]
    omega

/-- Start at the certain Z record. The scaled trace is twice the raw Z score.
The positive-index Z score can never equal the normalizer 3^n. -/
theorem scores_no_return (Zs Ys : ℕ → ℤ) (z₀ : Zs 0 = 1) (y₀ : Ys 0 = 0)
    (zs : ∀ n, Zs (n+1) = -Zs n - 4 * Ys n)
    (ys : ∀ n, Ys (n+1) = 2 * Zs n - Ys n)
    (n : ℕ) (hn : 0 < n) : Zs n ≠ 3^n := by
  let p (k : ℕ) := 2 * Zs k
  have h₁ : p 1 = -2 := by
    unfold p
    rw [zs 0, z₀, y₀]
    decide
  have step (k : ℕ) : p (k+2) = -2 * p (k+1) - 9 * p k := by
    unfold p
    rw [zs (k+1), ys k, zs k]
    ring
  intro h
  exact trace_no_return p h₁ step n hn (congrArg (fun a : ℤ => 2 * a) h)

end Obelisk.Bisection.Raw
#print axioms Obelisk.Bisection.Raw.trace_mod_three
#print axioms Obelisk.Bisection.Raw.trace_no_return
#print axioms Obelisk.Bisection.Raw.scores_no_return
