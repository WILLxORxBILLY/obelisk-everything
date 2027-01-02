/-
Keeper.lean -- who keeps the trace? A trace is one thing, turned. Which one is only a matter of direction.
Lean 4.15.0 core only. No `sorry`, no `native_decide`.
-/
namespace Keeper

/-! ## 1. Meaning alone cannot say. Any size: for an other pair, "x turned by a" and "a turned by x" are the same meaning. -/
section Meaning
variable {V : Type} (add : V → V → V) (comm : ∀ x y, add x y = add y x) (B : V → V → Bool) (sym : ∀ x y, B x y = B y x)
def turn (a x : V) : V := if B a x = true then add x a else x
include comm sym in
theorem same_meaning (a x : V) (h : B a x = true) : turn add B a x = turn add B x a := by
  have h' : B x a = true := by rw [sym]; exact h
  simp [turn, h, h', comm x a]
include sym in
theorem silent_differ (a x : V) (h : B a x = false) (n : a ≠ x) : turn add B a x ≠ turn add B x a := by
  have h' : B x a = false := by rw [sym]; exact h
  simp only [turn, h, h', Bool.false_eq_true, if_false]; exact fun e => n e.symm
end Meaning

/-! ## 2. With signs: the trace a*x is x turned forward by a, and also a turned backward by x. Any number of pairs. -/
class Tab (R : Type) extends Add R, Mul R, Neg R, Zero R where
  one : R
  add_comm : ∀ a b : R, a + b = b + a
  add_assoc : ∀ a b c : R, a + b + c = a + (b + c)
  zero_add : ∀ a : R, 0 + a = a
  neg_add : ∀ a : R, -a + a = 0
  mul_add : ∀ a b c : R, a * (b + c) = a * b + a * c
  add_mul : ∀ a b c : R, (a + b) * c = a * c + b * c
  mul_assoc : ∀ a b c : R, a * b * c = a * (b * c)
  one_mul : ∀ a : R, one * a = a
  mul_one : ∀ a : R, a * one = a
open Tab
variable {R : Type} [Tab R]
instance : Std.Commutative (α := R) (· + ·) := ⟨add_comm⟩
instance : Std.Associative (α := R) (· + ·) := ⟨add_assoc⟩
theorem add_zero (a : R) : a + 0 = a := by rw [add_comm, zero_add]
theorem add_neg (a : R) : a + -a = 0 := by rw [add_comm, neg_add]
theorem cancel {a b c : R} (h : a + b = a + c) : b = c := by
  have : -a + (a + b) = -a + (a + c) := by rw [h]
  rwa [← add_assoc, ← add_assoc, neg_add, zero_add, zero_add] at this
theorem mul_zero (a : R) : a * 0 = 0 := by apply cancel (a := a * 0); rw [← mul_add, add_zero, add_zero]
theorem zero_mul (a : R) : 0 * a = 0 := by apply cancel (a := 0 * a); rw [← add_mul, add_zero, add_zero]
theorem mul_neg (a b : R) : a * -b = -(a * b) := by apply cancel (a := a * b); rw [← mul_add, add_neg, mul_zero, add_neg]
theorem neg_mul (a b : R) : -a * b = -(a * b) := by apply cancel (a := a * b); rw [← add_mul, add_neg, zero_mul, add_neg]
theorem neg_neg (a : R) : - -a = a := by apply cancel (a := -a); rw [add_neg, neg_add]
/-- twice the trace a*x is (1 + a) x (1 - a): x, turned by a -/
theorem target_turned (a x : R) (sq : a * a = -one) (o : x * a = -(a * x)) : (one + a) * x * (one + -a) = a * x + a * x := by
  have k : a * x * a = x := by rw [mul_assoc, o, mul_neg, ← mul_assoc, sq, neg_mul, one_mul, neg_neg]
  rw [mul_add, mul_one, mul_neg, add_mul, add_mul, one_mul, o, k]
  rw [show x + a * x + -(-(a * x) + x) = a * x + a * x from ?_]
  apply cancel (a := -(a * x) + x)
  rw [show -(a * x) + x + (x + a * x + -(-(a * x) + x)) = (x + a * x) + ((-(a * x) + x) + -(-(a * x) + x)) by ac_rfl, add_neg, add_zero,
    show -(a * x) + x + (a * x + a * x) = (-(a * x) + a * x) + (x + a * x) by ac_rfl, neg_add, zero_add]
/-- twice the same trace is (1 - x) a (1 + x): a, turned the other way by x -/
theorem actor_turned_back (a x : R) (sq : x * x = -one) (o : x * a = -(a * x)) : (one + -x) * a * (one + x) = a * x + a * x := by
  have k : x * a * x = a := by rw [o, neg_mul, mul_assoc, sq, mul_neg, mul_one, neg_neg]
  rw [mul_add, mul_one, add_mul, add_mul, one_mul, neg_mul, neg_mul, k, o, neg_neg]
  rw [show a + a * x + (a * x + -a) = (a + -a) + (a * x + a * x) by ac_rfl, add_neg, zero_add]

/-! ## 3. Only minus one. Turn x by p + q a, where a * a = s. The result is (p p + s q q) x + 2 p q (a x).
For it to be the trace alone, the first number must be 0. In whole numbers that forces s = -1 and p = q or p = -q:
one quarter turn, forward or backward. (Whole numbers cover all fractions.) -/
theorem only_minus_one (p q s : Int) (hs : s = 1 ∨ s = -1) (n : ¬ (p = 0 ∧ q = 0)) (h : p * p + s * (q * q) = 0) :
    s = -1 ∧ (p = q ∨ p = -q) := by
  have sq : ∀ a : Int, 0 ≤ a * a := fun a => by
    rcases Int.le_total 0 a with k | k
    · exact Int.mul_nonneg k k
    · exact Int.mul_nonneg_of_nonpos_of_nonpos k k
  have z : ∀ a : Int, a * a = 0 → a = 0 := fun a k => by rcases Int.mul_eq_zero.mp k with r | r <;> exact r
  have a := sq p; have b := sq q
  rcases hs with rfl | rfl
  · exact absurd ⟨z p (by omega), z q (by omega)⟩ n
  · refine ⟨rfl, ?_⟩
    have e : (p - q) * (p + q) = 0 := by
      rw [Int.sub_mul, Int.mul_add, Int.mul_add, Int.mul_comm q p]; omega
    rcases Int.mul_eq_zero.mp e with r | r
    · left; omega
    · right; omega

#print axioms same_meaning
#print axioms silent_differ
#print axioms target_turned
#print axioms actor_turned_back
#print axioms only_minus_one
end Keeper
