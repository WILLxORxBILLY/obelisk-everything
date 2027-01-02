import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Algebra.Ring.Parity
import Mathlib.Algebra.Ring.Commute
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # To go on is to do the same again. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 650)
A step that can be done at each place: s i forth, t i back. Nothing is said of places or of a net. Two different steps, done in the other order, give minus the same.
1. `back_other`   then forth and back of different steps are other as well.
2. `squares_add`  let things go by all steps, A = sum of (s i - t i). Then A A is the sum of s i s i + t i t i - 2, each step for itself: all that goes round a corner is gone, and what is left is to do the same twice. Squares add, step by step.
3. `no_odd_row`   (the Finster session) three such steps, and a row a^p b^q c^r that leads back to where it began, up to a sign: then p, q and r are all even or all odd. So if no ring has an odd number of links, all three are even, and no step is a row of the others.
4. `more_come_back`  let some rows lead back, so that the net closes up, each with the sign plus. Then at least as many rows of n double steps come back as in the open net, for each n. `fewer_ways`: so what they take away from the logarithm of the ways is at least as much. -/
open Finset
namespace SameAgain
variable {R : Type*} [Ring R]
theorem back_other {s t u : R} (st : s * t = 1) (ts : t * s = 1) (o : s * u = -(u * s)) : t * u = -(u * t) := by
  calc t * u = t * u * (s * t) := by rw [st, mul_one]
    _ = t * (u * s) * t := by simp only [mul_assoc]
    _ = t * (-(s * u)) * t := by rw [o, neg_neg]
    _ = -(t * s * u * t) := by simp only [mul_neg, neg_mul, mul_assoc]
    _ = -(u * t) := by rw [ts, one_mul]
theorem squares_add {m : ℕ} (s t : Fin m → R) (st : ∀ i, s i * t i = 1) (ts : ∀ i, t i * s i = 1) (o : ∀ i j, i ≠ j → s i * s j = -(s j * s i)) :
    (∑ i, (s i - t i)) * ∑ i, (s i - t i) = ∑ i, (s i * s i + t i * t i - 2) := by
  have a : ∀ i j, i ≠ j → (s i - t i) * (s j - t j) + (s j - t j) * (s i - t i) = 0 := fun i j h => by
    have e1 := o i j h
    have e2 : t i * s j = -(s j * t i) := back_other (st i) (ts i) e1
    have e3 : t j * s i = -(s i * t j) := back_other (st j) (ts j) (o j i h.symm)
    have e4 : t i * t j = -(t j * t i) := by
      have := back_other (u := t i) (st j) (ts j) (by rw [e2, neg_neg])
      rw [this, neg_neg]
    simp only [sub_mul, mul_sub, e1, e2, e3, e4]; abel
  have sq : ∀ i, (s i - t i) * (s i - t i) = s i * s i + t i * t i - 2 := fun i => by
    simp only [sub_mul, mul_sub, st, ts]; rw [← one_add_one_eq_two]; abel
  have key : ∀ S : Finset (Fin m), (∑ i ∈ S, (s i - t i)) * ∑ i ∈ S, (s i - t i) = ∑ i ∈ S, (s i * s i + t i * t i - 2) := fun S => by
    induction S using Finset.induction_on with
    | empty => simp
    | @insert i S h ih =>
      rw [sum_insert h, sum_insert h, add_mul, mul_add, mul_add, ih, sq]
      have z : (s i - t i) * ∑ j ∈ S, (s j - t j) + (∑ j ∈ S, (s j - t j)) * (s i - t i) = 0 := by
        rw [mul_sum, sum_mul, ← sum_add_distrib]
        exact sum_eq_zero fun j hj => a i j fun e => h (e ▸ hj)
      calc _ = s i * s i + t i * t i - 2 + ((s i - t i) * ∑ j ∈ S, (s j - t j) + (∑ j ∈ S, (s j - t j)) * (s i - t i)) + ∑ j ∈ S, (s j * s j + t j * t j - 2) := by abel
        _ = _ := by rw [z, add_zero]
  exact key univ
theorem past {a b : R} (o : b * a = -(a * b)) (q : ℕ) : b ^ q * a = (-1) ^ q * (a * b ^ q) := by
  induction q with
  | zero => simp
  | succ q ih =>
    rw [pow_succ, mul_assoc, o, mul_neg, ← mul_assoc, ih, pow_succ (-1 : R)]
    simp only [mul_assoc, neg_mul, mul_neg, one_mul, mul_one, pow_succ]
theorem no_odd_row (half : (1 : R) ≠ -1) (a b c a' b' c' : R) (ha : a * a' = 1) (hb : b * b' = 1) (hc : c * c' = 1) (ab : b * a = -(a * b)) (ac : c * a = -(a * c)) (bc : c * b = -(b * c))
    (p q r : ℕ) (e : R) (sign : e = 1 ∨ e = -1) (row : a ^ p * b ^ q * c ^ r = e) : (q + r) % 2 = 0 ∧ (p + r) % 2 = 0 ∧ (p + q) % 2 = 0 := by
  have central : ∀ x : R, e * x = x * e := fun x => by rcases sign with h | h <;> simp [h]
  have unit : e * e = 1 := by rcases sign with h | h <;> simp [h]
  have parity : ∀ n : ℕ, ∀ x x' : R, x * x' = 1 → e * x = (-1) ^ n * (x * e) → n % 2 = 0 := fun n x x' hx h => by
    by_contra odd
    have : Odd n := Nat.odd_iff.2 (by omega)
    rw [this.neg_one_pow, central, neg_one_mul] at h
    apply half
    have g := congrArg (fun y => y * e) h
    simp only [mul_assoc, unit, neg_mul, mul_one] at g
    have k := congrArg (fun y => y * x') g
    simpa [hx] using k
  have sg : ∀ n : ℕ, ∀ x : R, x * (-1) ^ n = (-1) ^ n * x := fun n x => by rcases neg_one_pow_eq_or R n with h | h <;> simp [h]
  have ba : a * b = -(b * a) := by rw [ab, neg_neg]
  have cb' : b * c = -(c * b) := by rw [bc, neg_neg]
  have ca' : a * c = -(c * a) := by rw [ac, neg_neg]
  have comm_self : ∀ x : R, ∀ n : ℕ, x ^ n * x = x * x ^ n := fun x n => by rw [← pow_succ, pow_succ']
  refine ⟨parity _ a a' ha ?_, parity _ b b' hb ?_, parity _ c c' hc ?_⟩
  · rw [← row]
    calc a ^ p * b ^ q * c ^ r * a = a ^ p * b ^ q * ((-1) ^ r * (a * c ^ r)) := by rw [mul_assoc, past ac]
      _ = (-1) ^ r * (a ^ p * (b ^ q * a) * c ^ r) := by rw [← mul_assoc, sg]; simp only [mul_assoc]
      _ = (-1) ^ r * (a ^ p * ((-1) ^ q * (a * b ^ q)) * c ^ r) := by rw [past ab]
      _ = (-1) ^ r * ((-1) ^ q * (a ^ p * a * b ^ q * c ^ r)) := by rw [← mul_assoc (a ^ p), sg q (a ^ p)]; simp only [mul_assoc]
      _ = (-1) ^ (q + r) * (a * (a ^ p * b ^ q * c ^ r)) := by rw [comm_self, pow_add, ← mul_assoc, sg q ((-1) ^ r)]; simp only [mul_assoc]
  · rw [← row]
    calc a ^ p * b ^ q * c ^ r * b = a ^ p * b ^ q * ((-1) ^ r * (b * c ^ r)) := by rw [mul_assoc, past bc]
      _ = (-1) ^ r * (a ^ p * (b ^ q * b) * c ^ r) := by rw [← mul_assoc, sg]; simp only [mul_assoc]
      _ = (-1) ^ r * ((a ^ p * b) * b ^ q * c ^ r) := by rw [comm_self]; simp only [mul_assoc]
      _ = (-1) ^ r * ((-1) ^ p * (b * a ^ p) * b ^ q * c ^ r) := by rw [past ba]
      _ = (-1) ^ (p + r) * (b * (a ^ p * b ^ q * c ^ r)) := by rw [Nat.add_comm p r, pow_add]; simp only [mul_assoc]
  · rw [← row]
    calc a ^ p * b ^ q * c ^ r * c = a ^ p * (b ^ q * c) * c ^ r := by rw [mul_assoc, comm_self]; simp only [mul_assoc]
      _ = a ^ p * ((-1) ^ q * (c * b ^ q)) * c ^ r := by rw [past cb']
      _ = (-1) ^ q * ((a ^ p * c) * b ^ q * c ^ r) := by rw [← mul_assoc (a ^ p), sg q (a ^ p)]; simp only [mul_assoc]
      _ = (-1) ^ q * ((-1) ^ p * (c * a ^ p) * b ^ q * c ^ r) := by rw [past ca']
      _ = (-1) ^ (p + q) * (c * (a ^ p * b ^ q * c ^ r)) := by rw [Nat.add_comm p q, pow_add]; simp only [mul_assoc]
theorem more_come_back {S V W : Type*} [Fintype S] [AddCommGroup V] [AddCommGroup W] [DecidableEq V] [DecidableEq W] (step : S → V) (close : V →+ W) (n : ℕ) :
    (univ.filter fun f : Fin n → S => ∑ i, step (f i) = 0).card ≤ (univ.filter fun f : Fin n → S => ∑ i, close (step (f i)) = 0).card := by
  refine card_le_card fun f hf => ?_
  rw [mem_filter] at hf ⊢
  exact ⟨hf.1, by rw [← map_sum, hf.2, map_zero]⟩
theorem fewer_ways (w w' : ℕ → ℕ) (more : ∀ n, w n ≤ w' n) {k : ℝ} (hk : 0 < k) (N : ℕ) : ∑ n ∈ range N, (w n : ℝ) / ((n + 1) * k ^ n) ≤ ∑ n ∈ range N, (w' n : ℝ) / ((n + 1) * k ^ n) :=
  sum_le_sum fun n _ => div_le_div_of_nonneg_right (by exact_mod_cast more n) (by positivity)
end SameAgain
#print axioms SameAgain.back_other
#print axioms SameAgain.squares_add
#print axioms SameAgain.no_odd_row
#print axioms SameAgain.more_come_back
#print axioms SameAgain.fewer_ways
