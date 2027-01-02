import Std
namespace Four31

-- Coordinate of a vector-valued answer on a last two-bit plane.
def atCorner (p g h c u v i j : Bool) : Bool :=
  p ^^ (g && i) ^^ (h && j) ^^ (c && (i ^^ u) && (j ^^ v))

theorem offsets (p g h c u v : Bool) :
    let x := atCorner p g h c u v false false
    (x ^^ (c && u && v)) = p ∧
    atCorner p g h c u v true false = (x ^^ g ^^ (c && v)) ∧
    atCorner p g h c u v false true = (x ^^ h ^^ (c && u)) ∧
    atCorner p g h c u v true true = (x ^^ g ^^ h ^^ (c && (!(u ^^ v)))) := by
  cases p <;> cases g <;> cases h <;> cases c <;> cases u <;> cases v <;> decide

-- A shift of the first slope by the output column can be absorbed
-- by changing one previous reading. The constant correction is available.
theorem absorb (p g h c u v i j : Bool) :
    atCorner p (g ^^ c) h c u v i j =
      atCorner (p ^^ (c && u)) g h c u (!v) i j := by
  cases p <;> cases g <;> cases h <;> cases c <;> cases u <;> cases v <;>
    cases i <;> cases j <;> rfl

theorem transvection (b l r : Bool) : (b ^^ (l && r) ^^ (r && l)) = b := by
  cases b <;> cases l <;> cases r <;> rfl

-- The exceptional derivative cannot be constant if one unaffected
-- point of each polar value remains in the hyperplane.
theorem varying (d c : Bool)
    (u : (d ^^ false) = c) (v : (d ^^ true) = c) : False := by
  cases d <;> cases c <;> simp_all

end Four31
#print axioms Four31.offsets
#print axioms Four31.absorb
#print axioms Four31.transvection
#print axioms Four31.varying
