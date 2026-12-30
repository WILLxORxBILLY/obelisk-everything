import Std

namespace OrderLimit

-- Bloch coordinates scaled by 5. A shared command selects the axis.
def v (a i : Bool) : Int × Int × Int :=
  let t := if i then -4 else 4
  if a then (0,3,t) else (t,3,0)

def dot (p q : Int × Int × Int) :=
  p.1*q.1 + p.2.1*q.2.1 + p.2.2*q.2.2

def overlap25 (a i b j : Bool) := (25 + dot (v a i) (v b j)) / 2

theorem table : ∀ a i b j : Bool,
    dot (v a i) (v a i) = 25 ∧
    overlap25 a i b j = (if a = b then (if i = j then 25 else 9) else 17) := by
  decide

theorem sameMean : ∀ a : Bool,
    (v a true).1 + (v a false).1 = 0 ∧
    (v a true).2.1 + (v a false).2.1 = 6 ∧
    (v a true).2.2 + (v a false).2.2 = 0 := by decide

-- Sum of the integer overlap envelope over all competing command strings.
def envelope : List Bool → Nat
| [] => 1
| _ :: xs => 25 * envelope xs + 17 * envelope xs

theorem factor (xs : List Bool) : envelope xs = 42 ^ xs.length := by
  induction xs with
  | nil => rfl
  | cons x xs ih =>
    rw [envelope, ih, List.length_cons, Nat.pow_succ, Nat.mul_comm _ 42]
    omega

#print axioms table
#print axioms sameMean
#print axioms factor

end OrderLimit
