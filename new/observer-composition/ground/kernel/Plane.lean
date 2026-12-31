import Std
set_option autoImplicit false
set_option maxRecDepth 5000
set_option maxHeartbeats 10000000

namespace Plane
abbrev V := Fin 8
def add (x y : V) : V := ⟨(x.val ^^^ y.val) % 8, Nat.mod_lt _ (by decide)⟩
def beta (x y : V) : Bool := decide (0 < x ∧ x < 4 ∧ 0 < y ∧ y < 4 ∧ x ≠ y)
def diff (f : V → V → Bool) (x y z : V) : Bool :=
  f x y ^^ f (add x y) z ^^ f y z ^^ f x (add y z)

def twist := diff beta
def small (x y z : V) := x = 0 ∨ y = 0 ∨ z = 0 ∨ x = y ∨ x = z ∨ y = z ∨ add x y = z
instance (x y z : V) : Decidable (small x y z) := by unfold small; infer_instance

theorem allPlanes : ∀ x y z, small x y z → twist x y z = false := by decide +kernel
theorem triple : twist 1 2 4 = true := by decide
theorem noCommon : ¬ ∃ f : V → V → Bool,
    (∀ x y z, diff f x y z = false) ∧ (∀ x y z, diff f x y z = twist x y z) := by
  rintro ⟨f,a,b⟩
  have bad := (a 1 2 4).symm.trans ((b 1 2 4).trans triple)
  contradiction
theorem invisible : ∀ x y z,
    (twist x y z ^^ twist y z x ^^ twist z x y ^^
     twist x z y ^^ twist y x z ^^ twist z y x) = false := by decide +kernel

#print axioms allPlanes
#print axioms triple
#print axioms noCommon
#print axioms invisible
end Plane
