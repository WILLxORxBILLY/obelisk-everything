import Std
namespace Charge33
-- Counting inequalities for length 12. a and b are true and false key counts.
theorem sphere_coord (a b : Nat) (n : 230 ≤ a+b)
    (zeros : 12*a + b ≤ 2048) (ones : a + 12*b ≤ 2048) :
    64 < a ∧ 64 < b := by omega

theorem forbid_duplicates (n a : Nat) (large : n ≤ 2*a)
    (size : n ≥ 230) (packing : 11*a ≤ 1024) : False := by omega

example : 2^11 < 231 * 12 ∧ 256 * 13 ≤ 2^12 := by decide
theorem one_constraint (truth : Nat) (large : 64 < truth)
    (rank : Nat) (uniform : truth * 2^rank = 256) (nonempty : truth < 256) :
    rank = 1 := by
  cases rank with
  | zero => simp at uniform; omega
  | succ r =>
    cases r with
    | zero => rfl
    | succ t =>
      have h : 1 ≤ 2^t := Nat.succ_le_of_lt (Nat.pow_pos (by decide : 0 < 2))
      have j : 4 ≤ 2^(t+1+1) := by rw [Nat.pow_succ,Nat.pow_succ]; omega
      have k := Nat.mul_le_mul (show 65 ≤ truth by omega) j
      omega

theorem hole (t u v w : Bool) :
    ((!v && !w) && !(t && u)) =
    ((t,u,v,w) == (false,false,false,false) ||
     (t,u,v,w) == (true,false,false,false) ||
     (t,u,v,w) == (false,true,false,false)) := by
  cases t <;> cases u <;> cases v <;> cases w <;> rfl

theorem restore (pin flip : Bool) : (pin ^^ flip) ^^ flip = pin := by
  cases pin <;> cases flip <;> rfl
theorem stream_step (p r b : Nat) (lt : r<p) (bit : b ≤ 1) :
    (if p ≤ 2*r+b then 2*r+b-p else 2*r+b) = (2*r+b)%p := by
  split
  next h =>
    rw [Nat.mod_eq_sub_mod h]
    exact (Nat.mod_eq_of_lt (by omega)).symm
  next h => exact (Nat.mod_eq_of_lt (by omega)).symm
#print axioms sphere_coord
#print axioms forbid_duplicates
#print axioms one_constraint
#print axioms hole
#print axioms restore
#print axioms stream_step
end Charge33
