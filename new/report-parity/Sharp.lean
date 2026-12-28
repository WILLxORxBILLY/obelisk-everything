import ReportParity

/-!
Equality in the bias bound. This follow-up uses the same cover and common
weights as ReportParity. No choice of an optimal encoder or law is made.
All sums range over finite sets. Since the proof is linear in the weights,
unit total mass suffices even for signed weights.
-/
namespace ReportParity
open CriticalCover Finset
variable {I W : Type} [Fintype I] [DecidableEq I] [Fintype W]
variable (m : I → W → Bool) (p : W → ℝ)

/-- The sign of a Walsh character on a single word. -/
def chi (v : I → Bool) (s : Finset I) : ℝ :=
  ∏ i ∈ s, if v i then (-1 : ℝ) else 1

/-- Total mass carried by sites reporting v. -/
noncomputable def reportMass (v : I → Bool) : ℝ :=
  ∑ w, if col m w = v then p w else 0

omit [DecidableEq I] in
theorem characters (u v : I → Bool) :
    (∑ s, chi u s * chi v s) =
    if u = v then (2:ℝ)^Fintype.card I else 0 := by
  unfold chi
  simp_rw [← prod_mul_distrib]
  rw [← powerset_univ, ← prod_one_add]
  split
  · next h =>
      subst v
      have k (i : I) : 1 + (if u i then (-1:ℝ) else 1) * (if u i then (-1:ℝ) else 1) = 2 := by
        cases u i <;> norm_num
      simp only [k, Finset.prod_const, Finset.card_univ]
  · next h =>
      obtain ⟨j,hj⟩ : ∃ j, u j ≠ v j := not_forall.mp (fun he => h (funext he))
      apply prod_eq_zero (mem_univ j)
      cases hu : u j <;> cases hv : v j <;> simp_all

omit [DecidableEq I] in
theorem inversion (v : I → Bool) :
    (∑ s, chi v s * bias m p s) = (2:ℝ)^Fintype.card I * reportMass m p v := by
  unfold bias reportMass
  simp_rw [mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro w _
  change (∑ s, chi v s * (p w * chi (col m w) s)) = _
  simp_rw [mul_left_comm (chi v _) (p w)]
  rw [← mul_sum,characters]
  by_cases he : v = col m w
  · rw [ite_eq_left he,ite_eq_left he.symm,mul_comm]
  · rw [ite_eq_right he,ite_eq_right (Ne.symm he),mul_zero,mul_zero]

/-- If no nonempty parity dips below the mean, all have the same bias
and each nonzero report has the same total mass. -/
theorem sharp (h : Covers m) (hp : ∑ w, p w = 1)
    (bound : ∀ s : Finset I, s ≠ ∅ →
      -1 / ((2:ℝ)^Fintype.card I - 1) ≤ bias m p s) :
    (∀ s : Finset I, s ≠ ∅ → bias m p s = -1 / ((2:ℝ)^Fintype.card I - 1)) ∧
    (∀ v : I → Bool, v ≠ blank I → reportMass m p v = 1 / ((2:ℝ)^Fintype.card I - 1)) := by
  let B := (univ : Finset (Finset I)).erase ∅
  let N := (2:ℝ)^Fintype.card I
  have size : (B.card:ℝ) = N - 1 := by
    have hc : B.card = 2^Fintype.card I - 1 := by
      simp [B,Finset.card_erase_of_mem,Fintype.card_finset]
    rw [hc, Nat.cast_sub (Nat.one_le_pow _ _ (by decide))]
    simp [N]
  obtain ⟨s0,hs0,_⟩ := exists_bias m p h hp
  have pos : 0 < N - 1 := by
    rw [← size]
    exact Nat.cast_pos.mpr (Finset.card_pos.mpr ⟨s0,mem_erase.mpr ⟨hs0,mem_univ _⟩⟩)
  have equal : ∀ s : Finset I, s ≠ ∅ → bias m p s = -1 / (N-1) := by
    have e : (∑ _s ∈ B, -1 / (N-1)) = ∑ s ∈ B, bias m p s := by
      rw [sum_const,nsmul_eq_mul,size,show (∑ s ∈ B, bias m p s) = -1 from total m p h hp]
      field_simp
    have le : ∀ s ∈ B, -1 / (N-1) ≤ bias m p s :=
      fun s hs => bound s (mem_erase.mp hs).1
    intro s hs
    exact ((sum_eq_sum_iff_of_le le).mp e s (mem_erase.mpr ⟨hs,mem_univ _⟩)).symm
  refine ⟨equal,?_⟩
  intro v hv
  have cancel_v : (∑ s ∈ B, chi v s) = -1 := by
    have all : (∑ s, chi v s) = 0 :=
      cancel (fun i (_ : Unit) => v i) (fun _ => hv) ()
    rw [← sum_erase_add _ _ (mem_univ ∅),show chi v ∅ = 1 by simp [chi]] at all
    exact eq_neg_of_add_eq_zero_left all
  have splitSum : (∑ s ∈ B, chi v s * bias m p s) = (-1) * (-1 / (N - 1)) := by
    nth_rw 1 [← cancel_v]
    rw [sum_mul]
    exact sum_congr rfl fun s hs => congrArg (chi v s * ·) (equal s (mem_erase.mp hs).1)
  have empty : chi v ∅ * bias m p ∅ = 1 := by simp [chi,bias,sign,hp]
  have inv := inversion m p v
  rw [← sum_erase_add _ _ (mem_univ ∅),empty,splitSum] at inv
  have npos : 0 < N := by linarith
  apply mul_left_cancel₀ npos.ne'
  change N * reportMass m p v = N * (1 / (N - 1))
  rw [← show (-1) * (-1 / (N - 1)) + 1 = N * reportMass m p v from inv]
  field_simp
  ring

#print axioms characters
#print axioms inversion
#print axioms sharp
end ReportParity
