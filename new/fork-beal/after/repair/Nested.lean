import Mathlib.Data.Nat.Basic
import Mathlib.Tactic.Linarith

set_option autoImplicit false
namespace Nested

/-- A nonblank trace is represented by the infinite case, treated separately.
    Here both packing counts are finite. -/
theorem available (w W p q capP capQ : ℕ) (hw : w ≤ W)
    (hp : capP ≤ w * p) (hq : capQ ≤ w * q) :
    capQ ≤ W * p ∨ capP ≤ W * q := by
  rcases Nat.le_total q p with h|h
  · exact Or.inl (hq.trans (Nat.mul_le_mul hw h))
  · exact Or.inr (hp.trans (Nat.mul_le_mul hw h))

theorem preserved {W p capOpp capNew pNew : ℕ}
    (allowed : capOpp ≤ W * p) (kept : capNew ≤ capOpp) (pack : p ≤ pNew) :
    capNew ≤ W * pNew := kept.trans (allowed.trans (Nat.mul_le_mul_left W pack))

theorem smallStep {w W p t K cost : ℕ} (small : p ≤ t+K)
    (charge : cost ≤ W*p+w*p) :
    t+cost+K ≤ (1+W+w)*(t+K) := by
  have h₁ := Nat.mul_le_mul_left W small
  have h₂ := Nat.mul_le_mul_left w small
  nlinarith

/-- A union bound for ordered candidate intersections, with K choices per child. -/
theorem conflict {w h K : ℕ} (hw : 0 < w) (hk : K = 2*w*(h+1)^2) :
    h*(h-1)*w < K := by
  have h₁ := Nat.mul_le_mul_left h (Nat.sub_le h 1)
  have h₂ := Nat.mul_le_mul_right w h₁
  have h₃ : h*w ≥ 0 := Nat.zero_le _
  have h₄ : h^2*w ≥ 0 := Nat.zero_le _
  nlinarith

/-- Consecutive menu tests propagate a verified zero interval. -/
theorem propagate (W : ℕ) (zero : ℕ → Prop) (stages : ℕ)
    (start : zero 1)
    (tests : ∀ j, j < stages → zero ((1+W)^j) → zero ((1+W)^j + W*(1+W)^j)) :
    zero ((1+W)^stages) := by
  induction stages with
  | zero => simpa
  | succ k ih =>
    have h := tests k (by omega) (ih (fun j hj => tests j (by omega)))
    rw [pow_succ',add_mul,one_mul]
    exact h

theorem tight {p W : ℕ} :
    W*p ≤ W*p ∧ ¬ (W*p+1 ≤ W*p) := by omega

#print axioms available
#print axioms preserved
#print axioms smallStep
#print axioms conflict
#print axioms propagate
#print axioms tight
end Nested
