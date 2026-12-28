import Mathlib

/-!
The finite Walsh obstruction for two ordered representations per nonzero gap.
All sums are integer sums. The trivial row and zero label are both indexed by z.
-/
namespace Perfect
open Finset
set_option maxHeartbeats 4000000

variable {X : Type} [Fintype X] [DecidableEq X]

structure Table (z : X) (gap : X → X → X) (χ : X → X → ℤ) : Prop where
  trivialRow : ∀ x, χ z x = 1
  atZero : ∀ r, χ r z = 1
  character : ∀ r x y, χ r (gap x y) = χ r x * χ r y
  row : ∀ r, r ≠ z → (∑ x, χ r x) = 0
  columns : ∀ x y, x ≠ y → (∑ r, χ r x * χ r y) = 0

def TwoPerGap (z : X) (gap : X → X → X) (D : Finset X) : Prop :=
  ∀ t, (∑ x ∈ D, ∑ y ∈ D, if gap x y = t then (1 : ℤ) else 0) =
    if t = z then (D.card : ℤ) else 2

variable {z : X} {gap : X → X → X} {χ : X → X → ℤ} {D : Finset X}

theorem weighted (h : TwoPerGap z gap D) (w : X → ℤ) :
    (∑ x ∈ D, ∑ y ∈ D, w (gap x y)) =
      (D.card : ℤ) * w z + 2 * ((∑ t, w t) - w z) := by
  have slice (x y : X) : w (gap x y) =
      ∑ t, (if gap x y = t then (1 : ℤ) else 0) * w t := by
    simp [ite_mul]
  simp_rw [slice]
  calc
    _ = ∑ t, (∑ x ∈ D, ∑ y ∈ D, if gap x y = t then (1 : ℤ) else 0) * w t := by
      simp_rw [sum_mul]
      rw [sum_comm (s := univ) (t := D)]
      apply sum_congr rfl
      intro x _
      rw [sum_comm]
    _ = _ := by
      unfold TwoPerGap at h
      simp_rw [h]
      rw [← sum_erase_add _ _ (mem_univ z), ← sum_erase_eq_sub (mem_univ z)]
      rw [mul_sum,add_comm]
      simp only
      congr 1
      apply sum_congr rfl
      intro t ht
      rw [ite_eq_right (mem_erase.mp ht).1]

theorem count (h : TwoPerGap z gap D) :
    (D.card : ℤ)^2 = D.card + 2 * ((Fintype.card X : ℤ) - 1) := by
  simpa [pow_two] using weighted h (fun _ => 1)

def S (D : Finset X) (χ : X → X → ℤ) (r : X) : ℤ := ∑ x ∈ D, χ r x

theorem spectrum (A : Table z gap χ) (h : TwoPerGap z gap D) (r : X) (hr : r ≠ z) :
    S D χ r ^ 2 = (D.card : ℤ) - 2 := by
  have e := weighted h (χ r)
  simp_rw [A.character] at e
  rw [A.row r hr, A.atZero] at e
  unfold S
  rw [pow_two, sum_mul]
  simp_rw [mul_sum]
  exact e.trans (by ring)

theorem missing_inversion (A : Table z gap χ) (a : X) (ha : a ∉ D) :
    (∑ r ∈ univ.erase z, S D χ r * χ r a) = -(D.card : ℤ) := by
  have e : (∑ r, S D χ r * χ r a) = 0 := by
    unfold S
    simp_rw [sum_mul]
    rw [sum_comm]
    exact sum_eq_zero fun x hx => A.columns x a (fun h => ha (h ▸ hx))
  have hz : S D χ z = D.card := by simp [S, A.trivialRow]
  rw [sum_erase_eq_sub (mem_univ z), e, hz, A.trivialRow]
  ring

theorem divides (A : Table z gap χ) (h : TwoPerGap z gap D)
    (a : X) (ha : a ∉ D) (r : X) (hr : r ≠ z) : S D χ r ∣ (2 : ℤ) := by
  have dvd : S D χ r ∣ ∑ t ∈ univ.erase z, S D χ t * χ t a := by
    apply dvd_sum
    intro t ht
    have eq := (spectrum A h t (mem_erase.mp ht).1).trans (spectrum A h r hr).symm
    apply dvd_mul_of_dvd_left
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp eq with e | e
    · rw [e]
    · rw [e]; simp
  rw [missing_inversion A a ha, dvd_neg] at dvd
  have e : S D χ r ∣ (D.card : ℤ) - 2 := by
    rw [← spectrum A h r hr,pow_two]
    exact dvd_mul_right _ _
  simpa using dvd_sub dvd e

theorem sizes (A : Table z gap χ) (h : TwoPerGap z gap D) (hk : 2 < D.card) :
    D.card = 3 ∨ D.card = 6 := by
  have less : D.card < Fintype.card X := by
    have k : (3 : ℤ) ≤ D.card := by omega
    have e := count h
    have l : (D.card : ℤ) < Fintype.card X := by nlinarith
    exact_mod_cast l
  obtain ⟨a,_,ha⟩ := exists_mem_notMem_of_card_lt_card
    (show D.card < (univ : Finset X).card by simpa using less)
  obtain ⟨x,hx⟩ := card_pos.mp (show 0 < D.card by omega)
  have r0 : ∃ r, r ≠ z := by
    by_cases hz : x = z
    · exact ⟨a,fun e => ha ((hz.trans e.symm) ▸ hx)⟩
    · exact ⟨x,hz⟩
  obtain ⟨r,hr⟩ := r0
  have d : (S D χ r).natAbs ∣ 2 := Int.natAbs_dvd_natAbs.mpr (divides A h a ha r hr)
  have e := spectrum A h r hr
  have s : S D χ r = 1 ∨ S D χ r = -1 ∨ S D χ r = 2 ∨ S D χ r = -2 := by
    rcases (Nat.dvd_prime Nat.prime_two).mp d with l | l <;> omega
  rcases s with p | p | p | p <;> rw [p] at e <;> norm_num at e <;> omega

theorem classify (A : Table z gap χ) (h : TwoPerGap z gap D) {d : ℕ}
    (dim : Fintype.card X = 2^d) (hd : 0 < d) :
    (D.card = 2 ∧ d = 1) ∨ (D.card = 3 ∧ d = 2) ∨ (D.card = 6 ∧ d = 4) := by
  have e := count h
  have n : 2 ≤ Fintype.card X := by rw [dim]; exact Nat.pow_le_pow_right (by decide : 0 < 2) hd
  have hk : D.card = 2 ∨ 2 < D.card := by
    by_contra! h'
    have : D.card = 0 ∨ D.card = 1 := by omega
    rcases this with k | k <;> rw [k] at e <;> norm_num at e <;> omega
  have dim_eq (j : ℕ) (l : Fintype.card X = 2^j) : d = j :=
    Nat.pow_right_injective (by decide : 2 ≤ 2) (dim.symm.trans l)
  rcases hk with k | k
  · exact Or.inl ⟨k,dim_eq 1 (by rw [k] at e; norm_num at e ⊢; omega)⟩
  rcases sizes A h k with q | q
  · exact Or.inr (Or.inl ⟨q,dim_eq 2 (by rw [q] at e; norm_num at e ⊢; omega)⟩)
  · exact Or.inr (Or.inr ⟨q,dim_eq 4 (by rw [q] at e; norm_num at e ⊢; omega)⟩)
end Perfect
#print axioms Perfect.weighted
#print axioms Perfect.count
#print axioms Perfect.spectrum
#print axioms Perfect.missing_inversion
#print axioms Perfect.divides
#print axioms Perfect.sizes
#print axioms Perfect.classify
