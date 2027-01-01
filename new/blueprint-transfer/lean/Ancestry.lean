import Occupied

namespace Transfer
open Eight

-- A signed actual ancestry under an explicitly supplied central fault map.
-- Drawing the same port twice is captured by using its same subtree.
-- Event names are proof variables, never external inputs to the inverse.
inductive Past
| root : W → Past
| use : Nat → Past → Past → Past
| reverse : Past → Past

def evalPast (fault : Nat → Bool) : Past → W
| .root a => a
| .use e a b => twist (mul (evalPast fault a) (evalPast fault b)) (fault e)
| .reverse a => inv (evalPast fault a)

def odd (fault : Nat → Bool) : Past → Bool
| .root _ => false
| .use e a b => odd fault a ^^ odd fault b ^^ fault e
| .reverse a => odd fault a

def clean (_ : Nat) := false

theorem oddLaw (fault : Nat → Bool) (w : Past) :
    evalPast fault w = twist (evalPast clean w) (odd fault w) := by
  induction w with
  | root a => simp [odd,evalPast,twist]
  | reverse a ih =>
    simp only [odd,evalPast,ih,twist,inv]
    simp only [Bool.xor_assoc, Bool.xor_comm, Bool.xor_left_comm]
  | use e a b ih jh =>
    simp only [odd,evalPast,ih,jh,twist,mul]
    simp only [clean,Bool.false_xor,Bool.xor_assoc, Bool.xor_comm, Bool.xor_left_comm]

theorem seenIffOdd (fault : Nat → Bool) (w : Past) :
    evalPast fault w ≠ evalPast clean w ↔ odd fault w = true := by
  rw [oddLaw]
  generalize evalPast clean w = y
  cases y with
  | mk g b => cases b <;> cases odd fault w <;> simp [twist]

-- Exchange of equal signed makers does not prove their identity.
theorem equalSigned (x stranger a : W) (eq : stranger = x) (s : Bool) :
    terminal (mul stranger a) (twist x s) a = (0,s) := by rw [eq,exactRead]

-- A fault before the fork is already in its zero point.
theorem preFork (x a : W) (r p : Bool) :
    terminal (mul (twist x r) a) (twist (twist x r) p) a = (0,p) := by rw [exactRead]

-- Remove only actual independent defects before rewinding the legal
-- word. Undoing the intended sign twice would corrupt the returned root.
theorem repairPair (x a : W) (p t r : Bool) :
    let faultBits := paired x a p t r
    let returned := twist x (p ^^ t)
    let child := twist (mul x a) r
    twist returned faultBits.1 = twist x p ∧ twist child faultBits.2 = mul x a := by
  rw [twoReads]
  dsimp only [twist]
  simp

end Transfer
#print axioms Transfer.oddLaw
#print axioms Transfer.seenIffOdd
#print axioms Transfer.equalSigned
#print axioms Transfer.preFork
#print axioms Transfer.repairPair
