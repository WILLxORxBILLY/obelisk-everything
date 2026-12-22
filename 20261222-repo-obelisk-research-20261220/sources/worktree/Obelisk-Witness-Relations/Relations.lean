import Terms
import Closure
namespace Relations
open Recursive Recursive.Term
variable {A : Type} {D : A → A → Bool}
def incident (D : A → A → Bool) (x y z : Term A) :=
  pair D (diff x y) (diff y z)
theorem expand (sym : Sym D) (diag : Diag D) (x y z : Term A) :
    incident D x y z = xor (xor (pair D x y) (pair D x z)) (pair D y z) := by
  unfold incident
  rw [left, right, right, alternating sym diag y]
  cases pair D y z <;> rfl
theorem cancellation (D : A → A → Bool) (x y z p : Term A) :
    xor (pair D (diff x y) p) (pair D (diff y z) p) = pair D (diff x z) p := by
  rw [left, left, left]
  cases pair D x p <;> cases pair D y p <;> cases pair D z p <;> decide
theorem distinct (sym : Sym D) (diag : Diag D) (x y z : Term A)
    (yes : incident D x y z = true) : x ≠ y ∧ y ≠ z ∧ x ≠ z := by
  rw [expand sym diag] at yes
  refine ⟨?_, ?_, ?_⟩
  · intro e; subst x; simp [alternating sym diag y] at yes
  · intro e; subst z; simp [alternating sym diag y] at yes
  · intro e; subst z; simp [alternating sym diag x, symmetric sym y x] at yes
theorem silent (h : ∀ x y, D x y = false) (x y : Term A) : pair D x y = false := by
  induction x with
  | atom x =>
    induction y with
    | atom y => exact h x y
    | diff y z i j => rw [right,i,j]; rfl
  | diff x y i j => rw [left,i,j]; rfl

open Generated in
theorem witnessWindow : ∀ a b c d : W,
    Generated.D a b = true → Generated.D b c = true → Generated.D c d = true →
    Generated.D a c = true → Generated.D b d = true →
    (Generated.D a d = false ↔ a = d) := by decide
#print axioms expand
#print axioms cancellation
#print axioms distinct
#print axioms silent
#print axioms witnessWindow
end Relations

namespace Relations
open Recursive Recursive.Term
variable {A : Type} {D : A → A → Bool}
theorem reverse (sym : Sym D) (diag : Diag D) (x y z : Term A) :
    incident D x y z = incident D z y x := by
  rw [expand sym diag, expand sym diag, symmetric sym z y, symmetric sym z x, symmetric sym y x]
  cases pair D x y <;> cases pair D x z <;> cases pair D y z <;> rfl
theorem depthTwo (sym : Sym D) (a b c d : Term A)
    (ab : pair D a b = true) (bc : pair D b c = true) (cd : pair D c d = true) :
    pair D (diff a c) (diff b d) = !(pair D a d) := by
  rw [left, right, right, symmetric sym c b, ab, bc, cd]
  cases pair D a d <;> rfl
#print axioms reverse
#print axioms depthTwo
end Relations
