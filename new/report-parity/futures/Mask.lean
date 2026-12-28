import Signature

/-! A concrete evaluator for the masks in the signature census.
Bits are indexed by the upper triangle of a 15 by 15 array. -/
namespace Mask
open Turns Signs Signature
set_option autoImplicit false

def dot (w : Nat → Bool) : Nat → Nat → Bool
  | 0,_ => false
  | n+1,u => dot w n u ^^ (w n && u.testBit n)

theorem linear (w : Nat → Bool) (n u v : Nat) :
    dot w n (u ^^^ v) = (dot w n u ^^ dot w n v) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [dot,ih,Nat.testBit_xor]
    exact (show ∀ a b x y z : Bool,
      (a ^^ b ^^ (x && (y ^^ z))) = (a ^^ (x && y) ^^ (b ^^ (x && z)))
      by decide) _ _ _ _ _

theorem basis (w : Nat → Bool) (n i : Nat) :
    dot w n (1 <<< i) = if i < n then w i else false := by
  induction n with
  | zero => simp [dot]
  | succ n ih =>
    rw [dot,ih,Nat.one_shiftLeft,Nat.testBit_two_pow]
    by_cases h : i = n
    · subst i
      simp
    · have eq : i < n + 1 ↔ i < n := by omega
      simp [h,eq]

def index (n : Nat) : G := ⟨n % 15,Nat.mod_lt _ (by decide)⟩
def weight (c : Table) (n : Nat) := delta c (index (n / 15)) (index n)
def eval (c : Table) := dot (weight c) 225

theorem zero (c : Table) : eval c 0 = false := by
  have e := linear (weight c) 225 0 0
  simpa [eval] using e

theorem decode (c : Table) (x y : G) :
    eval c (1 <<< (15 * x.val + y.val)) = delta c x y := by
  have bound : 15 * x.val + y.val < 225 := by omega
  have h : index ((15 * x.val + y.val) / 15) = x := by
    apply Fin.ext
    unfold index
    simp only
    omega
  have k : index (15 * x.val + y.val) = y := by
    apply Fin.ext
    unfold index
    simp only
    omega
  unfold eval
  rw [basis,ite_eq_left bound,weight,h,k]

theorem coefficient (c : Table) (o : Turns.Order c) (x y : G) :
    eval c (coeff x y) = delta c x y := by
  unfold coeff
  cases h : B x y with
  | false => exact (zero c).trans (off _ _ h).symm
  | true =>
    rw [ite_eq_left rfl]
    rcases Nat.le_total x.val y.val with e | e
    · rw [Nat.min_eq_left e,Nat.max_eq_right e,decode]
    · rw [Nat.min_eq_right e,Nat.max_eq_left e,decode,sym o]

theorem represents (c : Turns.Table) (o : Turns.Order c) :
    ∃ f : Nat → Bool, f 0 = false ∧ (∀ u v, f (u ^^^ v) = (f u ^^ f v)) ∧
      ∀ x y a, f (Signature.row x y a) = Cross.error c a x y := by
  have add : ∀ u v, eval c (u ^^^ v) = (eval c u ^^ eval c v) := linear (weight c) 225
  refine ⟨eval c,zero c,add,?_⟩
  intro x y a
  cases h : B x y with
  | false => simp [row,h,zero,silent c a x y h]
  | true =>
    simp only [row,h,↓reduceIte,add,coefficient c o]
    exact (show ∀ p q r s t e : Bool, (e = false ↔ (p ^^ q) = (r ^^ s ^^ t)) →
      (p ^^ q ^^ r ^^ s ^^ t) = e by decide) _ _ _ _ _ _ (vanishes c a x y h)

#print axioms linear
#print axioms basis
#print axioms coefficient
#print axioms represents
end Mask
