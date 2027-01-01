import Std
namespace ReturnTest
set_option maxHeartbeats 4000000
abbrev B := BitVec 1
def move (x y k : B) (p : B × B) : B × B :=
  (p.1 ^^^ x, p.2 ^^^ k ^^^ (y &&& p.1))
theorem undo (x y k i s : B) :
    move x y (k ^^^ (y &&& x)) (move x y k (i,s)) = (i,s) := by
  simp only [move, Prod.mk.injEq]
  bv_decide
theorem square (x y a b k l h m i s : B) :
    let u := move a b l (move x y k (i,s))
    let v := move x y m (move a b h (i,s))
    u.1 = v.1 ∧ (u.2 ^^^ v.2) =
      (k ^^^ l ^^^ h ^^^ m ^^^ (b &&& x) ^^^ (y &&& a)) := by
  simp only [move]
  bv_decide
theorem twoIndices (x y a b : B) (h : ((x &&& b) ^^^ (a &&& y)) = 1) :
    (x = 1 ∨ y = 1) ∧ (a = 1 ∨ b = 1) ∧ (x ≠ a ∨ y ≠ b) := by
  bv_decide
def row (x y z : B) := x ^^^ y ^^^ z
theorem grid (a b c d e f g h i j k l m n o p q r : B) :
    row (row (a ^^^ b ^^^ j ^^^ m) (b ^^^ c ^^^ k ^^^ n) (c ^^^ a ^^^ l ^^^ o))
        (row (d ^^^ e ^^^ m ^^^ p) (e ^^^ f ^^^ n ^^^ q) (f ^^^ d ^^^ o ^^^ r))
        (row (g ^^^ h ^^^ p ^^^ j) (h ^^^ i ^^^ q ^^^ k) (i ^^^ g ^^^ r ^^^ l)) = 0 := by
  unfold row
  bv_decide
theorem rectangle (a b c d u v w x j k l m p q : B) :
    ((a ^^^ b ^^^ c ^^^ d) ^^^ (a ^^^ p ^^^ u ^^^ v) ^^^ (b ^^^ p ^^^ w ^^^ x)
      ^^^ (c ^^^ q ^^^ j ^^^ k) ^^^ (d ^^^ q ^^^ l ^^^ m)) =
      ((u ^^^ j) ^^^ (w ^^^ k) ^^^ (v ^^^ l) ^^^ (x ^^^ m)) := by
  bv_decide

-- Lower envelope for three residual demands, after paying common capacity.
def bill (u v w : Nat) :=
  max (max w ((u+v+w+1)/2)) (max (v+w-21) (u+v+w-63))
theorem price (u v w t : Nat) :
    bill u v w ≤ t ↔
    w ≤ t ∧ u+v+w ≤ 2*t ∧ v+w ≤ t+21 ∧ u+v+w ≤ t+63 := by
  unfold bill
  omega
theorem matching (u v w p : Nat) (a : u ≤ v) (b : v ≤ w)
    (h : 2*p ≤ u+v+w) (j : p ≤ u+v) (k : p ≤ u+21) (l : p ≤ 63) :
    ∃ x y z : Nat, x+y+z = p ∧ x ≤ 21 ∧ y ≤ 21 ∧ z ≤ 21 ∧
       x+y ≤ u ∧ x+z ≤ v ∧ y+z ≤ w := by
  refine ⟨min 21 (p - (p-u) - (p-v)), min 21 (p - (p-u) - min 21 (p - (p-u) - (p-v))),
      p - min 21 (p - (p-u) - (p-v)) - min 21 (p - (p-u) - min 21 (p - (p-u) - (p-v))), ?_⟩
  omega
#print axioms undo
#print axioms square
#print axioms twoIndices
#print axioms grid
#print axioms rectangle
#print axioms price
#print axioms matching
end ReturnTest
