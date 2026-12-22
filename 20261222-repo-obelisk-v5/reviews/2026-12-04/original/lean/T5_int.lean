import Obelisk
open Obelisk Lean.Grind
/-! Over the integers (an ordered commutative ring the generic theorems accept) the only cell in a
meridian is the base-rim point and there is no off-interface cell. -/
example (p : Pt Int Unit) : ¬ InStrictExterior p := by
  simp only [InStrictExterior]; omega
example (p : Pt Int Unit) (hp : IsCell p) : p.r = 1 ∧ p.h = 0 := by
  rw [isCell_iff_inCellDomain] at hp; simp only [InCellDomain] at hp; omega
/-! Generic theorems instantiate at Int. -/
example (p : Pt Int Unit) (hp : InStrictExterior p) := strict_exterior_apex_order p hp
