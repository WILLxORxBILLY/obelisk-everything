import Mathlib
/-! A table of the ways: `a i j`, silent to itself (0 on the diagonal). To turn way `i` round changes the sign of row and column `i`.
What does not change is the size of each entry and one sign for each ring of three. If these single out nothing, the table is that of one time. -/
open Finset
namespace NoArrow
variable {ι : Type*} [DecidableEq ι]

omit [DecidableEq ι] in
/-- turning ways round changes no ring of three -/
theorem ring_fact (a : ι → ι → ℝ) (e : ι → ℝ) (he : ∀ i, e i * e i = 1) (i j k : ι) :
    (e i * e j * a i j) * (e j * e k * a j k) * (e k * e i * a k i) = a i j * a j k * a k i := by
  calc _ = (e i * e i) * (e j * e j) * (e k * e k) * (a i j * a j k * a k i) := by ring
    _ = _ := by rw [he, he, he]; ring

/-- **All links of one size and all rings of three alike: after turning some ways round, all entries are one number `c`.** -/
theorem one_number (a : ι → ι → ℝ) (sy : ∀ i j, a i j = a j i) (s t : ℝ) (hs : s ≠ 0) (size : ∀ i j, i ≠ j → a i j ^ 2 = s ^ 2) (o : ι)
    (ring3 : ∀ i j, i ≠ o → j ≠ o → i ≠ j → a o i * a i j * a j o = t) (two : ∃ i j, i ≠ o ∧ j ≠ o ∧ i ≠ j) :
    ∃ (c : ℝ) (e : ι → ℝ), c ≠ 0 ∧ (∀ i, e i * e i = 1) ∧ ∀ i j, i ≠ j → a i j = c * (e i * e j) := by
  have s2 : s ^ 2 ≠ 0 := pow_ne_zero 2 hs
  have nz : ∀ i j, i ≠ j → a i j ≠ 0 := fun i j h h0 => s2 (by rw [← size i j h, h0]; ring)
  obtain ⟨p, r, hp, hr, hpr⟩ := two
  have ht : t ^ 2 = s ^ 2 * s ^ 2 * s ^ 2 := by
    rw [← ring3 p r hp hr hpr, mul_pow, mul_pow, size o p hp.symm, size p r hpr, size r o hr]
  have t0 : t ≠ 0 := by rintro rfl; exact (mul_ne_zero (mul_ne_zero s2 s2) s2) (by rw [← ht]; ring)
  set c := t / s ^ 2 with hc
  have c0 : c ≠ 0 := div_ne_zero t0 s2
  have cc : c * c = s ^ 2 := by rw [hc, div_mul_div_comm, ← sq t, ht]; field_simp
  refine ⟨c, fun i => if i = o then 1 else a o i / c, c0, fun i => ?_, fun i j h => ?_⟩
  · by_cases hi : i = o
    · simp [hi]
    · simp only [hi, if_false]; rw [div_mul_div_comm, cc, ← sq, size o i (Ne.symm hi), div_self s2]
  · by_cases hi : i = o
    · subst hi; simp only [if_true, if_neg h.symm, one_mul]; field_simp
    · by_cases hj : j = o
      · subst hj; simp only [if_true, if_neg hi, mul_one]; rw [sy i j]; field_simp
      · simp only [hi, hj, if_false]
        have q := ring3 i j hi hj h; rw [sy j o] at q
        have z := size i j h
        have tc : t = c * s ^ 2 := by rw [hc]; field_simp
        have m : a o i * a o j = c * a i j := by
          apply mul_right_cancel₀ (nz i j h)
          calc a o i * a o j * a i j = t := by rw [← q]; ring
            _ = c * (a i j ^ 2) := by rw [z, tc]
            _ = _ := by ring
        rw [div_mul_div_comm, m]; field_simp; ring

/-- **Then the square of a step is `c ((sum)² - (sum of squares))` in the turned ways: one of one kind, the rest of the other.** -/
theorem one_and_rest [Fintype ι] (a : ι → ι → ℝ) (c : ℝ) (e : ι → ℝ) (d : ∀ i, a i i = 0)
    (h : ∀ i j, i ≠ j → a i j = c * (e i * e j)) (x : ι → ℝ) :
    ∑ i, ∑ j, a i j * (x i * x j) = c * ((∑ i, e i * x i) ^ 2 - ∑ i, (e i * x i) ^ 2) := by
  have k : ∀ i j, a i j * (x i * x j) = c * ((e i * x i) * (e j * x j)) - if i = j then c * (e i * x i) ^ 2 else 0 := by
    intro i j; by_cases g : i = j
    · subst g; rw [d, if_pos rfl]; ring
    · rw [h i j g, if_neg g]; ring
  simp only [k, sum_sub_distrib, sum_ite_eq, mem_univ, if_true, ← mul_sum]
  rw [sq (∑ i, e i * x i), sum_mul_sum, mul_sub]; simp only [mul_sum]
end NoArrow
#print axioms NoArrow.ring_fact
#print axioms NoArrow.one_number
#print axioms NoArrow.one_and_rest
