import Std

/-! Dimension packing after the operator lemma in LOCATOR.md.
L is input dimension. K counts all extra dimensions at the query. -/
namespace Locator

def total : List Nat → Nat
  | [] => 0
  | n::ns => n + total ns

theorem independent (n : Nat) (xs : List Nat) (h : ∀ x ∈ xs, n ≤ x) :
    xs.length * n ≤ total xs := by
  induction xs with
  | nil => simp [total]
  | cons x xs ih =>
    have a := h x (by simp)
    have b := ih (by intro y hy; exact h y (by simp [hy]))
    rw [List.length_cons, Nat.succ_mul, total, Nat.add_comm]
    exact Nat.add_le_add a b

theorem bound (L K n : Nat) (xs : List Nat) (pos : 0 < L)
    (cost : L + total xs ≤ K * L)
    (h : ∀ x ∈ xs, n * L ≤ x) : 1 + xs.length*n ≤ K := by
  apply Nat.le_of_mul_le_mul_right _ pos
  rw [Nat.add_mul, Nat.one_mul, Nat.mul_assoc]
  exact Nat.le_trans (Nat.add_le_add_left (independent _ xs h) _) cost

theorem bits (k b n : Nat) (need : n ≤ 2^k) (low : 2^b < n) :
    b < k := by
  apply Nat.lt_of_not_ge
  intro h
  have hk : k ≤ b := by omega
  have q := Nat.pow_le_pow_right (by decide : 0 < 2) hk
  omega

theorem real17 (k : Nat) (p : 1+17*15 ≤ 2^k) : 7 < k :=
  bits k 7 _ p (by decide)
theorem quat17 (k : Nat) (p : 1+17*31 ≤ 2^k) : 9 < k :=
  bits k 9 _ p (by decide)
theorem fullTwo (k : Nat) (p : 16^4 ≤ 2^k) : 15 < k :=
  bits k 15 _ p (by decide)
theorem sixtyThree : 2^9 < 1+63*15 ∧ 1+63*15 ≤ 2^10 ∧
    2^10 < 1+63*31 ∧ 1+63*31 ≤ 2^11 := by decide

theorem pack (q : Nat) (h : 0 < q) : 1+(q+1)*(q-1)=q*q := by
  have a : (q-1)+1=q := by omega
  have b := congrArg (fun x => q*x) a
  rw [Nat.mul_add, Nat.mul_one] at b
  rw [Nat.add_mul, Nat.one_mul]
  omega

#print axioms bound
#print axioms bits
#print axioms real17
#print axioms quat17
#print axioms fullTwo
#print axioms sixtyThree
#print axioms pack
end Locator
