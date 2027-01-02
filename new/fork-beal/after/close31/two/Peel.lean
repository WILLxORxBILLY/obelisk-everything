import Std
namespace Two31

-- Pull back the feed into the t coordinate. This is the local identity
-- for any later operand with the indicated feed bit.
theorem absorb (t g a feed : Bool) :
    (a ^^ (feed && t) ^^ (feed && g)) = (a ^^ (feed && (t ^^ g))) := by
  cases t <;> cases g <;> cases a <;> cases feed <;> rfl

-- The output after the same substitution, and the slice r = effective λ.
theorem shear (t g r coeff : Bool) :
    ((t && r) ^^ (coeff && g)) =
    (((t ^^ g) && r) ^^ ((r ^^ coeff) && g)) := by
  cases t <;> cases g <;> cases r <;> cases coeff <;> rfl

theorem erase (t g r : Bool) :
    ((t && r) ^^ (r && g)) = ((t ^^ g) && r) := by
  cases t <;> cases g <;> cases r <;> rfl

theorem reversed (t g r : Bool) :
    ((t && r) ^^ ((!r) && g)) = (((t ^^ g) && r) ^^ g) := by
  cases t <;> cases g <;> cases r <;> rfl

-- In each component the slope depends on a start through one shared bit.
theorem commonSlope (a w v c j k : Bool) :
    ((a ^^ w ^^ (c && j)) ^^ (a ^^ w ^^ v ^^ (c && k))) =
      (v ^^ (c && (j ^^ k))) := by
  cases a <;> cases w <;> cases v <;> cases c <;> cases j <;> cases k <;> rfl

-- The three tested rows on a plane have even error parity.
theorem linearPlane (u v w : Bool) (h : (u ^^ v ^^ w) = false) :
    w = (u ^^ v) := by
  cases u <;> cases v <;> cases w <;> simp_all

end Two31
#print axioms Two31.absorb
#print axioms Two31.shear
#print axioms Two31.erase
#print axioms Two31.reversed
#print axioms Two31.commonSlope
#print axioms Two31.linearPlane
