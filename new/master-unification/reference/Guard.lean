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

namespace Reference
theorem gram (u v w : Rat) :
    let T := u^2+v^2
    let R := u^2+v*w
    let S := u^2+w^2
    T-2*R+S = (v-w)^2 ∧ T*S-R^2 = u^2*(T-2*R+S) := by
  dsimp
  constructor <;> grind

theorem stationary (v w : Rat) (h : w = v → v = 0)
    (e : (v-w)^2 = 0) : v = 0 := by
  apply h
  grind

theorem determine (x y t r s : Rat)
    (a : t*s-r^2=x*(t-2*r+s)) (b : t*s-r^2=y*(t-2*r+s))
    (h : t-2*r+s ≠ 0) : x=y := by
  grind

theorem stoppedCollision : ¬ ∃ f : Rat → Rat → Rat → Rat,
    ∀ x y c : Rat, 0 ≤ x → 0 ≤ y → x+y=1 → 0 ≤ c → c ≤ 1 →
    f (x+y) (x+c*y) (x+c*c*y) = x := by
  rintro ⟨f,h⟩
  have a := h 0 1 1 (by grind) (by grind) (by grind) (by grind) (by grind)
  have b := h 1 0 1 (by grind) (by grind) (by grind) (by grind) (by grind)
  simp at a b
  grind

#print axioms gram
#print axioms stationary
#print axioms determine
#print axioms stoppedCollision
end Reference

namespace Reference
theorem quarterProbe (x y c : Rat) :
    let T := x+y
    let R := x+c*y
    let R' := y+c*x
    let G := 2*T-R-R'
    G=(1-c)*T ∧ x*G=T*(T-R') ∧ y*G=T*(T-R) := by
  dsimp
  refine ⟨?_,?_,?_⟩ <;> grind
theorem nonzeroGain (T c : Rat) (ht : T ≠ 0) (hc : c ≠ 1) :
    (1-c)*T ≠ 0 := by grind
#print axioms quarterProbe
#print axioms nonzeroGain
end Reference
