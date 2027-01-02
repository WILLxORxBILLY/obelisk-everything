import Mathlib.Tactic
/-! # Do two things made of one keep apart? Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 394, on an argument of the Lincoln session)
y is other to p and to q. So [y, p] and [y, q] are made of y. Do they act on each other, and if not, do they stay two?
1. `meet_or_rejoin`   by meaning. om says if two are other. If p and q are other, [y, p] and [y, q] are other: they meet. And then [y, p] is silent to q and [y, q] to p. If p and q are silent, it is the other way round. So one of the two comes up, and never both.
2. `same_meaning`     [[y, p], q] and [[y, q], p] mean the same.
3. `same_sign`        with signs, in any ring with u v = - v u for other and u v = v u for silent. If p and q are silent, [[y, p], q] and [[y, q], p] have one meaning and one sign. They are made in two ways, but no lasting reading tells them apart (step 116).
4. `meet`, `silent`, `next_act`  the same as 1, with signs. -/
namespace Branches
theorem meet_or_rejoin {M : Type*} [Add M] (om : M → M → Bool) (adds : ∀ u v w, om (u + v) w = xor (om u w) (om v w)) (adds2 : ∀ u v w, om u (v + w) = xor (om u v) (om u w)) (symm : ∀ u v, om u v = om v u) (self : ∀ u, om u u = false)
    (y p q : M) (hp : om y p = true) (hq : om y q = true) : om (y + p) (y + q) = om p q ∧ om (y + p) q = !om p q ∧ om (y + q) p = !om p q := by
  refine ⟨?_, ?_, ?_⟩
  · rw [adds, adds2, adds2, self, hq, symm p y, hp]; cases om p q <;> rfl
  · rw [adds, hq]; cases om p q <;> rfl
  · rw [adds, hp, symm q p]; cases om p q <;> rfl
theorem same_meaning {M : Type*} [AddCommSemigroup M] (y p q : M) : y + p + q = y + q + p := add_right_comm y p q
variable {R : Type*} [Ring R] (y p q : R)
theorem same_sign (s : p * q = q * p) : y * p * q = y * q * p := by rw [mul_assoc, s, mul_assoc]
theorem silent (hp : y * p = -(p * y)) (hq : y * q = -(q * y)) (s : p * q = q * p) : (y * p) * (y * q) = (y * q) * (y * p) := by
  have a : (y * p) * (y * q) = -(y * y * (p * q)) := by rw [show (y * p) * (y * q) = y * (p * y) * q by noncomm_ring, show p * y = -(y * p) by rw [hp, neg_neg]]; noncomm_ring
  have b : (y * q) * (y * p) = -(y * y * (q * p)) := by rw [show (y * q) * (y * p) = y * (q * y) * p by noncomm_ring, show q * y = -(y * q) by rw [hq, neg_neg]]; noncomm_ring
  rw [a, b, s]
theorem next_act (hq : y * q = -(q * y)) (s : p * q = q * p) : (y * p) * q = -(q * (y * p)) := by
  rw [mul_assoc, s, ← mul_assoc, hq]; noncomm_ring
theorem meet (hp : y * p = -(p * y)) (hq : y * q = -(q * y)) (o : p * q = -(q * p)) : (y * p) * (y * q) = -((y * q) * (y * p)) ∧ (y * p) * q = q * (y * p) := by
  have a : (y * p) * (y * q) = -(y * y * (p * q)) := by rw [show (y * p) * (y * q) = y * (p * y) * q by noncomm_ring, show p * y = -(y * p) by rw [hp, neg_neg]]; noncomm_ring
  have b : (y * q) * (y * p) = -(y * y * (q * p)) := by rw [show (y * q) * (y * p) = y * (q * y) * p by noncomm_ring, show q * y = -(y * q) by rw [hq, neg_neg]]; noncomm_ring
  refine ⟨by rw [a, b, o]; noncomm_ring, ?_⟩
  rw [mul_assoc, o, show y * -(q * p) = -(y * q * p) by noncomm_ring, hq]; noncomm_ring
end Branches
#print axioms Branches.meet_or_rejoin
#print axioms Branches.same_meaning
#print axioms Branches.same_sign
#print axioms Branches.silent
#print axioms Branches.next_act
#print axioms Branches.meet
