import Std

namespace Reference
/-- One shared conditional action, including arbitrary spectator degrees. -/
theorem paired {X A : Type} (f : X → X) (q : A → A)
    (inv : ∀ z, q (q z) = z) (x y : X) (z : A) (c : Bool) :
    (if c then (f x, f y, q (q z)) else (x, y, z)) =
    ((if c then f x else x), (if c then f y else y), z) := by
  cases c <;> simp [inv]

/-- On active relative sign, whole SWAP corrected by the hyperbolic
spectator bits gives the active sign. Otherwise the read is erased. -/
theorem ternary : ∀ a b x y z t p q : Bool,
    let w := (x && y) ^^ (z && t) ^^ (p && q)
    let sw := (a && b) ^^ w
    let k := x ^^ y ^^ a ^^ b
    let flag := x ^^ y ^^ k
    flag = (a ^^ b) ∧ ((sw ^^ w) && !flag) = (a && !(a ^^ b)) := by
  decide +kernel

theorem crossed (u v : Rat) :
    2*((u*u+v*v)^2 - (u^4+v^4)) = (2*u*v)^2 ∧
    2*(u^4+v^4)-(u*u+v*v)^2 = (u*u-v*v)^2 := by
  constructor <;> grind

theorem noMatch {X R : Type} (f : X → X) (obs : X → R)
    (forget : ∀ x, obs (f x) = obs x) (q : X → Bool)
    {x : X} (diff : q (f x) ≠ q x) :
    ¬ ∃ dec : R → Bool, ∀ y, dec (obs y) = q y := by
  rintro ⟨dec, ok⟩
  apply diff
  rw [← ok, ← ok x, forget]

/-- The exchange address mask can be uncomputed after either branch. -/
theorem erase {X : Type} (f : X → X) (mask : X → Bool)
    (same : ∀ t, mask (f t) = mask t) (c : Bool) (x : X) :
    (mask x ^^ mask (if c then f x else x)) = false := by
  cases c <;> simp [same]

theorem inconclusive (a b : Nat) :
    2 * min a b + ((a - b) + (b - a)) = a + b := by omega

theorem twoClasses (a b : Int) :
    (a+b)^2 - (a-b)^2 = 4*a*b := by grind

#print axioms paired
#print axioms ternary
#print axioms crossed
#print axioms noMatch
#print axioms erase
#print axioms inconclusive
#print axioms twoClasses
end Reference
