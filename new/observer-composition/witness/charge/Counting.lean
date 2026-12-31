import Std

set_option autoImplicit false
namespace Rank22

-- At most one of the 64 possible graph indices is missing.
theorem twentyThree (s u v w : Nat) (hu : 16 ≤ u) (hv : 16 ≤ v) (hw : 16 ≤ w)
    (union : u + v + w ≤ 2 * (s + 1)) : 23 ≤ s := by
  omega

-- X and Y coordinates both nonzero. Include the excluded 79 points.
theorem noSplit (r l z out target : Nat) (hr : 23 ≤ r)
    (part : r + l + z = 63) (small : out ≤ 79)
    (mass : 4*r + 8*l + out = target) (weight : 496 ≤ target) : False := by
  omega

theorem nineZeros (r l z out target : Nat) (hr : 23 ≤ r)
    (part : r + l + z = 63)
    (mass : 12*r + 8*l + out = target) (weight : target ≤ 528) : 9 ≤ z := by
  omega

theorem noIsotropic (ones missing : Nat) (form : 120 ≤ ones)
    (bound : missing ≤ 79) (lift : ones ≤ missing) : False := by
  omega

-- The polar difference of g is affine along fixed d. Vanishing on an
-- affine spanning set determines the difference everywhere.
theorem transfer {V : Type} (plus : V → V → V) (f g : V → Bool) (d : V)
    (stable : ∀ w, f (plus w d) = f w) (constraint : ∀ w, f w = false → g w = false)
    (span : (∀ w, f w = false → g (plus w d) = g w) → ∀ w, g (plus w d) = g w) :
    ∀ w, g (plus w d) = g w := by
  apply span
  intro w hw
  rw [constraint w hw, constraint (plus w d) ((stable w).trans hw)]

-- A single correction bit on both axes of a hyperbolic plane can be
-- chosen to cancel any extra charge.
theorem repair (payload extra : Bool) :
    ((payload ^^ extra) ^^ (extra && extra)) = payload := by
  cases extra <;> cases payload <;> rfl

#print axioms twentyThree
#print axioms noSplit
#print axioms nineZeros
#print axioms noIsotropic
#print axioms transfer
#print axioms repair
end Rank22
