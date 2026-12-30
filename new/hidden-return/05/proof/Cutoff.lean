import Std
namespace Cutoff

-- Scores are cleared by 4^n, with p = 2^n. Rational inputs, no floats.
structure Triple where
  t : Rat
  x : Rat
  y : Rat

def score (a : Triple) (p : Rat) := a.y*p*p - 2*a.x*p + a.t

def step (a b : Triple) : Prop :=
  b.t = a.t ∧ 0 ≤ 4*a.y - b.y ∧ 4*a.x - 2*b.x ≤ 4*a.y - b.y

theorem transfer (a b : Triple) (h : step a b) (p : Rat) (hp : 1 ≤ p) :
    score b p ≤ score a (2*p) := by
  obtain ⟨ht, hu, hv⟩ := h
  have t : 0 ≤ p := by grind
  have m := Rat.mul_nonneg hu (show 0 ≤ p - 1 by grind)
  have d := Rat.mul_nonneg (show 0 ≤ (4*a.y-b.y)-(4*a.x-2*b.x) by grind) t
  have f := Rat.mul_nonneg m t
  unfold score
  grind

def scale : Nat → Rat
| 0 => 1
| n+1 => 2*scale n

theorem scale_ge (n : Nat) : 1 ≤ scale n := by
  induction n with
  | zero => decide
  | succ n ih => rw [scale]; grind

theorem every_depth (a : Nat → Triple)
    (hs : ∀ i, step (a i) (a (i+1))) (h0 : ∀ i, 0 ≤ score (a i) 1)
    (n i : Nat) : 0 ≤ score (a i) (scale n) := by
  induction n generalizing i with
  | zero => exact h0 _
  | succ n ih =>
    rw [scale]
    exact Rat.le_trans (ih (i+1)) (transfer _ _ (hs i) _ (scale_ge n))

def residual (a : Triple) (z : Rat) : Triple := ⟨a.t-z,a.x-z,a.y-z⟩

theorem leakage (a : Triple) (z p : Rat) :
    score (residual a z) p = score a p - z*(p-1)*(p-1) := by
  simp only [score,residual]
  grind

theorem no_false_zero (a : Triple) (z p : Rat) (hp : 1 < p)
    (hz : 0 ≤ z) (pure : score a p = 0) (test : 0 ≤ score (residual a z) p) :
    z = 0 := by
  rw [leakage,pure] at test
  by_cases e : z = 0
  · exact e
  have t : 0 < p-1 := by grind
  have g := Rat.mul_pos (Rat.mul_pos (show 0 < z by grind) t) t
  grind

theorem no_false_decrement (b : Rat) (h : 0 ≤ b) (test : 1 ≤ 1 - b/2) :
    b = 0 := by grind

theorem selector (x y z : Fin 2) :
    (∃ u v : Fin 3, u ≠ v ∧ u.val ≠ z.val ∧ v.val ≠ z.val ∧
      u.val ≠ x.val ∧ v.val ≠ y.val) ↔ z = x ∨ z = y := by
  revert x y z
  decide

#print axioms transfer
#print axioms scale_ge
#print axioms every_depth
#print axioms leakage
#print axioms no_false_zero
#print axioms no_false_decrement
#print axioms selector
end Cutoff
