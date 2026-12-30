import Drift
import Service

/-! One observation per attempted guest, including the finishing guest.
The names of block starts have the same law as guests. -/
set_option autoImplicit false
noncomputable section
namespace Wait
open Finset Drift
variable {I : Type*} [Fintype I] [Nonempty I] [DecidableEq I]

def step (p : I → ℝ) (i j : I) : ℝ :=
  (if i = j then 1-p i else 0) + p i * p j

omit [Nonempty I] [Fintype I] in
theorem symmetry (p : I → ℝ) (i j : I) : step p i j = step p j i := by
  by_cases h : i = j
  · rw [h]
  · simp [step,h,Ne.symm h,mul_comm]

omit [Nonempty I] in
theorem rows {p : I → ℝ} (hp : Law p) (i : I) : ∑ j, step p i j = 1 := by
  simp [step, sum_add_distrib, ← mul_sum, hp.2]

omit [Nonempty I] in
theorem invariant {p : I → ℝ} (hp : Law p) (u : ℝ) (j : I) :
    ∑ i, u * step p i j = u := by
  rw [← mul_sum, sum_congr rfl (fun i _ => symmetry p i j), rows hp, mul_one]

omit [DecidableEq I] [Nonempty I] in
theorem duration {p : I → ℝ} (hp : Law p) (e : I → ℝ) :
    ∑ i, p i * (1 / p i + e i) = Fintype.card I + ∑ i, p i * e i := by
  have m : ∀ i, p i * (1 / p i + e i) = 1 + p i * e i := by
    intro i
    rw [mul_add,mul_one_div,div_self (hp.1 i).ne']
  simp only [m,sum_add_distrib,sum_const,card_univ,nsmul_eq_mul,mul_one]

omit [DecidableEq I] in
theorem gap {p : I → ℝ} (hp : Law p) (e : I → ℝ) :
    collision p * (∑ i, p i * (1 / p i + e i)) - 1 =
    (Fintype.card I : ℝ) * (∑ i, (p i - Service.base I)^2) +
    collision p * (∑ i, p i * e i) := by
  rw [duration hp]
  have m : ∀ i, (p i - Service.base I)^2 =
      p i^2 - p i * (2 * Service.base I) + Service.base I^2 := by intro i; ring
  simp only [m,sum_add_distrib,sum_sub_distrib,← sum_mul,hp.2,sum_const,card_univ,nsmul_eq_mul]
  have pos : 0 < (Fintype.card I : ℝ) := by exact_mod_cast Fintype.card_pos
  unfold collision Service.base
  field_simp
  ring

omit [DecidableEq I] in
theorem throughput {p e : I → ℝ} (hp : Law p) (he : ∀ i, 0 ≤ e i) :
    collision p * (∑ i, p i * (1 / p i + e i)) ≤ 1 ↔
    (∀ i, p i = Service.base I) ∧ ∀ i, e i = 0 := by
  have n : 0 < (Fintype.card I : ℝ) := by exact_mod_cast Fintype.card_pos
  have c : 0 < collision p :=
    sum_pos (fun i _ => pow_pos (hp.1 i) 2) univ_nonempty
  have u := sum_nonneg (s := (univ : Finset I))
    (fun i _ => sq_nonneg (p i - Service.base I))
  have v := sum_nonneg (s := (univ : Finset I))
    (fun i _ => mul_nonneg (hp.1 i).le (he i))
  rw [← sub_nonpos,gap hp]
  constructor
  · intro h
    have a := mul_nonneg n.le u
    have b := mul_nonneg c.le v
    have z := (mul_eq_zero.mp (show (Fintype.card I : ℝ) *
      (∑ i, (p i - Service.base I)^2) = 0 by linarith)).resolve_left n.ne'
    have y := (mul_eq_zero.mp (show collision p * (∑ i, p i * e i) = 0 by linarith)).resolve_left c.ne'
    constructor
    · intro i
      have k := (sum_eq_zero_iff_of_nonneg (fun j _ =>
        sq_nonneg (p j - Service.base I))).mp z i (mem_univ i)
      nlinarith
    · intro i
      exact (mul_eq_zero.mp ((sum_eq_zero_iff_of_nonneg (fun j _ =>
        mul_nonneg (hp.1 j).le (he j))).mp y i (mem_univ i))).resolve_left (hp.1 i).ne'
  · rintro ⟨eq,z⟩
    simp [eq,z]

omit [DecidableEq I] [Nonempty I] in
theorem excess {p x : I → ℝ} (hp : Law p) (t : ℝ) :
    ∑ i, p i * (x i - t)^2 =
    ∑ i, p i * x i^2 - 2*t*(∑ i, p i * x i) + t^2 := by
  have e : ∀ i, p i * (x i - t)^2 = p i*x i^2 - (2*t)*(p i*x i) + p i*t^2 :=
    fun i => by ring
  simp only [e,sum_add_distrib,sum_sub_distrib,← mul_sum,← sum_mul,hp.2,one_mul]

#print axioms symmetry
#print axioms rows
#print axioms invariant
#print axioms duration
#print axioms gap
#print axioms throughput
#print axioms excess
end Wait
