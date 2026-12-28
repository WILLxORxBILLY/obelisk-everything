import SixLaw
import Uniform

/-!
Condition two independent preparations of the seven translated ideals on
a nonzero XOR gap. The same conditional law is used for every parity.
-/

set_option autoImplicit false
namespace SixLaw
open CriticalCover ReportParity Finset

/-- The carrier retains the actual ordered pairs with nonzero gap. -/
abbrev Distinct := {z : Site × Site // diff z ≠ blank _}

local instance : Nonempty Distinct := ⟨⟨(A 0,B 0),(cross_pairs 0 0).1⟩⟩

def marks (i : Fin 4) (z : Distinct) := gap m i z.val
theorem covered : Covers marks := fun z => z.property

variable (p : Site → ℝ)

/-- Used as a probability law only under the explicit hypothesis C p < 1. -/
noncomputable def conditional (z : Distinct) : ℝ := iid p z.val / (1-C p)

theorem conditional_sum (f : Site × Site → ℝ) :
    (∑ z : Distinct, f z.val) = ∑ z ∈ univ.filter (fun z => diff z ≠ blank _), f z := by
  exact (Finset.sum_subtype _ (fun _ => by simp) f).symm

theorem conditional_total (hp : ∑ x, p x = 1) (hC : C p < 1) :
    ∑ z, conditional p z = 1 := by
  have total : (∑ z, iid p z) = 1 := by
    rw [Fintype.sum_prod_type]
    simp [iid, ← Finset.mul_sum,hp]
  unfold conditional
  rw [← Finset.sum_div, conditional_sum (iid p), div_eq_iff (sub_pos.mpr hC).ne',one_mul]
  rw [← total,C,mass_fibre,fibre,Finset.sum_filter,Finset.sum_filter,
    ← Finset.sum_sub_distrib]
  apply sum_congr rfl
  intro z _
  by_cases hz : diff z = blank _
  · simp [hz,iid]
  · simp [hz]

theorem conditional_nonneg (hn : ∀ x, 0 ≤ p x) (hC : C p < 1) (z : Distinct) :
    0 ≤ conditional p z :=
  div_nonneg (mul_nonneg (hn _) (hn _)) (sub_pos.mpr hC).le

theorem conditional_mass (v : Word) (hv : v ≠ blank _) :
    reportMass marks (conditional p) v = mass p v / (1-C p) := by
  let f (z : Site × Site) := if diff z = v then iid p z / (1-C p) else 0
  change (∑ z : Distinct, f z.val) = _
  rw [conditional_sum, mass_fibre, Finset.sum_div, fibre, Finset.sum_filter,
    Finset.sum_filter]
  apply sum_congr rfl
  intro z _
  by_cases hz : diff z = v
  · simp [hz,hv,f,iid]
  · simp [hz,f]

theorem conditional_uniform (h : Six p) (v : Word) (hv : v ≠ blank _) :
    reportMass marks (conditional p) v = 1/15 := by
  obtain ⟨zero,other⟩ := exact_counts p h
  rw [conditional_mass p v hv,zero,other v hv]
  norm_num

theorem threshold_four : oddThreshold (Fin 4) = 8/15 := by
  norm_num [oddThreshold]

/-- The general sharp entropy theorem reduces the simultaneous entropy
constraint to equal unconditioned masses on the fifteen nonzero gaps. -/
theorem entropy_iff_flat (hp : (∀ x, 0 ≤ p x) ∧ (∑ x, p x) = 1) (hC : C p < 1) :
    (∀ s : Finset (Fin 4), s ≠ ∅ →
      bits (8/15) ≤ bits (oddProb marks (conditional p) s)) ↔ Flat p := by
  rw [← threshold_four,entropy_iff_uniform marks (conditional p) covered
    (conditional_total p hp.2 hC) (conditional_nonneg p hp.1 hC)]
  have size : (2:ℝ)^Fintype.card (Fin 4) - 1 = 15 := by norm_num
  rw [size]
  constructor
  · intro hu
    refine ⟨1/15 * (1-C p),?_⟩
    intro v hv
    have eq := hu v hv
    rw [conditional_mass p v hv] at eq
    exact (div_eq_iff (sub_pos.mpr hC).ne').mp eq
  · rintro ⟨c,hc⟩ v hv
    rw [conditional_mass p v hv, hc v hv,div_eq_iff (sub_pos.mpr hC).ne']
    linarith [flat_mass p hp.2 c hc]

/-- Exactly the uniform law on the six outside points reaches the sharp
worst-parity entropy on nonzero ordered IID gaps. -/
theorem entropy_iff_six (hp : (∀ x, 0 ≤ p x) ∧ (∑ x, p x) = 1) :
    (C p < 1 ∧ ∀ s : Finset (Fin 4), s ≠ ∅ →
      bits (8/15) ≤ bits (oddProb marks (conditional p) s)) ↔ Six p := by
  rw [← six_iff p hp]
  exact and_congr_right (entropy_iff_flat p hp)

/-- Every nonempty gap parity has odd probability 8/15 at equality. -/
theorem six_odd (hp : (∀ x, 0 ≤ p x) ∧ (∑ x, p x) = 1) (h : Six p)
    (s : Finset (Fin 4)) (hs : s ≠ ∅) : oddProb marks (conditional p) s = 8/15 := by
  obtain ⟨hC,he⟩ := (entropy_iff_six p hp).mpr h
  rw [← threshold_four] at he ⊢
  exact (entropy_sharp marks (conditional p) covered (conditional_total p hp.2 hC)
    (conditional_nonneg p hp.1 hC) he).1 s hs

/-- Any other law with positive conditioning probability strictly misses
the threshold on at least one parity. -/
theorem below_threshold (hp : (∀ x, 0 ≤ p x) ∧ (∑ x, p x) = 1)
    (hC : C p < 1) (h : ¬ Six p) :
    ∃ s : Finset (Fin 4), s ≠ ∅ ∧ bits (oddProb marks (conditional p) s) < bits (8/15) := by
  by_contra! he
  exact h ((entropy_iff_six p hp).mp ⟨hC,fun s hs => he s (nonempty_iff_ne_empty.mpr hs)⟩)

#print axioms conditional_total
#print axioms conditional_nonneg
#print axioms conditional_mass
#print axioms conditional_uniform
#print axioms entropy_iff_flat
#print axioms entropy_iff_six
#print axioms six_odd
#print axioms below_threshold
end SixLaw
