import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Obelisk.SharedPorts

namespace ExchangeIncidence
open Obelisk.ExteriorField Obelisk.SharedPorts
noncomputable section
abbrev P := Port ℝ

/-- The only operation queried. Opposite rescaling of representatives does
not affect output directions. Its zero on coincident anchors is never used. -/
def S (a b t : P) : P :=
  ⟨bracket t b * a.u + bracket t a * b.u,
   bracket t b * a.v + bracket t a * b.v⟩

def Distinct (u v : P) := bracket u v ≠ 0
def Match (u v : P) := bracket u v = 0

/-- Interior candidate constructed by using the exchange twice on a test
port. The second pair consists of a port and its partner under the first. -/
def J (a b p t : P) := S a b (S p (S a b p) t)

/-- The query itself uses only exchange, comparison of directions, and
existence of a further port. Arithmetic appears in its verification. -/
def Through (a b c d : P) : Prop :=
  ∃ p, Distinct a p ∧ Distinct b p ∧ Match (J a b p c) d

theorem harmonic (a b t : P) :
    bracket a t * bracket b (S a b t) + bracket a (S a b t) * bracket b t = 0 := by
  unfold S
  simp only [bracket]
  ring

theorem exchange_twice (a b t : P) :
    S a b (S a b t) = ⟨bracket a b ^ 2 * t.u, bracket a b ^ 2 * t.v⟩ := by
  simp only [S, bracket, Port.mk.injEq]
  constructor <;> ring

theorem distinct_anchors {a b p : P} (hap : Distinct a p)
    (hbp : Distinct b p) : Distinct p (S a b p) := by
  have h : bracket p (S a b p) = 2 * bracket a p * bracket b p := by
    simp only [S,bracket]
    ring
  unfold Distinct
  rw [h]
  exact mul_ne_zero (mul_ne_zero (by norm_num) hap) hbp

set_option maxHeartbeats 1600000 in
theorem evaluate (a b p c d : P) :
    bracket (J a b p c) d = -2 * (bracket b p ^ 2 * (bracket a c * bracket a d) +
      bracket a p ^ 2 * (bracket b c * bracket b d)) := by
  simp only [J,S,bracket]
  ring

theorem swaps (a b p : P) : Match (J a b p a) b ∧ Match (J a b p b) a := by
  unfold Match
  rw [evaluate,evaluate]
  simp [bracket,mul_comm]

theorem no_fixed {a b p : P} (hap : Distinct a p) (hbp : Distinct b p)
    (t : P) (ht : Distinct a t ∨ Distinct b t) : ¬ Match (J a b p t) t := by
  unfold Match
  rw [evaluate]
  have ha := sq_pos_of_ne_zero hap
  have hb := sq_pos_of_ne_zero hbp
  have h : 0 < bracket b p ^ 2 * (bracket a t * bracket a t) +
      bracket a p ^ 2 * (bracket b t * bracket b t) := by
    rcases ht with h | h
    · exact add_pos_of_pos_of_nonneg (mul_pos hb (mul_self_pos h)) (mul_nonneg ha.le (mul_self_nonneg _))
    · exact add_pos_of_nonneg_of_pos (mul_nonneg hb.le (mul_self_nonneg _)) (mul_pos ha (mul_self_pos h))
  exact mul_ne_zero (by norm_num) h.ne'

private theorem linked_product (a b c d : P) :
    Linked ⟨a,b⟩ ⟨c,d⟩ ↔ (bracket a c * bracket a d) * (bracket b c * bracket b d) < 0 := by
  unfold Linked
  have e : resultant ⟨a,b⟩ ⟨c,d⟩ = (bracket a c * bracket a d) * (bracket b c * bracket b d) := by
    simp only [resultant,form,bracket]
    ring
  rw [e]

private theorem neg_product {x y u v : ℝ} (hx : x ≠ 0) (hu : 0 < u) (hv : 0 < v)
    (h : u * x + v * y = 0) : x * y < 0 := by
  apply (mul_lt_mul_iff_right₀ hv).mp
  have he : v * (x * y) = -(u * x^2) := by linear_combination x * h
  rw [he, mul_zero]
  exact neg_neg_of_pos (mul_pos hu (sq_pos_of_ne_zero hx))

private theorem opposite_squares {x y : ℝ} (h : x*y < 0) :
    ∃ s : ℝ, s ≠ 0 ∧ s^2 * x + y = 0 := by
  have hx : x ≠ 0 := fun e => by rw [e,zero_mul] at h; exact lt_irrefl _ h
  have pos : 0 < -y/x := by
    rcases (mul_neg_iff.mp h) with ⟨h1,h2⟩ | ⟨h1,h2⟩
    · exact div_pos (neg_pos.mpr h2) h1
    · exact div_pos_of_neg_of_neg (neg_neg_of_pos h2) h1
  refine ⟨Real.sqrt (-y/x), (Real.sqrt_pos.mpr pos).ne', ?_⟩
  rw [Real.sq_sqrt pos.le,div_mul_cancel₀ _ hx, neg_add_cancel]

/-- The sign test of Obelisk's SharedPorts is definable solely by exchange.
The first pair has distinct anchors and c,d have no common port with a. -/
theorem through_iff {a b c d : P} (hab : Distinct a b)
    (hac : Distinct a c) (had : Distinct a d) :
    Through a b c d ↔ Linked ⟨a,b⟩ ⟨c,d⟩ := by
  rw [linked_product]
  constructor
  · rintro ⟨p,hap,hbp,h⟩
    unfold Match at h
    rw [evaluate] at h
    exact neg_product (mul_ne_zero hac had) (sq_pos_of_ne_zero hbp)
      (sq_pos_of_ne_zero hap) ((mul_eq_zero.mp h).resolve_left (by norm_num))
  · intro h
    obtain ⟨s,hs,he⟩ := opposite_squares h
    let p : P := ⟨s*a.u + b.u, s*a.v + b.v⟩
    have h1 : bracket a p = bracket a b := by simp only [bracket,p]; ring
    have h2 : bracket b p = -s * bracket a b := by simp only [bracket,p]; ring
    refine ⟨p, show bracket a p ≠ 0 by rw [h1]; exact hab,
      show bracket b p ≠ 0 by rw [h2]; exact mul_ne_zero (neg_ne_zero.mpr hs) hab, ?_⟩
    unfold Match
    rw [evaluate,h1,h2]
    linear_combination (-2 * bracket a b ^ 2) * he

theorem interior_iff {a b c d : P} (hab : Distinct a b) (hac : Distinct a c)
    (had : Distinct a d) :
    let E : Excitation ℝ := ⟨a,b⟩
    let F : Excitation ℝ := ⟨c,d⟩
    Through a b c d ↔ 0 < 4 * crossA E F * crossC E F - crossH E F * crossH E F := by
  exact (through_iff hab hac had).trans (cross_interior_iff _ _).symm

end
end ExchangeIncidence
#print axioms ExchangeIncidence.through_iff
#print axioms ExchangeIncidence.interior_iff

