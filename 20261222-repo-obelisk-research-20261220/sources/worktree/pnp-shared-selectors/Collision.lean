import Rec
namespace Collision
-- Count successful transcripts. The remaining rank either persists on both
-- children or falls by one and at most one child can still succeed.
inductive Tree : Nat → Nat → Nat → Prop
| terminal (n : Nat) (h : n ≤ 1) : Tree 0 0 n
| keep {d r a b} : Tree d r a → Tree d r b → Tree (d+1) r (a+b)
| drop {d r a} : Tree d r a → Tree (d+1) (r+1) a

theorem bound {d r n} (tr : Tree d r n) : n * 2^r ≤ 2^d := by
  induction tr with
  | terminal n h => simpa
  | keep _ _ i j => rw [Nat.add_mul,pow_succ]; omega
  | drop _ i => rw [pow_succ,pow_succ,←mul_assoc]; omega

-- A new test with odd coefficient on the pivot cannot pass on both branches.
theorem choose (a b : Bool) :
    ¬ ((a ^^ false) = b ∧ (a ^^ true) = b) := by cases a <;> cases b <;> decide

-- With 16 selectors there are 16 diagonal pairs, 96 distance-one pairs
-- and 144 distance-two pairs. Work in units of a sixteenth of the tree.
theorem two (paths collisions : Nat) (pos : paths > 0)
    (lo : 64*paths ≤ collisions)
    (hi : 16*collisions ≤ (16*16+96*4+144)*paths) : False := by omega

theorem charge (h q : Nat) (budget : 16^h ≤ 4^q * 7^h) : 16*h ≤ 27*q := by
  by_contra! hh
  have a := Nat.pow_le_pow_left budget 27
  rw [mul_pow,←pow_mul,←pow_mul,←pow_mul] at a
  have b : 4^(q*27) ≤ 4^(16*h) := Nat.pow_le_pow_right (by decide) (by omega)
  have c := a.trans (Nat.mul_le_mul_right _ b)
  rw [Nat.mul_comm h 27, pow_mul,pow_mul,pow_mul,←mul_pow] at c
  have d : (4^16*7^27 : Nat)^h < (16^27 : Nat)^h := by
    apply Nat.pow_lt_pow_left <;> first | decide | omega
  omega
#print axioms bound
#print axioms two
#print axioms charge
end Collision
