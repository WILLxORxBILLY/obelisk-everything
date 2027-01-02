import Obelisk
namespace Gate
-- A selected even subset of four distinct points with zero XOR cannot have size two.
def mask {n : Nat} (b : Bool) (x : BitVec n) : BitVec n := if b then x else 0
theorem monochrome {n : Nat} (a b c d : BitVec n)
    (ab : a ≠ b) (ac : a ≠ c) (ad : a ≠ d)
    (bc : b ≠ c) (bd : b ≠ d) (cd : c ≠ d)
    (i j k l : Bool) (even : (i ^^ j ^^ k ^^ l) = false)
    (zero : mask i a ^^^ mask j b ^^^ mask k c ^^^ mask l d = 0) :
    i = j ∧ j = k ∧ k = l := by
  cases i <;> cases j <;> cases k <;> cases l <;>
    simp_all [mask, BitVec.xor_eq_zero_iff]

-- Connected hyperedges propagate equality on arbitrary cell sets.
inductive Chain {X : Type} (edges : X → X → Prop) (a : X) : X → Prop
  | refl : Chain edges a a
  | tail {b c : X} : Chain edges a b → edges b c → Chain edges a c

theorem propagate {X Y : Type} (edges : X → X → Prop) (color : X → Y)
    (edge : ∀ u v, edges u v → color u = color v)
    (a b : X) (path : Chain edges a b) : color a = color b := by
  induction path with
  | refl => rfl
  | tail _ h ih => exact ih.trans (edge _ _ h)

-- Among three pairs, m have both directions independent modulo constants.
-- Those m pairs lie together in a b-dimensional subspace. The others add at most one each.
theorem pairBound (v b m : Nat) (m3 : m ≤ 3)
    (spanBound : v ≤ 2*m + (3-m)) (joint : v ≤ b + (3-m)) :
    2*v ≤ b + 6 := by omega

theorem excluded (v b m : Nat) (m3 : m ≤ 3)
    (full : v ≤ 2*m + (3-m)) (common : v ≤ b + (3-m))
    (short : b+6 < 2*v) : False :=
  Nat.not_lt.mpr (pairBound v b m m3 full common) short

theorem pairWitness : ∃ m b : Nat, m ≤ 3 ∧ 5 ≤ 2*m + (3-m) ∧
    5 ≤ b + (3-m) ∧ b+6 = 2*5 := by exact ⟨2,4,by decide⟩
theorem colorWitness : ∃ a b c d : BitVec 6, a ≠ b ∧ a ≠ c ∧ a ≠ d ∧
    b ≠ c ∧ b ≠ d ∧ c ≠ d ∧ mask true a ^^^ mask true b ^^^ mask true c ^^^ mask true d = 0 :=
  ⟨0,1,2,3, by decide⟩
#print axioms monochrome
#print axioms propagate
#print axioms pairBound
#print axioms excluded
#print axioms pairWitness
#print axioms colorWitness
end Gate
