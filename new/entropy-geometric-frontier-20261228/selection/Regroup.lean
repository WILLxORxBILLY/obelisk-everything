import ReturnRead
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Positivity

/-! Compare two preparations of the December return using the same number
of fresh occurrences. The agreement probabilities and conditional law
are for independent draws, with replacement, from a finite population.
The weights need not be normalized. -/
set_option autoImplicit false
noncomputable section
namespace Regroup
open Finset ReturnRead
variable {ι : Type*} [Fintype ι]

def mass (p : ι → ℝ) (n : ℕ) := ∑ i, p i ^ n
def law (p : ι → ℝ) (n : ℕ) (i : ι) := p i ^ n / mass p n
def support (p m : ι → ℝ) (b : ℝ) := ∀ i, m i ^ 2 ≠ 1 → p i = b
def signal (m : ι → ℝ) := ∑ i, (1 - m i ^ 2)

/-- Two independent agreement blocks of lengths j and k.
For the sampling interpretation both lengths are at least two.
Keep the first two signs in each block. -/
def gate (p m : ι → ℝ) (j k : ℕ) :=
  ∑ i, ∑ l, law p j i * law p k l * pair test (m i) (m l)

variable {p m : ι → ℝ} {b : ℝ}

theorem mass_pos [Nonempty ι] (hp : ∀ i, 0 < p i) (n : ℕ) :
    0 < mass p n :=
  sum_pos (fun i _ => pow_pos (hp i) _) univ_nonempty

theorem law_sum [Nonempty ι] (hp : ∀ i, 0 < p i) (n : ℕ) :
    ∑ i, law p n i = 1 := by
  unfold law
  simp only [div_eq_mul_inv, ← sum_mul]
  exact mul_inv_cancel₀ (mass_pos hp n).ne'

theorem free (h : ∀ i, m i ^ 2 ≤ 1) (i : ι) (hi : m i ^ 2 < 1) : 0 < signal m :=
  sum_pos' (fun j _ => sub_nonneg.mpr (h j)) ⟨i,mem_univ i,sub_pos.mpr hi⟩

theorem loc (hs : support p m b) (n : ℕ) (i : ι) :
    law p n i * (1-m i^2) = (b^n/mass p n) * (1-m i^2) := by
  by_cases h : m i ^ 2 = 1
  · simp [h]
  · simp only [law,hs i h]

theorem product_gate (hs : support p m b) (j k : ℕ) :
    gate p m j k = signal m ^ 2 * b^(j+k) / (4 * (mass p j * mass p k)) := by
  calc
    _ = ∑ i, ∑ l, ((b^j/mass p j)*(b^k/mass p k)/4) *
        ((1-m i^2)*(1-m l^2)) := by
      apply sum_congr rfl
      intro i _
      apply sum_congr rfl
      intro l _
      rw [(laws ..).1]
      calc
        _ = (law p j i * (1-m i^2)) * (law p k l * (1-m l^2))/4 := by ring
        _ = _ := by rw [loc hs,loc hs]; ring
    _ = _ := by
      simp only [← mul_sum,← sum_mul,signal,pow_add,div_eq_mul_inv,mul_inv_rev]
      ring

/-- Cauchy slack at adjacent agreement lengths. -/
theorem gap (p : ι → ℝ) (n : ℕ) :
    (∑ i, ∑ j, p i ^ n * p j ^ n * (p i - p j)^2) =
      2*(mass p n * mass p (n+2) - mass p (n+1)^2) := by
  calc
    _ = ∑ i, ∑ j, (p i ^ (n+2) * p j ^ n + p i ^ n * p j ^ (n+2) -
          2 * (p i ^ (n+1) * p j ^ (n+1))) := by
      apply sum_congr rfl
      intro i _
      apply sum_congr rfl
      intro j _
      simp only [pow_add]
      ring
    _ = _ := by
      simp only [sum_sub_distrib,sum_add_distrib,← mul_sum,← sum_mul,mass]
      ring

theorem slack (hp : ∀ i, 0 < p i) (n : ℕ) :
    mass p (n+1)^2 ≤ mass p n * mass p (n+2) ∧
    (mass p (n+1)^2 = mass p n * mass p (n+2) ↔ ∀ i j, p i = p j) := by
  have h (i j : ι) : 0 ≤ p i ^ n * p j ^ n * (p i - p j)^2 :=
    mul_nonneg (mul_pos (pow_pos (hp i) _) (pow_pos (hp j) _)).le (sq_nonneg _)
  have g := gap p n
  have r (i : ι) : 0 ≤ ∑ j, p i ^ n * p j ^ n * (p i - p j)^2 :=
    sum_nonneg (fun j _ => h i j)
  have z := sum_nonneg (s:=univ) (fun i _ => r i)
  refine ⟨by linarith, ?_⟩
  constructor
  · intro he i j
    rw [he,sub_self,mul_zero] at g
    have row := (sum_eq_zero_iff_of_nonneg (fun i _ => r i)).mp g i (mem_univ i)
    have e := (sum_eq_zero_iff_of_nonneg (fun j _ => h i j)).mp row j (mem_univ j)
    have u := (mul_eq_zero.mp e).resolve_left
      (mul_pos (pow_pos (hp i) _) (pow_pos (hp j) _)).ne'
    nlinarith
  · intro he
    have zero : (∑ i, ∑ j, p i ^ n * p j ^ n * (p i - p j)^2) = 0 := by
      apply sum_eq_zero
      intro i _
      apply sum_eq_zero
      intro j _
      rw [he i j, sub_self]
      ring
    linarith

theorem regroup [Nonempty ι] (hp : ∀ i, 0 < p i) (hb : 0 < b)
    (hf : 0 < signal m) (hs : support p m b) (n : ℕ) :
    gate p m n (n+2) ≤ gate p m (n+1) (n+1) ∧
    (gate p m n (n+2) = gate p m (n+1) (n+1) ↔ ∀ i j, p i = p j) := by
  rw [product_gate hs,product_gate hs, show n+1+(n+1)=n+(n+2) by omega]
  have hd0 := mul_pos (show 0 < (4:ℝ) by norm_num)
    (mul_pos (mass_pos hp n) (mass_pos hp (n+2)))
  have hd1 := mul_pos (show 0 < (4:ℝ) by norm_num)
    (mul_pos (mass_pos hp (n+1)) (mass_pos hp (n+1)))
  have hz := mul_pos (pow_pos hf 2) (pow_pos hb (n+(n+2)))
  have h := slack hp n
  rw [sq (mass p (n+1))] at h
  rw [div_le_div_iff₀ hd0 hd1,div_eq_div_iff hd0.ne' hd1.ne']
  refine ⟨mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left h.1 (by norm_num)) hz.le, ?_⟩
  rw [mul_right_inj' hz.ne',mul_right_inj' (show (4:ℝ) ≠ 0 by norm_num)]
  exact h.2

theorem exchange {u v : ℝ} (hu : 0 < u) (hv : 0 < v) :
    u * v^2 = v * u^2 ↔ u = v := by
  constructor
  · intro h
    apply mul_left_cancel₀ (mul_pos hu hv).ne'
    linarith
  · intro h
    rw [h]

#print axioms mass_pos
#print axioms law_sum
#print axioms free
#print axioms loc
#print axioms product_gate
#print axioms gap
#print axioms slack
#print axioms regroup
#print axioms exchange
end Regroup
