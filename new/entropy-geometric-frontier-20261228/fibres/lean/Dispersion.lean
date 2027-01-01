import Readout

/-! For append with the equal-count normalization, p_i is the fraction of
histories ending in incoming edge i. The signed mean m_i includes transport.
The scalar inequalities make sense for any supplied positive partition. -/
namespace F43
open Finset
open scoped Classical
noncomputable section
variable {J : Type*} [Fintype J]

def pooled (p m : J → ℝ) := ∑ i, p i * m i

def gain (p m : J → ℝ) :=
  (1 - (pooled p m)^2) - ∑ i, p i * (1 - (m i)^2)

def backward (p : J → ℝ) := ∑ i, p i * (1 - p i)

def diff (p m : J → ℝ) (i j : J) := p i * p j * (m i - m j)^2
def cap (p : J → ℝ) (i j : J) := if i = j then 0 else 4 * p i * p j

theorem gain_variance (p m : J → ℝ) (hp : ∑ i, p i = 1) :
    gain p m = (∑ i, p i * m i ^ 2) - (pooled p m)^2 := by
  simp only [gain,mul_sub,mul_one,sum_sub_distrib,hp]
  ring

theorem double_gain (p m : J → ℝ) (hp : ∑ i, p i = 1) :
    ∑ i, ∑ j, diff p m i j = 2 * gain p m := by
  have exp (i j : J) :
      diff p m i j = (p i * m i^2) * p j + p i * (p j * m j^2)
        - (2 * (p i * m i)) * (p j * m j) := by unfold diff; ring
  simp_rw [exp,sum_sub_distrib,sum_add_distrib,← mul_sum,hp,mul_one]
  simp_rw [← sum_mul,hp,one_mul,← mul_sum]
  rw [gain_variance p m hp,pooled]
  ring

theorem sum_cap (p : J → ℝ) (hp : ∑ i, p i = 1) :
    ∑ i, ∑ j, cap p i j = 4 * backward p := by
  rw [backward,mul_sum]
  apply sum_congr rfl
  intro i _
  have exp (j : J) :
      cap p i j = 4 * p i * p j - (if j = i then 4 * p i * p j else 0) := by
    by_cases e : i = j <;> simp [cap,e,Ne.symm]
  simp_rw [exp]
  rw [sum_sub_distrib,← mul_sum,hp,sum_ite_eq']
  simp
  ring

omit [Fintype J] in
theorem pair_bound (p m : J → ℝ) (pos : ∀ i, 0 < p i)
    (bounded : ∀ i, -1 ≤ m i ∧ m i ≤ 1) (i j : J) :
    diff p m i j ≤ cap p i j ∧
      (diff p m i j = cap p i j ↔ (i ≠ j → (m i - m j)^2 = 4)) := by
  by_cases e : i = j
  · simp [e,cap,diff]
  have exp : cap p i j = p i * p j * 4 := by rw [cap,ite_eq_right e]; ring
  have h := mul_pos (pos i) (pos j)
  rw [exp,diff,mul_le_mul_iff_right₀ h,mul_right_inj' h.ne']
  have hi := bounded i
  have hj := bounded j
  have bd : (m i - m j)^2 ≤ 4 := by
    nlinarith [mul_nonneg (by linarith : 0 ≤ 2 - (m i - m j))
      (by linarith : 0 ≤ 2 + (m i - m j))]
  simp [bd,e]

theorem sharp_append (p m : J → ℝ) (hp : ∑ i, p i = 1)
    (pos : ∀ i, 0 < p i) (bounded : ∀ i, -1 ≤ m i ∧ m i ≤ 1) :
    gain p m ≤ 2 * backward p ∧
      (gain p m = 2 * backward p ↔ ∀ i j, i ≠ j → (m i - m j)^2 = 4) := by
  have pair (i : J) (_ : i ∈ (univ : Finset J)) (j : J) (_ : j ∈ (univ : Finset J)) :=
    (pair_bound p m pos bounded i j).1
  have row (i : J) (hi : i ∈ (univ : Finset J)) := sum_le_sum (pair i hi)
  have le := sum_le_sum row
  rw [double_gain p m hp,sum_cap p hp] at le
  refine ⟨by linarith,?_⟩
  rw [show gain p m = 2 * backward p ↔
      ∑ i, ∑ j, diff p m i j = ∑ i, ∑ j, cap p i j by
        rw [double_gain p m hp,sum_cap p hp]
        constructor <;> intro <;> linarith]
  rw [sum_eq_sum_iff_of_le row]
  constructor
  · intro h i j
    have z := (sum_eq_sum_iff_of_le (pair i (mem_univ i))).mp (h i (mem_univ i))
    exact (pair_bound p m pos bounded i j).2.mp (z j (mem_univ j))
  · intro h i _
    exact sum_congr rfl fun j _ => (pair_bound p m pos bounded i j).2.mpr (h i j)

theorem zero_append (p m : J → ℝ) (hp : ∑ i, p i = 1)
    (pos : ∀ i, 0 < p i) :
    gain p m = 0 ↔ ∀ i j, m i = m j := by
  have pair (i j : J) (_ : j ∈ (univ : Finset J)) :
      0 ≤ diff p m i j :=
    mul_nonneg (mul_pos (pos i) (pos j)).le (sq_nonneg _)
  have row (i : J) (_ : i ∈ (univ : Finset J)) := sum_nonneg (pair i)
  rw [show gain p m = 0 ↔ ∑ i, ∑ j, diff p m i j = 0 by
        rw [double_gain p m hp]; simp]
  rw [sum_eq_zero_iff_of_nonneg row]
  constructor
  · intro h i j
    have z := (sum_eq_zero_iff_of_nonneg (pair i)).mp (h i (mem_univ i))
    exact sub_eq_zero.mp (sq_eq_zero_iff.mp
      ((mul_eq_zero.mp (z j (mem_univ j))).resolve_left (mul_pos (pos i) (pos j)).ne'))
  · intro h i _
    exact sum_eq_zero fun j _ => by simp [diff,h i j]
end
end F43

#print axioms F43.gain_variance
#print axioms F43.double_gain
#print axioms F43.sum_cap
#print axioms F43.pair_bound
#print axioms F43.sharp_append
#print axioms F43.zero_append
