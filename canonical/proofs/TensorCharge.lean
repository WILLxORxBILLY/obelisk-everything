import Std

namespace TensorCharge

/-- A charged diagonal cannot be fixed as the increment of a silent pair
    while a refinement is constant along the lifted turn. -/
theorem obstruction {V W : Type} (B : V → V → Bool) (q : V → Bool)
    (C : W → W → Bool) (Q : W → Bool) (add : W → W → W)
    (tensor : V → V → W) (T : V → V) (a y : V)
    (silent : B a a = false) (charged : q a = true)
    (product : ∀ u v w z, C (tensor u v) (tensor w z) = (B u w && B v z))
    (refines : ∀ u v, Q (add u v) = ((Q u ^^ Q v) ^^ C u v))
    (diagonal : ∀ x, Q (tensor x x) = q x)
    (fixed : T a = a)
    (hit : tensor a (T y) = add (tensor a y) (tensor a a)) :
    Q (tensor (T a) (T y)) ≠ Q (tensor a y) := by
  rw [fixed, hit, refines, diagonal, product, silent, charged]
  cases Q (tensor a y) <;> cases B y a <;> decide

#print axioms obstruction
end TensorCharge
