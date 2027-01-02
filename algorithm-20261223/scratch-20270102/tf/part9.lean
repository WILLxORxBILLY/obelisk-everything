
/-! ## 52. `change` is the only paid word, up to free words (DICTIONARY.md row 10: "Nonlinear crossing"). Every two-input
    gate that is not affine is AND with free `other` and constants on its inputs and output, and AND is that gate the
    same way. So a cost that counts one nonlinear gate counts every nonlinear gate the same. -/
namespace ChangeForced
def Affine2 (g : Bool → Bool → Bool) : Prop := ∃ p q r : Bool, ∀ x y, g x y = xor (xor (p && x) (q && y)) r
theorem table_core : ∀ t0 t1 t2 t3 : Bool,
    let g := fun x y : Bool => if x then (if y then t3 else t2) else (if y then t1 else t0)
    (¬ ∃ p q r : Bool, ∀ x y : Bool, g x y = xor (xor (p && x) (q && y)) r) →
    (∃ a b c : Bool, ∀ x y : Bool, g x y = xor ((xor x a) && (xor y b)) c) ∧
    (∃ a b c : Bool, ∀ x y : Bool, (x && y) = xor (g (xor x a) (xor y b)) c) := by decide
theorem table_eq (g : Bool → Bool → Bool) (x y : Bool) :
    g x y = (if x then (if y then g true true else g true false) else (if y then g false true else g false false)) := by
  cases x <;> cases y <;> rfl
/-- The Change Forcing Theorem. -/
theorem change_forced (g : Bool → Bool → Bool) (h : ¬ Affine2 g) :
    (∃ a b c : Bool, ∀ x y : Bool, g x y = xor ((xor x a) && (xor y b)) c) ∧
    (∃ a b c : Bool, ∀ x y : Bool, (x && y) = xor (g (xor x a) (xor y b)) c) := by
  have k := table_core (g false false) (g false true) (g true false) (g true true)
  simp only [← table_eq g] at k
  exact k h
/-- And AND itself is not affine, so the paid word is needed. -/
theorem and_not_affine : ¬ Affine2 (fun x y => x && y) := by
  unfold Affine2; decide
end ChangeForced
