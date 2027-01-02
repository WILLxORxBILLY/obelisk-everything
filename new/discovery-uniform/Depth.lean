import Std
namespace Savings

theorem delta (a b x y : Bool) :
   (((a ^^ x) && (b ^^ y)) ^^ (a && b)) =
    ((x && b) ^^ (a && y) ^^ (x && y)) := by
  cases a <;> cases b <;> cases x <;> cases y <;> rfl

theorem pair (a b x y : Bool) :
   ((a && b) && (((a ^^ x) && (b ^^ y)) ^^ (a && b))) =
   ((a && b) && (x ^^ y ^^ (x && y))) := by
  cases a <;> cases b <;> cases x <;> cases y <;> rfl

/-- Height h allows up to two full subtrees after an ordinary node. -/
theorem split (h l r : Nat) (hl : l+1 ≤ 2^h) (hr : r+1 ≤ 2^h) :
    (1+l+r)+1 ≤ 2^(h+1) := by
  rw [Nat.pow_succ]
  omega

theorem depthBound (k s n roots f : Nat) (hf : 1 ≤ f)
    (used : n ≤ k) (capacity : n ≤ f*roots) (expansion : s+roots ≤ 2*n) :
    f*s+k ≤ 2*f*k := by
  have h := Nat.mul_le_mul_left f expansion
  rw [Nat.mul_add, Nat.mul_left_comm] at h
  have e := Nat.mul_le_mul_right (k-n) hf
  have t : f*k = f*n + f*(k-n) := by
    rw [← Nat.mul_add, Nat.add_sub_of_le used]
  rw [Nat.mul_assoc]
  omega

theorem twoLayers (k s n r : Nat) (a : n ≤ k) (b : n ≤ 2*r) (c : s+r ≤ 2*n) :
    2*s ≤ 3*k := by omega

def flags (x y z w t : Bool) : Bool × Bool :=
  let a := x ^^ (y && !x)
  let b := z && !w
  (a ^^ b, (((a ^^ w) && !t) ^^ t) ^^ (b && !z))

theorem block (x y z w t : Bool) :
    (flags x y z w t = (false,false)) ↔
    (x=false ∧ y=false ∧ z=false ∧ w=false ∧ t=false) := by
  cases x <;> cases y <;> cases z <;> cases w <;> cases t <;> decide
end Savings
#print axioms Savings.delta
#print axioms Savings.pair
#print axioms Savings.split
#print axioms Savings.depthBound
#print axioms Savings.twoLayers
#print axioms Savings.block
