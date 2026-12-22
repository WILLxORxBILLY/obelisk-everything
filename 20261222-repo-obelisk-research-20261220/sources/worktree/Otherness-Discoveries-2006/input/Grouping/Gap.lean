import Carry
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Tactic.Linarith

/-!
An alternative hypothesis using only exchanges on ports. Each frame is
local. It needs no assignment of the four names to the entire set.
-/
namespace Universal.Exchange
variable {P : Type} (L : Exchange P)

/-- Include o and all responses of e at pairs exchanged by the reference exchange. -/
def imageOf (i o e u : P) : Prop :=
  u = o ∨ ∃ x, x ≠ i ∧ x ≠ o ∧ L.s x (L.s i o x) e = u

/-- No two members, even equal ones, are paired by this exchange. -/
def gap (i o e : P) : Prop :=
  ∀ u v, L.imageOf i o e u → L.imageOf i o e v →
    L.s i (L.s o (L.s i o e) i) u ≠ v

section Algebra
variable {K : Type} [Field K] {i : P} {a : K → P}

/-- Just the harmonic evaluations used by the test, in a normalized frame.
The chart may be an embedded subline of a larger system. -/
structure Eval (i : P) (a : K → P) : Prop where
  injective : Function.Injective a
  away : ∀ x, a x ≠ i
  product : ∀ x, x ≠ 0 → L.s (a x) (L.s i (a 0) (a x)) (a 1) = a (x^2)
  mirror : ∀ y, L.s i (L.s (a 0) (L.s i (a 0) (a 1)) i) (a y) = a (-1-y)

variable {L : Exchange P}

theorem Eval.square (f : L.Eval i a) (x : K) : L.imageOf i (a 0) (a 1) (a (x^2)) := by
  by_cases h : x = 0
  · exact .inl (by rw [h,zero_pow (by decide : 2 ≠ 0)])
  · exact .inr ⟨a x, f.away x, fun e => h (f.injective e), f.product x h⟩

theorem Eval.forbidden (f : L.Eval i a) (g : L.gap i (a 0) (a 1)) (x y : K) :
    x^2 + y^2 ≠ -1 := by
  intro h
  apply g _ _ (f.square x) (f.square y)
  rw [f.mirror, ← h, add_sub_cancel_left]

theorem Eval.exact (f : L.Eval i a) (full : ∀ p, p ≠ i → ∃ x, a x = p) :
    L.gap i (a 0) (a 1) ↔ ∀ x y : K, x^2 + y^2 ≠ -1 := by
  refine ⟨f.forbidden, fun h u v hu hv => ?_⟩
  have read (w : P) (hw : L.imageOf i (a 0) (a 1) w) : ∃ x : K, w = a (x^2) := by
    rcases hw with rfl | ⟨p,hp,ne,rfl⟩
    · exact ⟨0,by simp⟩
    obtain ⟨x,rfl⟩ := full p hp
    exact ⟨x,f.product x (fun eq => ne (congrArg a eq))⟩
  obtain ⟨x,rfl⟩ := read u hu
  obtain ⟨y,rfl⟩ := read v hv
  rw [f.mirror]
  intro eq
  exact h x y (by rw [← f.injective eq,add_sub_cancel])

theorem finite_obstruction {p : ℕ} [Fact p.Prime] {b : ZMod p → P}
    (f : L.Eval i b) : ¬ L.gap i (b 0) (b 1) := by
  obtain ⟨x,y,h⟩ := ZMod.sq_add_sq p (-1)
  exact fun g => f.forbidden g x y h

theorem ordered_model [LinearOrder K] [IsStrictOrderedRing K]
    (f : L.Eval i a) (full : ∀ p, p ≠ i → ∃ x, a x = p) : L.gap i (a 0) (a 1) := by
  apply (f.exact full).mpr
  intro x y h
  linarith [sq_nonneg x,sq_nonneg y]

end Algebra
end Universal.Exchange
#print axioms Universal.Exchange.Eval.exact
#print axioms Universal.Exchange.finite_obstruction
#print axioms Universal.Exchange.ordered_model
