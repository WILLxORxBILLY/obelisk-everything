import Std
set_option autoImplicit false
namespace ThreePrices

abbrev Pin := BitVec 4
abbrev Ix := Fin 4
def H (a : Pin) : Pin :=
  if a[0] ^^ a[1] ^^ a[2] ^^ a[3] then a ^^^ 15 else a
def bit (m : Pin) (i : Ix) : Bool := m.getLsbD i.val
def q (rival : Bool) (x y : Pin) (i : Ix) : Bool :=
  if rival then bit (H x &&& H y) i else bit (x &&& y) i
def moves (i j : Ix) : Prop := if i = 3 then j ≠ 2 else j ≠ 3
instance (i j : Ix) : Decidable (moves i j) := by unfold moves; infer_instance

theorem linearTrap : ∀ y : Pin, ∃ i : Ix, i ≠ 3 ∧ bit (H y) i = bit y 3 := by decide

-- A linear observation can arise on a cube fixed at 3 and a rival staying in 012.
inductive Tree where
 | leaf (answer : Bool)
 | ask (mask : Pin) (branch : Bool → Tree)
def run (r : Bool) : Tree → Ix → Bool → Prop
 | .leaf a, _, b => a = b
 | .ask m f, i, b =>
   ∃ j, moves i j ∧ run r (f (bit (if r then H m else m) i)) j b

theorem never (t : Tree) :
    ∃ i b, i ≠ 3 ∧ run false t 3 b ∧ run true t i b := by
  induction t with
  | leaf a => exact ⟨0,a,by decide,rfl,rfl⟩
  | ask y f ih =>
    obtain ⟨i, hi, eq⟩ := linearTrap y
    obtain ⟨j,b,hj,c,d⟩ := ih (bit y 3)
    refine ⟨i,b,hi,⟨3,by decide,c⟩,j,?_,?_⟩
    · simpa [moves,hi] using hj
    · simpa only [ite_true,eq] using d

set_option maxHeartbeats 1800000
set_option maxRecDepth 20000
theorem oneFails : ∀ x y : Pin, ∃ i j : Ix, q false x y i = q true x y j := by decide

-- The first bit with forced initial service is linear. Whatever the next
-- product is, some histories following that common first bit stay tied.
theorem lastOverlap : ∀ x y : Pin, ∃ i j : Ix,
    i ≠ 2 ∧ j ≠ 3 ∧ q false x y i = q true x y j := by decide

theorem twoFailWithFirst (m : Pin) (x y : Bool → Pin) :
    ∃ a i j : Ix, moves 3 i ∧ moves a j ∧
      bit m 3 = bit (H m) a ∧
      q false (x (bit m 3)) (y (bit m 3)) i =
      q true (x (bit (H m) a)) (y (bit (H m) a)) j := by
  obtain ⟨a,ha,e⟩ := linearTrap m
  obtain ⟨i,j,hi,hj,h⟩ := lastOverlap (x (bit m 3)) (y (bit m 3))
  exact ⟨a,i,j,by simpa [moves] using hi,by simpa [moves,ha] using hj,e.symm,by rw [e]; exact h⟩

def two (r : Bool) (i j : Ix) :=
  if q r 9 10 i then q r 4 4 j else !(q r 7 7 j)
def three (r : Bool) (i j k : Ix) :=
  let a := q r 15 1 i
  let b := if a then q r 1 2 j else q r 9 10 j
  if b then a else !(q r 7 7 k)
theorem exactTwo : ∀ r i j, moves i j → two r i j = r := by decide
theorem exactThree : ∀ r i j k, moves i j → moves j k →
    q r 15 15 i = true ∧ three r i j k = r := by decide

#print axioms linearTrap
#print axioms never
#print axioms oneFails
#print axioms lastOverlap
#print axioms twoFailWithFirst
#print axioms exactTwo
#print axioms exactThree
end ThreePrices
