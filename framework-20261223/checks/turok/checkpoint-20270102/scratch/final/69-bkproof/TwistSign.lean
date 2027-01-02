import Mathlib.Algebra.Ring.Defs
import Mathlib.Algebra.Group.Basic
import Mathlib.Tactic.Abel
import Mathlib.Data.ZMod.Defs
import Mathlib.Tactic.DeriveFintype


/-!
# The twist sign (result BK, the step left open)

Checked with Lean 4.36.0 (leanprover/lean4:v4.36.0) and Mathlib commit fc4f59e577feb1a4956671bc04ac18aaaf8cd842.
Not yet built on the framework's Lean 4.15.0 / Mathlib v4.15.0.  It uses only basic ring lemmas, `abel`,
`Mathlib.Data.ZMod.Defs` and `decide`.

Four elements `A B C D` of any ring, each squaring to 1.  They stand for the literal lifts `a x, b y, c z, d w` of four grades
that add up to nothing, with `x, y` other (`AB = -BA`) and `z, w` other (`CD = -DC`).  Adding up to nothing forces the
twist (`m11 = m22 ≠ m12 = m21`), so the other four pairs follow one of two patterns:
* `M = 0110`: `A, C` and `B, D` commute; `A, D` and `B, C` anticommute;
* `M = 1001`: the reverse.
Let `h = ABCD` (the ordered product of the four lifts).  We prove, in any ring, with no form, rank or representation:
* `h * h = 1` and `h` commutes with `A, B, C, D`;
* `UV = -(h VU)` for `M = 0110` and `UV = h VU` for `M = 1001`, where `U = A + B` and `V = C + D`.
So when `h` is the scalar `±1` (it is, whenever the lifts of the four grades multiply to a scalar), the two orders
have one signed action and the sign is `-h` (0110) or `+h` (1001), as checked on both PairFold fixtures.
-/

namespace TwistSign

variable {R : Type*} [Ring R]

section
variable (A B C D : R)
  (hA : A * A = 1) (hB : B * B = 1) (hC : C * C = 1) (hD : D * D = 1)
  (hBA : B * A = -(A * B)) (hDC : D * C = -(C * D))

include hA hB hC hD hBA hDC

/-- Pattern `M = 0110`. -/
theorem twist0110 (hCA : C * A = A * C) (hDA : D * A = -(A * D)) (hCB : C * B = -(B * C)) (hDB : D * B = B * D) :
    let h := A * B * C * D
    h * h = 1 ∧ h * A = A * h ∧ h * B = B * h ∧ h * C = C * h ∧ h * D = D * h ∧
      (A + B) * (C + D) = -(h * ((C + D) * (A + B))) := by
  have sA : ∀ Y : R, A * (A * Y) = Y := fun Y => by rw [← mul_assoc, hA, one_mul]
  have sB : ∀ Y : R, B * (B * Y) = Y := fun Y => by rw [← mul_assoc, hB, one_mul]
  have sC : ∀ Y : R, C * (C * Y) = Y := fun Y => by rw [← mul_assoc, hC, one_mul]
  have sD : ∀ Y : R, D * (D * Y) = Y := fun Y => by rw [← mul_assoc, hD, one_mul]
  have rBA : ∀ Y : R, B * (A * Y) = -(A * (B * Y)) := fun Y => by rw [← mul_assoc, hBA, neg_mul, mul_assoc]
  have rCA : ∀ Y : R, C * (A * Y) = A * (C * Y) := fun Y => by rw [← mul_assoc, hCA, mul_assoc]
  have rDA : ∀ Y : R, D * (A * Y) = -(A * (D * Y)) := fun Y => by rw [← mul_assoc, hDA, neg_mul, mul_assoc]
  have rCB : ∀ Y : R, C * (B * Y) = -(B * (C * Y)) := fun Y => by rw [← mul_assoc, hCB, neg_mul, mul_assoc]
  have rDB : ∀ Y : R, D * (B * Y) = B * (D * Y) := fun Y => by rw [← mul_assoc, hDB, mul_assoc]
  have rDC : ∀ Y : R, D * (C * Y) = -(C * (D * Y)) := fun Y => by rw [← mul_assoc, hDC, neg_mul, mul_assoc]
  intro h
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp only [h, mul_assoc, add_mul, mul_add, neg_mul, mul_neg, neg_neg, neg_add, hA, hB, hC, hD, hBA, hCA, hDA, hCB, hDB, hDC,
      sA, sB, sC, sD, rBA, rCA, rDA, rCB, rDB, rDC, mul_one, one_mul] <;> abel

/-- Pattern `M = 1001`. -/
theorem twist1001 (hCA : C * A = -(A * C)) (hDA : D * A = A * D) (hCB : C * B = B * C) (hDB : D * B = -(B * D)) :
    let h := A * B * C * D
    h * h = 1 ∧ h * A = A * h ∧ h * B = B * h ∧ h * C = C * h ∧ h * D = D * h ∧
      (A + B) * (C + D) = h * ((C + D) * (A + B)) := by
  have sA : ∀ Y : R, A * (A * Y) = Y := fun Y => by rw [← mul_assoc, hA, one_mul]
  have sB : ∀ Y : R, B * (B * Y) = Y := fun Y => by rw [← mul_assoc, hB, one_mul]
  have sC : ∀ Y : R, C * (C * Y) = Y := fun Y => by rw [← mul_assoc, hC, one_mul]
  have sD : ∀ Y : R, D * (D * Y) = Y := fun Y => by rw [← mul_assoc, hD, one_mul]
  have rBA : ∀ Y : R, B * (A * Y) = -(A * (B * Y)) := fun Y => by rw [← mul_assoc, hBA, neg_mul, mul_assoc]
  have rCA : ∀ Y : R, C * (A * Y) = -(A * (C * Y)) := fun Y => by rw [← mul_assoc, hCA, neg_mul, mul_assoc]
  have rDA : ∀ Y : R, D * (A * Y) = A * (D * Y) := fun Y => by rw [← mul_assoc, hDA, mul_assoc]
  have rCB : ∀ Y : R, C * (B * Y) = B * (C * Y) := fun Y => by rw [← mul_assoc, hCB, mul_assoc]
  have rDB : ∀ Y : R, D * (B * Y) = -(B * (D * Y)) := fun Y => by rw [← mul_assoc, hDB, neg_mul, mul_assoc]
  have rDC : ∀ Y : R, D * (C * Y) = -(C * (D * Y)) := fun Y => by rw [← mul_assoc, hDC, neg_mul, mul_assoc]
  intro h
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    simp only [h, mul_assoc, add_mul, mul_add, neg_mul, mul_neg, neg_neg, neg_add, hA, hB, hC, hD, hBA, hCA, hDA, hCB, hDB, hDC,
      sA, sB, sC, sD, rBA, rCA, rDA, rCB, rDB, rDC, mul_one, one_mul] <;> abel

end
end TwistSign

namespace TwistSign

/-- Four grades that add up to nothing force the twist.  `B` is any comparison that is additive in its second place,
symmetric and zero on equal arguments (an alternating form over the two-element field).  With `x, y` other, `z, w` other and
`w = x + y + z`: `m12 = m21`, `m22 = m11`, and `m11 ≠ m12`. -/
theorem zsum_twist {V : Type*} [AddCommGroup V] (B : V → V → ZMod 2)
    (hadd : ∀ u v w, B u (v + w) = B u v + B u w) (hsym : ∀ u v, B u v = B v u) (halt : ∀ v, B v v = 0)
    (x y z w : V) (hxy : B x y = 1) (hzw : B z w = 1) (hsum : w = x + y + z) :
    B x w = B y z ∧ B y w = B x z ∧ B x z + B x w = 1 := by
  subst hsum
  simp only [hadd, halt] at hzw ⊢
  rw [hsym y x, hxy, hsym z x, hsym z y] at *
  generalize B x z = a at *
  generalize B y z = b at *
  revert a b hzw
  decide

end TwistSign

#print axioms TwistSign.twist0110
#print axioms TwistSign.twist1001
#print axioms TwistSign.zsum_twist
