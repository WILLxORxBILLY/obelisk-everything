import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Ring

/-!
# Finite fair walk and squared prediction loss

Start at zero. Each additional step adds an independent fair sign. The
recursion averages the last sign conditionally on the previous sum. Thus
every length-k path has weight 2^(-k), including paths with equal endpoints.
The predictor below is one real scalar fixed before observing any signs.
-/

set_option autoImplicit false
noncomputable section
namespace GravityWalk

def expect : ℕ → (ℝ → ℝ) → ℝ
  | 0, f => f 0
  | k + 1, f => expect k (fun t => (f (t+1) + f (t-1)) / 2)

/-- Averaging the last sign sends a quartic to another quartic. -/
theorem quartic (k : ℕ) (a b c d e : ℝ) :
    expect k (fun t => a + b*t + c*t^2 + d*t^3 + e*t^4) =
      a + c*k + e*(3*(k:ℝ)^2 - 2*k) := by
  induction k generalizing a b c d e with
  | zero => simp [expect]
  | succ k ih =>
    rw [expect]
    calc
      _ = expect k (fun t => (a+c+e) + (b+3*d)*t + (c+6*e)*t^2 + d*t^3 + e*t^4) := by
        apply congrArg (expect k)
        funext t
        ring
      _ = _ := by rw [ih, Nat.cast_succ]; ring

theorem first (k : ℕ) : expect k (fun t => t) = 0 := by
  simpa using quartic k 0 1 0 0 0

theorem second (k : ℕ) : expect k (fun t => t^2) = (k : ℝ) := by
  simpa using quartic k 0 0 1 0 0

theorem third (k : ℕ) : expect k (fun t => t^3) = 0 := by
  simpa using quartic k 0 0 0 1 0

theorem fourth (k : ℕ) : expect k (fun t => t^4) = 3*(k:ℝ)^2 - 2*k := by
  simpa using quartic k 0 0 0 0 1

theorem expected_target (k : ℕ) (a D L : ℝ) :
    expect k (fun t => a + D*t^2 + L*t) = a+D*k := by
  simpa [add_assoc, add_comm, add_left_comm] using quartic k a L D 0 0

/-- The target is a quadratic function of the walk endpoint. -/
def loss (k : ℕ) (a D L x : ℝ) : ℝ :=
  expect k (fun t => (x - (a + D*t^2 + L*t))^2)

theorem squared_loss (k : ℕ) (a D L x : ℝ) :
    loss k a D L x = (x-a-D*k)^2 + D^2*(2*(k:ℝ)^2 - 2*k) + L^2*k := by
  unfold loss
  calc
    _ = expect k (fun t => (x-a)^2 + (-2*(x-a)*L)*t +
        (L^2-2*(x-a)*D)*t^2 + (2*D*L)*t^3 + D^2*t^4) := by
      apply congrArg (expect k)
      funext t
      ring
    _ = _ := by rw [quartic]; ring

theorem excess (k : ℕ) (a D L x : ℝ) :
    loss k a D L x - loss k a D L (a+D*k) = (x-(a+D*k))^2 := by
  rw [squared_loss, squared_loss]
  ring

theorem optimal (k : ℕ) (a D L x : ℝ) :
    loss k a D L (a+D*k) ≤ loss k a D L x := by
  rw [← sub_nonneg, excess]
  exact sq_nonneg _

theorem unique (k : ℕ) (a D L x : ℝ) :
    loss k a D L x = loss k a D L (a+D*k) ↔ x = a+D*k := by
  rw [← sub_eq_zero, excess, sq_eq_zero_iff, sub_eq_zero]

#print axioms quartic
#print axioms first
#print axioms second
#print axioms third
#print axioms fourth
#print axioms expected_target
#print axioms squared_loss
#print axioms excess
#print axioms optimal
#print axioms unique

end GravityWalk
