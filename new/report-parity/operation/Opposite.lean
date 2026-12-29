import Ten
namespace Opposite
open FiveSpace Ten
set_option autoImplicit false

-- One row of the sharpness table, in the left order of Ten.initial.
def rival : List Nat := [6,20,16,2,10,4,8,9,3,12]
def paired := (initial.map Prod.fst).zip rival

def image : List Z → List Z
  | [] => [(0,0)]
  | x :: xs => let s := image xs; s ++ s.map (fuse x)

def admissible (z : Z) := edges.contains z.1 && edges.contains z.2
def candidates := (image paired).filter admissible

theorem masks :
    totalMask (paired.map Prod.fst) = 31 ∧ totalMask (paired.map Prod.snd) = 0 ∧
    paired.length = 10 ∧ paired.all admissible = true ∧ rival.Nodup :=
  by decide +kernel

set_option maxRecDepth 10000
set_option maxHeartbeats 10000000
theorem count : (image paired).length = 1024 ∧ candidates.length = 232 :=
  by decide +kernel

/-- In an opposite silent pair, complementing the role vector changes
the first mask by the full set and keeps the second mask. -/
theorem complement :
    (edges.all fun x => !(edges.contains (31 ^^^ x))) = true ∧
    ((List.range 32).all fun x =>
      (edges.contains x || edges.contains (31 ^^^ x)) == (x != 0 && x != 31)) = true :=
  by decide +kernel

#print axioms masks
#print axioms count
#print axioms complement
end Opposite
