import Projection

/-!
# Arbitrary allocation of the fair glides

The fixed count at each address is hidden from the predictor. Conditional
on those counts, each local sum has the specified fair-walk law. Summing
coordinate losses only uses these marginals. No independence across sites
or between coordinates is needed. The lower bound requires that every
single-site placement of the maximum count be allowed.
-/

set_option autoImplicit false
noncomputable section
namespace GravityAllocation

open GravityRadius GravityProjection
variable {n d : ℕ}

def allocatedCost (x : Fin n → ℝ) (D L : ℝ) (m : Fin n → ℕ) : ℝ :=
  ∑ j, GravityWalk.loss (m j) 0 D L (x j)

def allocatedScore (x : Prediction d n) (D L : Fin d → ℝ) (m : Fin n → ℕ) : ℝ :=
  ∑ a, allocatedCost (x a) (D a) (L a) m

def spike (K : ℕ) (i j : Fin n) : ℕ := if j = i then K else 0

theorem spike_total (K : ℕ) (i : Fin n) : ∑ j, spike K i j = K := by
  simp [spike]

theorem spike_score (x : Prediction d n) (D L : Fin d → ℝ) (K : ℕ) (i : Fin n) :
    allocatedScore x D L (spike K i) = score x D L K i := by
  unfold allocatedScore score
  apply Finset.sum_congr rfl
  intro a _
  unfold allocatedCost cost
  apply Finset.sum_congr rfl
  intro j _
  by_cases h : j = i
  · simp [spike, h]
  · simp [spike, h, GravityWalk.squared_loss]

theorem constant_cost (y D L : ℝ) (m : Fin n → ℕ) :
    allocatedCost (fun _ => y) D L m =
      n*y^2 + (L^2 - 2*D^2 - 2*y*D) * (∑ j, (m j : ℝ)) +
        3*D^2 * (∑ j, (m j : ℝ)^2) := by
  have local_cost (j : Fin n) : GravityWalk.loss (m j) 0 D L y =
      y^2 + (L^2 - 2*D^2 - 2*y*D) * m j + 3*D^2 * (m j : ℝ)^2 := by
    rw [GravityWalk.squared_loss]
    ring
  simp only [allocatedCost, local_cost, Finset.sum_add_distrib,
    ← Finset.mul_sum, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]

/-- The reduction in loss for a spatially common prediction depends on
the quadratic coefficient and how far the allocation is from concentration. -/
theorem cost_gap (y D L : ℝ) (m : Fin n → ℕ) (i : Fin n) :
    cost (fun _ => y) D L (∑ j, m j) i - allocatedCost (fun _ => y) D L m =
      3*D^2 * ((∑ j, (m j : ℝ))^2 - ∑ j, (m j : ℝ)^2) := by
  rw [split_cost, expand_loss, constant_cost]
  simp only [noise, Nat.cast_sum, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
    nsmul_eq_mul]
  ring

theorem score_gap (D L : Fin d → ℝ) (K : ℕ) (m : Fin n → ℕ) (i : Fin n) :
    score (field n D K) D L (∑ j, m j) i - allocatedScore (field n D K) D L m =
      (3 * ∑ a, D a^2) * ((∑ j, (m j : ℝ))^2 - ∑ j, (m j : ℝ)^2) := by
  unfold score allocatedScore
  rw [← Finset.sum_sub_distrib, Finset.mul_sum, Finset.sum_mul]
  exact Finset.sum_congr rfl fun a _ => cost_gap (D a*K/n) (D a) (L a) m i

theorem squares (m : Fin n → ℕ) :
    (∑ j, (m j : ℝ)^2) ≤ (∑ j, (m j : ℝ))^2 := by
  rw [sq, Finset.mul_sum]
  apply Finset.sum_le_sum
  intro j hj
  have h : (m j : ℝ) ≤ ∑ l, (m l : ℝ) :=
    Finset.single_le_sum (fun _ _ => Nat.cast_nonneg _) hj
  rw [sq]
  exact mul_le_mul_of_nonneg_right h (Nat.cast_nonneg _)

theorem upper (hn : 2 ≤ n) (D L : Fin d → ℝ) (K : ℕ) (m : Fin n → ℕ)
    (hm : ∑ j, m j ≤ K) :
    allocatedScore (field n D K) D L m ≤ best n D L K := by
  let i : Fin n := ⟨0,by omega⟩
  refine le_trans ?_ (feasible hn D L hm i)
  rw [← sub_nonneg, score_gap]
  exact mul_nonneg (mul_nonneg (by norm_num) (Finset.sum_nonneg fun a _ => sq_nonneg _))
    (sub_nonneg.mpr (squares m))

/-- All upper bounds on the allocated score retain the original penalty. -/
theorem lower (hn : 2 ≤ n) (x : Prediction d n) (D L : Fin d → ℝ) (K : ℕ)
    (B : ℝ) (h : ∀ m : Fin n → ℕ, (∑ j, m j) ≤ K → allocatedScore x D L m ≤ B) :
    best n D L K + (∑ a, deviation (x a) (D a*K)) ≤ B := by
  apply penalty hn
  intro i
  rw [← spike_score]
  exact h _ (spike_total K i).le

/-- The same common field is uniquely optimal for the expanded family. -/
theorem unique_field (hn : 2 ≤ n) (x : Prediction d n) (D L : Fin d → ℝ) (K : ℕ) :
    (∀ m : Fin n → ℕ, (∑ j, m j) ≤ K → allocatedScore x D L m ≤ best n D L K) ↔
      x = field n D K := by
  constructor
  · intro h
    apply (forced hn (fun k => k ≤ K) (le_refl K) (fun _ hk => hk) x D L).mp
    intro k hk i
    rw [← spike_score]
    exact h _ ((spike_total k i).le.trans hk)
  · rintro rfl
    exact upper hn D L K

#print axioms spike_total
#print axioms spike_score
#print axioms constant_cost
#print axioms cost_gap
#print axioms score_gap
#print axioms squares
#print axioms upper
#print axioms lower
#print axioms unique_field

end GravityAllocation
