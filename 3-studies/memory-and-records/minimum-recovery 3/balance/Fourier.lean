import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Spread

/-! Exact integer sign arithmetic. No origin, translation or operation on
the index set is supplied. A positive edge is encoded by the sign -1. -/
set_option autoImplicit false
namespace Parity
open Finset
variable {W : Type} [Fintype W]

def sign (b : Bool) : ℤ := if b then -1 else 1

structure Table (W : Type) [Fintype W] where
  D : W → W → Bool
  sym : ∀ a b, D a b = D b a
  diag : ∀ a, D a a = false
  orth : ∀ a b, a ≠ b → (∑ t, sign (D a t) * sign (D b t)) = 0

namespace Table
variable (B : Table W)
def h (a t : W) := sign (B.D a t)
def total (a : W) := ∑ t, B.h a t
def bias (a b c : W) := ∑ t, B.h a t * B.h b t * B.h c t
def Votes := ∀ a b, B.D a b = true → ∀ c, 0 ≤ B.bias a b c
def Closed := ∀ a b, ∃ c, Spread.Represents B.D a b c

theorem pm (a t : W) : B.h a t = 1 ∨ B.h a t = -1 := by
  unfold h sign
  cases B.D a t <;> simp

theorem flip (a b : W) : B.h a b = B.h b a := by
  unfold h
  rw [B.sym]

theorem on (a b : W) : B.h a b = -1 ↔ B.D a b = true := by
  unfold h sign
  cases B.D a b <;> simp

theorem prod_self (a t : W) : B.h a t * B.h a t = 1 := by
  rcases B.pm a t with e|e <;> simp [e]

theorem edge_ne {a b : W} (edge : B.D a b = true) : a ≠ b := by
  rintro rfl
  simp [B.diag] at edge

theorem invert (f : W → ℤ) (x : W) :
    (∑ c, (∑ t, f t * B.h c t) * B.h c x) = (Fintype.card W : ℤ) * f x := by
  classical
  simp_rw [Finset.sum_mul, mul_assoc]
  rw [Finset.sum_comm]
  simp_rw [← Finset.mul_sum]
  rw [Finset.sum_eq_single x]
  · simp [B.prod_self,mul_comm]
  · intro t _ ne
    have v : (∑ c, B.h c t * B.h c x) = 0 := by
      simp_rw [B.flip _ t,B.flip _ x]
      exact B.orth _ _ ne
    rw [v,mul_zero]
  · simp

theorem totals (t : W) :
    (∑ c, B.total c * B.h c t) = (Fintype.card W : ℤ) := by
  simpa [total] using B.invert (fun _ => 1) t

theorem expansion (a b t : W) :
    (∑ c, B.bias a b c * B.h c t) =
      (Fintype.card W : ℤ) * (B.h a t * B.h b t) :=
  B.invert (fun i => B.h a i * B.h b i) t

theorem repeated (a b : W) : B.bias a b b = B.total a := by
  simp [bias,total,mul_assoc,B.prod_self]

theorem swap (a b c : W) : B.bias a b c = B.bias b a c := by
  unfold bias
  simp_rw [mul_comm (B.h a _) (B.h b _)]

theorem turn (a b c : W) : B.bias a b c = B.bias a c b := by
  unfold bias
  simp_rw [mul_right_comm (B.h a _) (B.h b _) (B.h c _)]

theorem nonneg_total (hv : B.Votes) (a : W) : 0 ≤ B.total a := by
  by_cases ha : ∃ b, B.D a b = true
  · obtain ⟨b,hb⟩ := ha
    rw [← B.repeated a b]
    exact hv a b hb b
  · have off (t : W) : B.D a t = false := Bool.eq_false_iff.mpr (fun e => ha ⟨t,e⟩)
    simp [total,h,off,sign]

private theorem positive_sum (f : W → ℤ) (hp : 0 < ∑ t, f t) : ∃ c, 0 < f c := by
  by_contra! none
  exact (not_le.mpr hp) (Finset.sum_nonpos (fun i _ => none i))

private theorem vanish (f : W → ℤ) (nn : ∀ t, 0 ≤ f t) (zero : ∑ t, f t = 0)
    (x : W) : f x = 0 :=
  (Finset.sum_eq_zero_iff_of_nonneg (fun i _ => nn i)).mp zero x (mem_univ _)

theorem weighted {a b : W} (ne : a ≠ b) :
    (∑ c, B.total c * B.bias a b c) = 0 := by
  unfold bias
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  have e (t c : W) : B.total c * (B.h a t * B.h b t * B.h c t) =
      B.h a t * B.h b t * (B.total c * B.h c t) := by ring
  simp_rw [e,← Finset.mul_sum,B.totals]
  rw [← Finset.sum_mul, show (∑ t, B.h a t * B.h b t) = 0 from B.orth a b ne, zero_mul]

theorem disjoint (hv : B.Votes) {a b : W} (edge : B.D a b = true) :
    B.total b * B.total a = 0 := by
  have q := vanish (fun c => B.total c * B.bias a b c)
    (fun c => mul_nonneg (B.nonneg_total hv c) (hv a b edge c))
    (B.weighted (B.edge_ne edge)) b
  rwa [B.repeated] at q

/-- The Silent Profile Theorem. The triple test includes repeated indices.
No row or column is designated as an origin. -/
theorem silence (hv : B.Votes) (base : W) : ∃ a, ∀ t, B.D a t = false := by
  have n : 0 < (Fintype.card W : ℤ) := by
    exact_mod_cast Fintype.card_pos_iff.mpr ⟨base⟩
  obtain ⟨a,ha⟩ := positive_sum (fun c => B.total c * B.h c base)
    (by rw [B.totals]; exact n)
  have pa : B.total a ≠ 0 := by intro e; simp [e] at ha
  have eq (c : W) : B.total c * B.h c a = B.total c := by
    rcases B.pm c a with p|p
    · rw [p,mul_one]
    · have edge := (B.on c a).mp p
      have z := (mul_eq_zero.mp (B.disjoint hv edge)).resolve_left pa
      rw [z,zero_mul]
  have mass := B.totals a
  simp_rw [eq] at mass
  refine ⟨a,fun t => ?_⟩
  have q := vanish (fun c => B.total c - B.total c * B.h c t)
    (fun c => by
      rcases B.pm c t with e|e <;> rw [e] <;> linarith [B.nonneg_total hv c])
    (by rw [Finset.sum_sub_distrib,mass,B.totals,sub_self]) a
  apply Bool.eq_false_iff.mpr
  intro e
  rw [(B.on a t).mpr e] at q
  exact pa (by linarith)

theorem exact_signs {a b c : W} :
    Spread.Represents B.D a b c ↔ ∀ t, B.h a t * B.h b t = B.h c t := by
  have bit (p q r : Bool) : r = xor p q ↔ sign p * sign q = sign r := by
    cases p <;> cases q <;> cases r <;> decide
  exact forall_congr' (fun t => bit (B.D a t) (B.D b t) (B.D c t))

theorem sum_bias {o : W} (silent : ∀ t, B.D o t = false) (a b : W) :
    (∑ c, B.bias a b c) = (Fintype.card W : ℤ) := by
  have yes (c : W) : B.h c o = 1 := by simp [h,B.sym c o,silent,sign]
  simpa only [yes,mul_one] using B.expansion a b o

/-- On a normalized table an individual difference is represented iff
none of its triple sums is negative. The representative is unique. -/
theorem row_test {o : W} (silent : ∀ t, B.D o t = false) (a b : W) :
    (∀ c, 0 ≤ B.bias a b c) ↔ ∃! c, Spread.Represents B.D a b c := by
  have n : 0 < (Fintype.card W : ℤ) := by
    exact_mod_cast Fintype.card_pos_iff.mpr ⟨o⟩
  constructor
  · intro nn
    obtain ⟨c,hc⟩ := positive_sum (B.bias a b) (by rw [B.sum_bias silent]; exact n)
    have rep : ∀ t, B.h a t * B.h b t = B.h c t := by
      intro t
      let s := B.h a t * B.h b t
      have unit : s = 1 ∨ s = -1 := by
        rcases B.pm a t with ha|ha <;> rcases B.pm b t with hb|hb <;> simp [s,ha,hb]
      have sq : s * s = 1 := by rcases unit with e|e <;> simp [e]
      have nz (k : W) : 0 ≤ B.bias a b k - B.bias a b k * B.h k t * s := by
        rcases unit with e|e <;> rcases B.pm k t with u|u <;>
          rw [e,u] <;> linarith [nn k]
      have z := vanish _ nz (by
        rw [Finset.sum_sub_distrib,← Finset.sum_mul,B.sum_bias silent,B.expansion]
        change (Fintype.card W : ℤ) - Fintype.card W * s * s = 0
        rw [mul_assoc,sq,mul_one,sub_self]) c
      change s = B.h c t
      rcases unit with e|e <;> rcases B.pm c t with u|u <;>
        rw [e,u] at z ⊢ <;> linarith
    refine ⟨c,(B.exact_signs).mpr rep,?_⟩
    intro d hd
    by_contra ne
    have eq (t : W) : B.h d t = B.h c t := ((B.exact_signs.mp hd) t).symm.trans (rep t)
    have r : (∑ t, B.h d t * B.h c t) = 0 := B.orth d c ne
    have co : (Fintype.card W : ℤ) = 0 := by simpa [eq,B.prod_self] using r
    exact (ne_of_gt n) co
  · rintro ⟨c,rep,_⟩ d
    have eq := B.exact_signs.mp rep
    unfold bias
    simp_rw [eq]
    by_cases e : c = d
    · subst d
      simp [B.prod_self]
    · exact le_of_eq (B.orth c d e).symm

theorem edges (hv : B.Votes) : Spread.EdgeClosed B.D := by
  intro a b edge
  obtain ⟨o,ho⟩ := B.silence hv a
  exact ((B.row_test ho a b).mp (hv a b edge)).exists

end Table
end Parity
#print axioms Parity.Table.silence
#print axioms Parity.Table.row_test
#print axioms Parity.Table.edges
