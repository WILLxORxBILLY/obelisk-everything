import Std

namespace Pressure30

theorem attached (p b : Nat) (paid : 3 + p + 3*b ≤ 4 + p + 2*b) :
    b ≤ 1 := by omega

theorem large (p b : Nat) (paid : 5 + p + 3*b ≤ 5 + p + 2*b) :
    b = 0 := by omega

-- A fixed correction is already absorbed into U,V,P.
def out (u v p x y : Bool) := ((x ^^ u) && (y ^^ v)) ^^ p

theorem firstDiff (u v p x y : Bool) :
    (out u v p x y ^^ out u v p (!x) y) = (y ^^ v) := by
  cases u <;> cases v <;> cases p <;> cases x <;> cases y <;> rfl

theorem inverse (u v p : Bool) :
    let a := out u v p false false
    let b := out u v p false true
    let c := out u v p true false
    (a ^^ b, a ^^ c, a ^^ ((a ^^ b) && (a ^^ c))) = (u,v,p) := by
  cases u <;> cases v <;> cases p <;> rfl

theorem shift (u v p x y q : Bool) :
    out u v (p ^^ q) x y = (out u v p x y ^^ q) := by
  simp [out]

-- A fixed slope plus multiples of c cannot contain both possible changes
-- of just the high bit if a low bit of c is present.
theorem projection (u v p i j : Bool) (live : u = true ∨ v = true)
    (l : (u && i) = (u && j)) (r : (v && i) = (v && j)) :
    (p && i) = (p && j) := by
  rcases live with a|a
  · subst u
    simp at l
    rw [l]
  · subst v
    simp at r
    rw [r]

-- If the only compatible direction were unique, the two generators
-- of the projected plane could not both pass.
theorem two {X : Type} (ok : X → Prop)
    (limit : ∀ x y, ok x → ok y → x = y) (u v : X)
    (independent : u ≠ v) (a : ok u) (b : ok v) : False :=
  independent (limit u v a b)

end Pressure30
#print axioms Pressure30.attached
#print axioms Pressure30.large
#print axioms Pressure30.firstDiff
#print axioms Pressure30.inverse
#print axioms Pressure30.shift
#print axioms Pressure30.projection
#print axioms Pressure30.two
