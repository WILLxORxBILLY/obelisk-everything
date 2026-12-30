import Probe
/-! A two-step conditional redraw from the induced table. The law of the
held receiver can be unrelated to the law of an arriving name. -/
set_option autoImplicit false
noncomputable section
namespace Redraw
open Finset Service

/-- Return probability of report 1, first drawing A given K and then K given A.
The first argument is the conditional probability of A = 1. -/
def back (u a k z : ℝ) := u * (z / a) + (1-u) * ((k-z)/(1-a))
def memory (a k z : ℝ) :=
  back (z/k) a k z - back ((a-z)/(1-k)) a k z

theorem factor {a k : ℝ} (ha : 0 < a) (ua : a < 1) (hk : 0 < k) (uk : k < 1)
    (z : ℝ) :
    memory a k z = (z-a*k)^2/(a*(1-a)*k*(1-k)) := by
  unfold memory back
  have d := (sub_pos.mpr ua).ne'
  have e := (sub_pos.mpr uk).ne'
  field_simp
  ring

theorem reset {a k : ℝ} (ha : 0 < a) (ua : a < 1) (hk : 0 < k) (uk : k < 1)
    (z : ℝ) : memory a k z = 0 ↔ z-a*k = 0 := by
  rw [factor ha ua hk uk]
  have d := sub_pos.mpr ua
  have e := sub_pos.mpr uk
  have pos : 0 < a*(1-a)*k*(1-k) := by positivity
  simp [div_eq_zero_iff,pos.ne']

variable {I : Type*} [Fintype I] [Nonempty I]

def avg (r p : I → ℝ) := ∑ i, r i * p i
def seen (r p loss : I → ℝ) :=
  avg r p - ∑ i, r i * ((1-p i)*loss i)
def both (r p : I → ℝ) := ∑ i, r i * p i ^ 2

omit [Nonempty I] in
theorem identity (r p loss : I → ℝ) (sum : ∑ i, r i = 1) :
    both r p - avg r p * seen r p loss =
    ∑ i, r i * ((p i - avg r p)^2 + avg r p * ((1-p i)*loss i)) := by
  have e : ∀ i, r i * ((p i - avg r p)^2 + avg r p * ((1-p i)*loss i)) =
      r i*p i^2 - r i*p i*(2*avg r p) + r i*avg r p^2 +
      r i*((1-p i)*loss i)*avg r p := by intro i; ring
  simp only [e, sum_add_distrib, sum_sub_distrib, ← sum_mul, sum, one_mul]
  unfold both seen avg
  ring

theorem iff_zero {r p loss : I → ℝ} (hr : ∀ i, 0 < r i)
    (sum : ∑ i, r i = 1) (hp : ∀ i, 0 < p i) (lt : ∀ i, p i < 1)
    (one : ∑ i, p i = 1) (hl : ∀ i, 0 ≤ loss i) :
    both r p - avg r p * seen r p loss = 0 ↔
      (∀ i, p i = base I) ∧ ∀ i, loss i = 0 := by
  rw [identity r p loss sum]
  have ha : 0 < avg r p := sum_pos (fun i _ => mul_pos (hr i) (hp i)) univ_nonempty
  have non (i : I) := mul_nonneg ha.le (mul_nonneg (sub_nonneg.mpr (lt i).le) (hl i))
  rw [sum_eq_zero_iff_of_nonneg (fun i _ => mul_nonneg (hr i).le
    (add_nonneg (sq_nonneg _) (non i)))]
  constructor
  · intro h
    have pair (i : I) := add_eq_zero_iff_of_nonneg (sq_nonneg _) (non i)
      |>.mp ((mul_eq_zero.mp (h i (mem_univ i))).resolve_left (hr i).ne')
    have eq (i : I) : p i = avg r p := by
      have w := (pair i).1
      nlinarith
    refine ⟨fun i => ?_, fun i => ?_⟩
    · have e : ∑ _ : I, p i = ∑ _ : I, base I := by
        rw [← show ∑ j, p j = ∑ _ : I, p i from sum_congr rfl
          fun j _ => (eq j).trans (eq i).symm, one, total]
      simp only [sum_const,card_univ,nsmul_eq_mul] at e
      have pos : 0 < (Fintype.card I : ℝ) := by exact_mod_cast Fintype.card_pos
      exact mul_left_cancel₀ pos.ne' e
    · exact (mul_eq_zero.mp ((mul_eq_zero.mp (pair i).2).resolve_left ha.ne')).resolve_left
        (sub_pos.mpr (lt i)).ne'
  · rintro ⟨eq,zero⟩ i _
    have cent : avg r p = base I := by simp only [avg,eq,← sum_mul,sum,one_mul]
    simp [cent,eq,zero]

theorem vanishes {r p loss : I → ℝ} (hr : ∀ i, 0 < r i)
    (sum : ∑ i, r i = 1) (hp : ∀ i, 0 < p i) (lt : ∀ i, p i < 1)
    (one : ∑ i, p i = 1) (hl : ∀ i, 0 ≤ loss i)
    (ha : 0 < avg r p) (ua : avg r p < 1)
    (hk : 0 < seen r p loss) (uk : seen r p loss < 1) :
    memory (avg r p) (seen r p loss) (both r p) = 0 ↔
      (∀ i, p i = base I) ∧ ∀ i, loss i = 0 := by
  exact (reset ha ua hk uk _).trans (iff_zero hr sum hp lt one hl)

#print axioms factor
#print axioms reset
#print axioms identity
#print axioms iff_zero
#print axioms vanishes
end Redraw
