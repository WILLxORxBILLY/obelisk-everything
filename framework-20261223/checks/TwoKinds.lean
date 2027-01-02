import Mathlib.Algebra.BigOperators.Group.List
import Mathlib.Algebra.Ring.Parity
import Mathlib.Tactic
/-! # Two kinds of things, odd and even. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 514)
B, C, D are steps in three directions: each two other, each with square 1 (`WhyThree`). Points are each two other as well: two of them change places with a minus.
1. `quarter_turn`  T = 1 + B C, over the root of 2, takes the step B to -C and C to B, and leaves D alone. Done four times it is -1.
2. `passes`        what is other to B and to C, as a mass is, passes it. So the turn leaves the mass alone.
3. `half_turns`    half turns about two directions change places with a minus. `no_new_names`: and no change of names by something that passes all takes that minus away.
4. `turned_once`   if one whole turn gives each point a minus, a thing of n points gets n of them.
5. `change_places` two things that are apart, of a and of b points, change places with a · b minus signs. `both_odd`: so they are other to each other just if both are odd. -/
namespace TwoKinds
variable {R : Type*} [Ring R]
theorem quarter_turn (B C D : R) (b : B * B = 1) (c : C * C = 1) (bc : C * B = -(B * C)) (bd : D * B = -(B * D)) (cd : D * C = -(C * D)) :
    (1 + B * C) * (1 - B * C) = 2 ∧ (1 + B * C) * B * (1 - B * C) = -(2 * C) ∧ (1 + B * C) * C * (1 - B * C) = 2 * B ∧ (1 + B * C) * D = D * (1 + B * C) ∧ (1 + B * C) ^ 4 = -4 := by
  have x : B * C * (B * C) = -1 := by rw [mul_assoc, ← mul_assoc C, bc, neg_mul, mul_neg, mul_assoc B C C, c, mul_one, b]
  have xb : B * C * B = -C := by rw [mul_assoc, bc, mul_neg, ← mul_assoc, b, one_mul]
  have bx : B * (B * C) = C := by rw [← mul_assoc, b, one_mul]
  have xc : B * C * C = B := by rw [mul_assoc, c, mul_one]
  have cx : C * (B * C) = -B := by rw [← mul_assoc, bc, neg_mul, mul_assoc, c, mul_one]
  have e : ∀ a : R, (1 + B * C) * a * (1 - B * C) = a + B * C * a - a * (B * C) - B * C * a * (B * C) := fun a => by noncomm_ring
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · have : (1 + B * C) * (1 - B * C) = 1 - B * C * (B * C) := by noncomm_ring
    rw [this, x]; norm_num
  · rw [e, xb, bx, neg_mul, cx]; noncomm_ring
  · rw [e, xc, cx, bx]; noncomm_ring
  · have : D * (B * C) = B * C * D := by rw [← mul_assoc, bd, neg_mul, mul_assoc, cd, mul_neg, neg_neg, mul_assoc]
    rw [add_mul, mul_add, this]; simp
  · have s : (1 + B * C) ^ 2 = 2 * (B * C) := by rw [pow_two]; have : (1 + B * C) * (1 + B * C) = 1 + 2 * (B * C) + B * C * (B * C) := by noncomm_ring
                                                 rw [this, x]; noncomm_ring
    have : (1 + B * C) ^ 4 = (1 + B * C) ^ 2 * (1 + B * C) ^ 2 := by rw [← pow_add]
    rw [this, s]
    have : 2 * (B * C) * (2 * (B * C)) = 4 * (B * C * (B * C)) := by noncomm_ring
    rw [this, x, mul_neg_one]
theorem passes (B C J : R) (bj : J * B = -(B * J)) (cj : J * C = -(C * J)) : J * (1 + B * C) = (1 + B * C) * J := by
  have : J * (B * C) = B * C * J := by rw [← mul_assoc, bj, neg_mul, mul_assoc, cj, mul_neg, neg_neg, mul_assoc]
  rw [mul_add, add_mul, this]; simp
theorem half_turns (B C D : R) (c : C * C = 1) (bc : C * B = -(B * C)) (bd : D * B = -(B * D)) (cd : D * C = -(C * D)) : (B * C) * (C * D) = -((C * D) * (B * C)) := by
  have l : (B * C) * (C * D) = B * D := by rw [mul_assoc, ← mul_assoc C, c, one_mul]
  have r : (C * D) * (B * C) = -(B * D) := by
    calc (C * D) * (B * C) = C * (D * B) * C := by noncomm_ring
      _ = -((C * B) * (D * C)) := by rw [bd]; noncomm_ring
      _ = -(B * (C * C) * D) := by rw [bc, cd]; noncomm_ring
      _ = -(B * D) := by rw [c, mul_one]
  rw [l, r, neg_neg]
theorem no_new_names (X Y p q : R) (pass_p : ∀ r, p * r = r * p) (pass_q : ∀ r, q * r = r * q) (h : X * Y = -(Y * X)) : (p * X) * (q * Y) = -((q * Y) * (p * X)) := by
  calc (p * X) * (q * Y) = p * (X * q) * Y := by noncomm_ring
    _ = p * q * (X * Y) := by rw [← pass_q X]; noncomm_ring
    _ = -(p * q * (Y * X)) := by rw [h, mul_neg]
    _ = -(q * (p * Y) * X) := by rw [pass_p q]; noncomm_ring
    _ = -((q * Y) * (p * X)) := by rw [pass_p Y]; noncomm_ring
theorem turned_once (turn : R →+* R) (l : List R) (h : ∀ x ∈ l, turn x = -x) : turn l.prod = (-1) ^ l.length * l.prod := by
  induction l with
  | nil => simp
  | cons x l ih =>
    rw [List.prod_cons, map_mul, h x (List.mem_cons_self x l), ih fun y hy => h y (List.mem_cons_of_mem x hy), List.length_cons, pow_succ]
    have : Commute ((-1 : R) ^ l.length) x := (Commute.neg_one_left x).pow_left _
    rw [neg_mul, ← mul_assoc x, ← this.eq]; noncomm_ring
theorem past_one (y : R) (l : List R) (h : ∀ x ∈ l, x * y = -(y * x)) : l.prod * y = (-1) ^ l.length * (y * l.prod) := by
  induction l with
  | nil => simp
  | cons x l ih =>
    have c : Commute ((-1 : R) ^ l.length) x := (Commute.neg_one_left x).pow_left _
    rw [List.prod_cons, mul_assoc, ih fun z hz => h z (List.mem_cons_of_mem x hz), List.length_cons, pow_succ]
    calc x * ((-1) ^ l.length * (y * l.prod)) = (x * (-1) ^ l.length) * (y * l.prod) := by noncomm_ring
      _ = (-1) ^ l.length * ((x * y) * l.prod) := by rw [← c.eq]; noncomm_ring
      _ = (-1) ^ l.length * -1 * (y * (x * l.prod)) := by rw [h x (List.mem_cons_self x l)]; noncomm_ring
theorem change_places (l k : List R) (h : ∀ x ∈ l, ∀ y ∈ k, x * y = -(y * x)) : l.prod * k.prod = (-1) ^ (l.length * k.length) * (k.prod * l.prod) := by
  induction k with
  | nil => simp
  | cons y k ih =>
    have c : Commute ((-1 : R) ^ (l.length * k.length)) y := (Commute.neg_one_left y).pow_left _
    rw [List.prod_cons, ← mul_assoc, past_one y l fun x hx => h x hx y (List.mem_cons_self y k), List.length_cons, Nat.mul_succ, pow_add]
    calc (-1) ^ l.length * (y * l.prod) * k.prod = (-1) ^ l.length * (y * (l.prod * k.prod)) := by noncomm_ring
      _ = (-1) ^ l.length * ((y * (-1) ^ (l.length * k.length)) * (k.prod * l.prod)) := by rw [ih fun x hx z hz => h x hx z (List.mem_cons_of_mem y hz)]; noncomm_ring
      _ = ((-1) ^ l.length * (-1) ^ (l.length * k.length)) * (y * k.prod * l.prod) := by rw [← c.eq]; noncomm_ring
      _ = (-1) ^ (l.length * k.length) * (-1) ^ l.length * (y * k.prod * l.prod) := by rw [← pow_add, ← pow_add, add_comm]
theorem both_odd (a b : ℕ) : (-1 : ℤ) ^ (a * b) = -1 ↔ Odd a ∧ Odd b := by
  rw [← Nat.odd_mul]
  constructor
  · intro h; by_contra n; rw [Nat.not_odd_iff_even] at n; rw [n.neg_one_pow] at h; norm_num at h
  · exact Odd.neg_one_pow
end TwoKinds
#print axioms TwoKinds.quarter_turn
#print axioms TwoKinds.passes
#print axioms TwoKinds.half_turns
#print axioms TwoKinds.no_new_names
#print axioms TwoKinds.turned_once
#print axioms TwoKinds.change_places
#print axioms TwoKinds.both_odd
