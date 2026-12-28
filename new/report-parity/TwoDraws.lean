import Attainment

/-! The distribution induced by independently drawing two states may
differ from a law chosen directly on the sites of a cover. No dynamics. -/
namespace ReportParity
open CriticalCover Finset
variable {I W : Type} [Fintype I] [DecidableEq I] [Fintype W]
variable (m : I → W → Bool) (p : W → ℝ)

/-- Keep all ordered pairs, including those with matching reports. -/
def gap (i : I) (z : W × W) : Bool := xor (m i z.1) (m i z.2)
def iid (z : W × W) := p z.1 * p z.2

omit [Fintype I] [DecidableEq I] [Fintype W] in
theorem gap_sign (s : Finset I) (x y : W) :
    sign (gap m) s (x,y) = sign m s x * sign m s y := by
  unfold sign gap
  rw [← prod_mul_distrib]
  apply prod_congr rfl
  intro i _
  cases h : m i x <;> cases k : m i y <;> norm_num

omit [Fintype I] [DecidableEq I] in
theorem iid_square (s : Finset I) :
    bias (gap m) (iid p) s = bias m p s ^ 2 := by
  unfold bias iid
  rw [Fintype.sum_prod_type, pow_two, sum_mul]
  apply sum_congr rfl
  intro x _
  rw [mul_sum]
  apply sum_congr rfl
  intro y _
  rw [gap_sign]
  ring

/-- Product measure gives all nonzero gaps the same mass precisely
when all nonconstant cube characters have the same squared mean.
Both constants are specified, so the statement needs no positivity. -/
theorem iid_flat (c : ℝ) :
    (∀ v, v ≠ blank I → reportMass (gap m) (iid p) v = c) ↔
    (∀ s : Finset I, s ≠ ∅ →
      bias m p s ^ 2 = reportMass (gap m) (iid p) (blank I) - c) := by
  let r := gap m
  let q := iid p
  let z := blank I
  let D := (2:ℝ)^Fintype.card I
  have pos : 0 < D := by unfold D; positivity
  have regroup (s : Finset I) :
      bias r q s = ∑ v, chi v s * reportMass r q v := by
    unfold reportMass
    simp_rw [mul_sum]
    rw [sum_comm]
    apply sum_congr rfl
    intro w _
    change q w * chi (col r w) s = _
    simp [mul_ite, mul_comm]
  constructor
  · intro flat s hs
    rw [← iid_square, regroup]
    rw [← sum_erase_add _ _ (mem_univ z)]
    have aux : ∑ v ∈ univ.erase z, chi v s * reportMass r q v = (-1) * c := by
      rw [← sum_nonblank s hs, sum_mul]
      exact sum_congr rfl fun v hv => congrArg (chi v s * ·) (flat v (mem_erase.mp hv).1)
    rw [aux, show chi z s = 1 by simp [z, chi, blank]]
    unfold r q z
    ring
  · intro sq v hv
    have canc : ∑ s ∈ (univ : Finset (Finset I)).erase ∅, chi v s = -1 := by
      have e : (∑ s, chi v s) = 0 :=
        cancel (fun i (_ : Unit) => v i) (fun _ => hv) ()
      rw [← sum_erase_add _ _ (mem_univ ∅), show chi v ∅ = 1 by simp [chi]] at e
      linarith
    have sub (u : I → Bool) (s : Finset I) (hs : s ≠ ∅) :
        chi u s * bias r q s = chi u s * (reportMass r q z - c) := by
      rw [show bias r q s = bias m p s ^ 2 from iid_square m p s, sq s hs]
    have inv (u : I → Bool) :
        D * reportMass r q u =
        (∑ s ∈ (univ : Finset (Finset I)).erase ∅, chi u s) *
        (reportMass r q z - c) + bias r q ∅ := by
      rw [show D * reportMass r q u = _ from (inversion r q u).symm,
        ← sum_erase_add _ _ (mem_univ ∅), sum_mul, show chi u ∅ = 1 by simp [chi], one_mul]
      exact congrArg (· + bias r q ∅) (sum_congr rfl fun s hs => sub u s (mem_erase.mp hs).1)
    have count : ∑ s ∈ (univ : Finset (Finset I)).erase ∅, chi z s = D - 1 := by
      simp only [z, chi, blank, Bool.false_eq_true, ↓reduceIte, prod_const_one,
        sum_const, nsmul_eq_mul, mul_one, card_erase_of_mem (mem_univ _), card_univ,
        Fintype.card_finset]
      rw [Nat.cast_sub (Nat.one_le_pow _ _ (by decide))]
      simp [D]
    have iv := inv v
    have iz := inv z
    rw [canc] at iv
    rw [count] at iz
    change reportMass r q v = c
    apply mul_left_cancel₀ pos.ne'
    linarith

#print axioms iid_square
#print axioms iid_flat
end ReportParity
