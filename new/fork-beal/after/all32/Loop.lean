import Std
namespace Obelisk.Loop

def raw (a b c d e f : Bool) : Nat :=
  (if a && d then 39 else 0) ^^^
  (if a && e then 41 else 0) ^^^
  (if a && (d ^^ e) then 1 else 0) ^^^
  (if b && d then 50 else 0) ^^^
  (if (a ^^ b) && d then 2 else 0) ^^^
  (if b && e then 60 else 0) ^^^
  (if c && f then 4 else 0) ^^^
  (if (a ^^ b) && e then 8 else 0) ^^^
  (if b && (d ^^ e) then 16 else 0) ^^^
  (if (a ^^ b) && (d ^^ e) then 32 else 0)
theorem exact_loop (a b c d e f : Bool) :
    raw a b c d e f = (if (a && d) ^^ (b && e) ^^ (c && f) then 4 else 0) := by
  decide +revert
theorem same_type_forbidden : raw true false false false true false = 0 ∧
    (raw true false false false true false ^^^ 41) ≠ 0 := by decide
theorem join (a b c d : Bool) :
    (((a ^^ b) && (c ^^ d)) ^^ (a && d) ^^ (b && c)) = ((a && c) ^^ (b && d)) := by
  decide +revert
theorem minor (a b c d : Bool) :
    (((a && c) && (b && d)) ^^ ((a && d) && (b && c))) = false := by
  decide +revert
def diag (a b c : Bool) := (a && b) ^^ (a && c) ^^ (b && c)
theorem third (a b c s : Bool) :
    diag (a ^^ s) (b ^^ s) (c ^^ s) = (diag a b c ^^ s) := by
  decide +revert
theorem masks (x y z : Bool) (h : (x && y) = false) (i : (x && z) = false)
    (j : (y && z) = false) : ((x ^^ y) && (x ^^ z)) = x := by decide +revert

-- Twice the dimension count in Minors.md, after substituting the rank bound.
theorem loss (k q : Int) :
    (q-1)*(q-2) + 2*(q-1) - (q*(q+1)-k*(k-1)-2*(k-2)*(q-k)) =
    (k-1)*(k-2)-2+2*(k-3)*(q-k) := by
  grind
theorem saturation (k q : Int) (big : 3 < k) (full : k ≤ q)
    (zero : (k-3)*(q-k) ≤ 0) : q = k := by
  apply Classical.byContradiction
  intro neq
  have h : 0 < (k-3)*(q-k) := Int.mul_pos (by omega) (by omega)
  omega
theorem price (P S : Nat) (pre : P = 13755344108535) (tail : S = 336139980558) :
    P+10+S = 14091484089103 ∧ P+10+S < P+11+S := by omega
#print axioms exact_loop
#print axioms same_type_forbidden
#print axioms join
#print axioms minor
#print axioms third
#print axioms masks
#print axioms loss
#print axioms saturation
#print axioms price
end Obelisk.Loop
