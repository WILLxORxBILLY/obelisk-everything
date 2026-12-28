import Crossing

/-! One turn followed by one elementary sign comparison suffices.
    F8 and F18 in the signed convention, with a separating probe bank.
    Availability of all actors on the same sign space is a hypothesis. -/
set_option autoImplicit false
namespace OneTurn
open Finset
variable {V : Type} [AddCommGroup V]

structure Pairing (V : Type) [AddCommGroup V] where
  chi : V → V → ℤ
  sign : ∀ u v, chi u v = 1 ∨ chi u v = -1
  self : ∀ u, chi u u = 1
  symm : ∀ u v, chi u v = chi v u
  mul : ∀ u v x, chi (u+v) x = chi u x * chi v x
  twice : ∀ u : V, u+u = 0
  elementary : V → Prop
  separates : ∀ y, y ≠ 0 → ∃ e, elementary e ∧ chi e y = -1

namespace Pairing
variable (P : Pairing V)

def turn (a x : V) := if P.chi a x = -1 then x+a else x

theorem zero (x : V) : P.chi 0 x = 1 := by
  rw [← P.twice x, P.mul, P.self, one_mul]

theorem expose (y : V) (hy : y ≠ 0) :
    ∃ e a, P.elementary e ∧ ∀ x, P.chi e (P.turn a x) = P.chi y x := by
  obtain ⟨e,he,h⟩ := P.separates y hy
  have ha : P.chi e (y+e) = -1 := by
    rw [P.symm, P.mul, P.self, mul_one, P.symm, h]
  refine ⟨e,y+e,he,?_⟩
  intro x
  have aux : P.chi e (x+(y+e)) = P.chi e x * (-1) := by
    rw [P.symm e, P.mul, P.symm x, P.symm (y+e), ha]
  unfold turn
  rw [P.mul]
  rcases P.sign y x with b|b <;> rcases P.sign e x with c|c <;>
    norm_num [b,c,aux]

variable [Fintype V]

theorem cancel (z : V) (hz : z ≠ 0) : ∑ a, P.chi a z = 0 := by
  obtain ⟨b,_,hb⟩ := P.separates z hz
  have h : (∑ a, P.chi a z) = ∑ a, -P.chi a z := by
    apply Fintype.sum_equiv (Equiv.addRight b)
    intro a
    change P.chi a z = -P.chi (a+b) z
    rw [P.mul,hb]
    ring
  rw [sum_neg_distrib] at h
  omega

/-- Any nonempty fibre invisible to every one-turn elementary probe is full. -/
theorem noRecord (s : Finset V) (hs : s.Nonempty)
    (hidden : ∀ e a, P.elementary e → ∑ x ∈ s, P.chi e (P.turn a x) = 0) :
    s = univ := by
  classical
  obtain ⟨b,hb⟩ := hs
  have h (a : V) (ha : a ≠ 0) : ∑ x ∈ s, P.chi a x = 0 := by
    obtain ⟨e,w,he,hm⟩ := P.expose a ha
    simp_rw [← hm]
    exact hidden e w he
  have l : (∑ a, P.chi a b * ∑ x ∈ s, P.chi a x) = s.card := by
    rw [sum_eq_single_of_mem 0 (mem_univ 0)]
    · simp [P.zero]
    · intro a _ ha
      rw [h a ha,mul_zero]
  have r : (∑ x ∈ s, ∑ a, P.chi a b * P.chi a x) = (univ : Finset V).card := by
    rw [sum_eq_single_of_mem b hb]
    · have sq (a : V) : P.chi a b * P.chi a b = 1 := by
        rcases P.sign a b with k|k <;> rw [k] <;> decide
      simp [sq]
    · intro x _ ne
      have diff : b+x ≠ 0 := by
        intro eq
        apply ne
        exact add_left_cancel (a:=b) (eq.trans (P.twice b).symm)
      have prod (a : V) : P.chi a b * P.chi a x = P.chi a (b+x) := by
        rw [P.symm a b,P.symm a x,← P.mul,P.symm]
      simp_rw [prod]
      exact P.cancel (b+x) diff
  simp_rw [mul_sum] at l
  rw [sum_comm, r] at l
  exact eq_of_subset_of_card_le (subset_univ _) (by omega)

#print axioms expose
#print axioms cancel
#print axioms noRecord
end Pairing
end OneTurn
