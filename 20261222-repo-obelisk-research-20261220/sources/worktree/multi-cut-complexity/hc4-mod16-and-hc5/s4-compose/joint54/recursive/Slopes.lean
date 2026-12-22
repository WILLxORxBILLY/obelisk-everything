import Obelisk
namespace Slope

-- With p = a*b*d + a*u + b*v + d*w + r, all residual terms of p*a+p
-- use only V, aV,bV,dV,abV,adV. No factor-independence premise.
theorem absorb : ∀ a b d u v w r : Bool,
  let p := (a && b && d) ^^ (a && u) ^^ (b && v) ^^ (d && w) ^^ r
  (p && a) ^^ p =
     ((a && b && v) ^^ (b && v) ^^ (a && d && w) ^^ (d && w) ^^ (a && r) ^^ r) := by
  decide
#print axioms absorb

-- Two sheets with common residual input. p0+p1 is the projected mass.
theorem projectSlope : ∀ p0 p1 t : Bool,
  ((p0 && t) ^^ (p1 && (!t))) ^^ (p0 ^^ p1) =
  p1 ^^ ((p0 ^^ p1) && (!t)) := by decide
#print axioms projectSlope

theorem erase : ∀ u m s i : Bool, (u ^^ m) = false → m = false →
    (s ^^ (i && u)) = false → s = false := by decide
#print axioms erase

theorem slotWitness : ∃ a b d u v w r : Bool,
    a = true ∧ ((a && b && d) ^^ (a && u) ^^ (b && v) ^^ (d && w) ^^ r) = true :=
  ⟨true,true,true,false,false,false,false,rfl,rfl⟩
#print axioms slotWitness
