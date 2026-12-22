import ObeliskV6.Bridges.RefinementTable
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.Ring

/-! The low bit of the signed count reads the native charge pairing.
The bag formulas below are copied literally from the named studies in
obelisk-v6-wt. The comparison chiB itself comes from the v6 import. -/
namespace ResponseRing
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable

-- forcing/grouping/Orbit.lean, H
def H (v : Fin 4 → ℤ) : Fin 4 → ℤ := ![-v 2-v 3, v 3-v 2, v 0+v 1, v 0-v 1]

-- forcing/grouping/CountFromContrast.lean
abbrev Bag := Fin 4 → ℤ
def flipPair (v : Bag) : Bag := ![-v 1,v 0,-v 3,v 2]
def dot_raw (z v : Bag) : ℤ := z 0*v 0 + z 1*v 1 + z 2*v 2 + z 3*v 3

def count (z v : Bag) : ℤ :=
  2 * dot_raw (flipPair z) v ^ 2 + dot_raw (H (flipPair z)) v ^ 2

-- forcing/copy/ResidueCharge.lean
def oddBit (x : ℤ) := decide (x % 2 = 1)
def residual (v : Bag) : G := (oddBit (v 0+v 1),oddBit (v 2+v 3))

private theorem low_square (x y : ℤ) : (2*x^2+y^2)%2 = y%2 := by
  have h : y^2%2 = y%2 := by
    rw [pow_two, Int.mul_emod]
    rcases Int.emod_two_eq y with e|e <;> rw [e] <;> decide
  omega

private theorem low_cross (a b c d : ℤ) :
    (a*d+b*c)%2 = (chiB (oddBit a,oddBit b) (oddBit c,oddBit d)).toNat := by
  rw [Int.add_emod, Int.mul_emod a d, Int.mul_emod b c]
  unfold oddBit
  rcases Int.emod_two_eq a with ha|ha <;> rcases Int.emod_two_eq b with hb|hb <;>
    rcases Int.emod_two_eq c with hc|hc <;> rcases Int.emod_two_eq d with hd|hd <;>
    rw [ha,hb,hc,hd] <;> decide

theorem parity (z v : Bag) :
    count z v % 2 = (chiB (residual z) (residual v)).toNat := by
  have e : dot_raw (H (flipPair z)) v =
      (z 0+z 1)*(v 2+v 3) + (z 2+z 3)*(v 0+v 1) -
      2*(z 2*v 0 + z 1*v 2 + (z 0+z 1)*v 3) := by
    simp [dot_raw,H,flipPair]
    ring
  unfold count residual
  rw [low_square,e,← low_cross]
  omega

/-- Two count parities suffice to read the entire residual charge. -/
theorem two_probes (v : Bag) :
    (oddBit (count ![0,0,1,0] v), oddBit (count ![1,0,0,0] v)) = residual v := by
  unfold oddBit
  rw [parity,parity]
  obtain ⟨_|_,_|_⟩ := residual v <;> decide

end ResponseRing

#print axioms ResponseRing.parity
#print axioms ResponseRing.two_probes
