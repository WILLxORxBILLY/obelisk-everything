import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
import Mathlib.Topology.Order.IntermediateValue

/-!
The scalar two-level frontier. All variables are real. Here t is the
squared output radius and D the squared output depth. A is k²p²q² for
input radii p and q. z is the cosine between the incoming directions.
-/
namespace CountedReach

def Frontier (t D : ℝ) := 3*t*(64*t-61) ≤ 3721*(t-D)

/-- Necessity with unequal incoming radii and possibly unequal slopes. -/
theorem necessary {A a b z t D : ℝ} (hA : 0 ≤ A) (hK : A ≤ 16/3)
    (ha : 61/64 ≤ a^2) (hb : 61/64 ≤ b^2) (hab : 0 ≤ a*b)
    (hz : z ≤ 1) (ht : t = A*((a-b)^2 + 2*a*b*(1-z)))
    (hd : D = A*(1-z^2)) (cap : t ≤ 1) : Frontier t D := by
  have hab' : 61/64 ≤ a*b := by
    nlinarith [mul_nonneg (sub_nonneg.mpr ha) (sub_nonneg.mpr hb)]
  let s := (61/64)*2*A*(1-z)
  have hs : s ≤ t := by
    unfold s
    rw [ht]
    nlinarith only [mul_nonneg hA (sq_nonneg (a-b)),
      mul_nonneg (mul_nonneg hA (sub_nonneg.mpr hab')) (sub_nonneg.mpr hz)]
  have h₁ : 3721*D ≤ 3904*s - 192*s^2 := by
    unfold s
    rw [hd]
    nlinarith only [mul_nonneg (mul_nonneg hA (sub_nonneg.mpr hK)) (sq_nonneg (1-z))]
  have h₂ : 0 ≤ 3904 - 192*(t+s) := by linarith
  unfold Frontier
  nlinarith only [h₁, mul_nonneg (sub_nonneg.mpr hs) h₂]

/-- s is the common squared radius and y the common squared slope. -/
def EqualCross (s y t D : ℝ) :=
  ∃ z : ℝ, -1 ≤ z ∧ z ≤ 1 ∧
    t = (16/3)*s^2*(2*y*(1-z)) ∧ D = (16/3)*s^2*(1-z^2)

noncomputable def gap (s y t D : ℝ) :=
  (64/3)*s^2*y^2*D - (64/3)*s^2*y*t + t^2

theorem invert {s y t D : ℝ} (hs : 0 < s) (hy : 0 < y)
    (ht : 0 < t) (hd : 0 ≤ D) (h : gap s y t D = 0) : EqualCross s y t D := by
  unfold gap at h
  have hp : 0 < 32*s^2*y := by
    exact mul_pos (mul_pos (by norm_num) (pow_pos hs 2)) hy
  have hb : 3*t ≤ 2*(32*s^2*y) := by
    apply le_of_mul_le_mul_right _ ht
    nlinarith only [h, mul_nonneg (sq_nonneg (s*y)) hd]
  refine ⟨1 - 3*t/(32*s^2*y), ?_, ?_, ?_, ?_⟩
  · linarith [(div_le_iff₀ hp).mpr hb]
  · linarith [div_nonneg (show 0 ≤ 3*t by linarith) hp.le]
  · field_simp
    ring
  · field_simp
    nlinarith only [h]

/-- For every nonzero admitted output satisfying the frontier inequality,
two first-level nodes of the same capped radius suffice, including D = 0. -/
theorem inverse_two {t D : ℝ} (ht : 0 < t) (hd : 0 ≤ D) (h : Frontier t D) :
    ∃ s : ℝ, 0 < s ∧ s ≤ 1 ∧ EqualCross s (1-3*s/64) t D := by
  let f : ℝ → ℝ := fun s => gap s (1-3*s/64) t D
  have h₀ : 0 < f 0 := by
    simp [f, gap, ht]
  have h₁ : f 1 ≤ 0 := by
    unfold f gap
    unfold Frontier at h
    nlinarith
  have hf : Continuous f := by unfold f gap; fun_prop
  obtain ⟨s, ⟨lo, hi⟩, he⟩ :=
    intermediate_value_Icc' (show (0:ℝ) ≤ 1 by norm_num) hf.continuousOn
      (show (0:ℝ) ∈ Set.Icc (f 1) (f 0) from ⟨h₁, h₀.le⟩)
  have hs : 0 < s := lt_of_le_of_ne lo (by intro e; rw [← e] at he; linarith)
  exact ⟨s, hs, hi, invert hs (by linarith) ht hd he⟩

/-- Sharp equivalence for the cosine formulation with equal first-level branches.
The unequal version cannot enlarge this set by 'necessary'. -/
theorem exact_two {t D : ℝ} (ht : 0 < t) (cap : t ≤ 1) (hd : 0 ≤ D) :
    Frontier t D ↔ ∃ s : ℝ, 0 < s ∧ s ≤ 1 ∧ EqualCross s (1-3*s/64) t D := by
  refine ⟨inverse_two ht hd, ?_⟩
  rintro ⟨s, hs, hsc, z, _, hz, ht', hd'⟩
  let a := Real.sqrt (1-3*s/64)
  have a2 : a^2 = 1-3*s/64 := Real.sq_sqrt (by linarith)
  have ha : 61/64 ≤ a^2 := by linarith
  apply necessary (A := 16/3*s^2) (a := a) (b := a) (z := z)
    (by nlinarith) (by nlinarith) ha ha (mul_self_nonneg a) hz _ hd' cap
  rw [ht', sub_self, zero_pow (by decide : 2 ≠ 0), zero_add]
  rw [← a2]
  ring

theorem cone {t : ℝ} (ht : 0 < t) : Frontier t t ↔ t ≤ 61/64 := by
  unfold Frontier
  constructor
  · intro h
    apply le_of_mul_le_mul_right _ ht
    nlinarith only [h]
  · intro h
    nlinarith only [mul_nonneg ht.le (sub_nonneg.mpr h)]

theorem wall (D : ℝ) : Frontier 1 D ↔ (3/61)^2 ≤ 1-D := by
  unfold Frontier
  constructor <;> intro h <;> linarith

/-- Beyond the two-level boundary, use two level-two wall points. -/
theorem inverse_three {t D : ℝ} (ht : 0 < t) (cap : t ≤ 1)
    (hd : 0 ≤ D) (hm : D ≤ t) (h : ¬ Frontier t D) :
    ∃ y : ℝ, 1/2 ≤ y ∧ y ≤ 61/64 ∧ Frontier 1 y ∧ EqualCross 1 y t D := by
  let f : ℝ → ℝ := fun y => gap 1 y t D
  have h₀ : f (1/2) ≤ 0 := by
    unfold f gap
    nlinarith
  have h₁ : 0 ≤ f (61/64) := by
    unfold f gap
    unfold Frontier at h
    nlinarith
  have hf : Continuous f := by unfold f gap; fun_prop
  obtain ⟨y, ⟨lo, hi⟩, he⟩ :=
    intermediate_value_Icc (show (1:ℝ)/2 ≤ 61/64 by norm_num) hf.continuousOn
      (show (0:ℝ) ∈ Set.Icc (f (1/2)) (f (61/64)) from ⟨h₀, h₁⟩)
  exact ⟨y, lo, hi, by unfold Frontier; linarith, invert (by norm_num) (by linarith) ht hd he⟩

#print axioms necessary
#print axioms invert
#print axioms inverse_two
#print axioms exact_two
#print axioms cone
#print axioms wall
#print axioms inverse_three

end CountedReach
