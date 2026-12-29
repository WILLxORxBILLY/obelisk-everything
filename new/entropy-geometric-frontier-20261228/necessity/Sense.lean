import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Group.Equiv.Defs
import Mathlib.Algebra.Field.Rat
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! All-size reduction of visibility under common binary translations to
    one rational test per character. Rows may be arbitrary rational reads. -/
set_option autoImplicit false
namespace Sense
open Finset
variable {A I : Type} [AddCommGroup A] [Fintype A] [Fintype I]
structure Table (A : Type) [AddCommGroup A] where
  c : A → A → ℚ
  twice : ∀ a : A, a+a = 0
  zero : ∀ k, c k 0 = 1
  mul : ∀ k x y, c k (x+y) = c k x * c k y
  symm : ∀ k x, c k x = c x k
  sep : ∀ x, x ≠ 0 → ∃ k, c k x = -1

variable (t : Table A)

def hat (f : A → ℚ) (k : A) := ∑ x, t.c k x * f x

theorem cancel (x : A) (nz : x ≠ 0) : ∑ k, t.c k x = 0 := by
  obtain ⟨u,hu⟩ := t.sep x nz
  have h := Equiv.sum_comp (Equiv.addLeft u) (fun k => t.c k x)
  have step (k : A) : t.c (Equiv.addLeft u k) x = -(t.c k x) := by
    change t.c (u+k) x = _
    rw [t.symm (u+k),t.mul,t.symm x u,hu,t.symm x k]; ring
  simp only [step, sum_neg_distrib] at h
  linarith

theorem inversion (f : A → ℚ) (a : A) :
    hat t (hat t f) a = Fintype.card A * f a := by
  classical
  unfold hat
  simp only [mul_sum]
  rw [sum_comm]
  have row (x : A) : (∑ k, t.c a k * (t.c k x * f x)) =
      if a=x then (Fintype.card A : ℚ) * f x else 0 := by
    simp_rw [← mul_assoc,t.symm a,← t.mul,← sum_mul]
    split
    · next e => subst x; simp [t.twice,t.zero]
    · next ne =>
        have nx : a+x ≠ 0 := by
          intro e
          apply ne
          calc
            a = a+(x+x) := by rw [t.twice,add_zero]
            _ = x := by rw [← add_assoc,e,zero_add]
        rw [cancel t _ nx,zero_mul]
  simp_rw [row]
  exact Fintype.sum_ite_eq a _

theorem inject (f : A → ℚ) (z : ∀ k, hat t f k = 0) (a : A) : f a = 0 := by
  have e := inversion t f a
  have h : hat t (hat t f) a = 0 := by
    change (∑ x, t.c a x * hat t f x) = 0
    simp [z]
  rw [h] at e
  have hc : (Fintype.card A : ℚ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  exact (mul_eq_zero.mp e.symm).resolve_left hc

def read (d b : I → A → ℚ) (a : A) := ∑ i, ∑ x, d i x * b i (x+a)
def row (b : I → A → ℚ) (k : A) (z : I → ℚ) := ∑ i, z i * hat t (b i) k

theorem shift (f : A → ℚ) (k x : A) :
    (∑ a, t.c k a * f (x+a)) = t.c k x * hat t f k := by
  unfold hat
  rw [← Equiv.sum_comp (Equiv.addLeft x) (fun a => t.c k a * f a),mul_sum]
  refine sum_congr rfl (fun a _ => ?_)
  change t.c k a * f (x+a) = t.c k x * (t.c k (x+a) * f (x+a))
  have one : t.c k x * t.c k x = 1 := by rw [← t.mul,t.twice,t.zero]
  rw [t.mul,← mul_assoc,← mul_assoc,one,one_mul]

theorem diagonal (d b : I → A → ℚ) (k : A) :
    hat t (read d b) k = row t b k (fun i => hat t (d i) k) := by
  unfold read row
  conv => lhs; unfold hat
  simp only [mul_sum]
  rw [sum_comm]
  refine sum_congr rfl (fun i _ => ?_)
  rw [sum_comm]
  conv => rhs; lhs; unfold hat
  rw [sum_mul]
  refine sum_congr rfl (fun x _ => ?_)
  simp_rw [mul_left_comm (t.c k _) (d i x),← mul_sum,shift]
  ring

theorem single (b : I → A → ℚ) (k a : A) (z : I → ℚ) :
    read (fun i x => z i * t.c k x) b a = t.c k a * row t b k z := by
  unfold read row
  rw [mul_sum]
  refine sum_congr rfl (fun i _ => ?_)
  simp_rw [mul_assoc,← mul_sum,add_comm _ a,shift]
  ring

variable {L J : Type}
theorem criterion (B : L → I → A → ℚ) (D : J → I → A → ℚ) :
    (∀ d, (∀ l a, read d (B l) a = 0) → ∀ j a, read d (D j) a = 0) ↔
    (∀ k z, (∀ l, row t (B l) k z = 0) → ∀ j, row t (D j) k z = 0) := by
  constructor
  · intro test k z invis j
    have h := test (fun i x => z i * t.c k x) (by
      intro l a
      rw [single,invis,mul_zero]) j 0
    rw [single,t.zero,one_mul] at h
    exact h
  · intro rows d invis j a
    apply inject t _ _ a
    intro k
    rw [diagonal]
    apply rows
    intro l
    rw [← diagonal]
    unfold hat
    simp [invis]

#print axioms cancel
#print axioms inversion
#print axioms inject
#print axioms shift
#print axioms diagonal
#print axioms single
#print axioms criterion
end Sense
