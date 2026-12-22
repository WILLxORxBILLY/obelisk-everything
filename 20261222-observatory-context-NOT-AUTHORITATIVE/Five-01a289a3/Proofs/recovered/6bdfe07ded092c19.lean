import Obelisk.Recovery
import Mathlib

/-! Scalar decisions on fibres. No chronology or state space is assumed. -/
namespace Otherness.Sensor
noncomputable section
variable {X Y : Type}

/-- The bound applies uniformly, using one estimate for each attainable record. -/
def Fits (R : X → Y) (f : X → ℝ) (e : ℝ) : Prop :=
  ∃ g : Set.range R → ℝ, ∀ x, |g ⟨R x,x,rfl⟩ - f x| ≤ e

/-- No global bound is needed. Even unbounded targets may be exact functions of the record. -/
theorem fits_iff (R : X → Y) (f : X → ℝ) (e : ℝ) :
    Fits R f e ↔ ∀ x y, R x = R y → |f x - f y| ≤ 2*e := by
  constructor
  · rintro ⟨g,hg⟩ x y he
    have h : (⟨R x,x,rfl⟩ : Set.range R) = ⟨R y,y,rfl⟩ := Subtype.ext he
    have u := hg x
    rw [h, abs_sub_comm] at u
    linarith [abs_sub_le (f x) (g ⟨R y,y,rfl⟩) (f y), hg y]
  · intro h
    let S (r : Y) : Set ℝ := {z | ∃ x, R x = r ∧ f x = z}
    refine ⟨fun r => sSup (S r.val) - e, ?_⟩
    intro x
    have mem : f x ∈ S (R x) := ⟨x,rfl,rfl⟩
    have upper : ∀ z ∈ S (R x), z ≤ f x + 2*e := by
      rintro z ⟨y,he,rfl⟩
      linarith [(abs_sub_le_iff.mp (h y x he)).1]
    have high := csSup_le (show (S (R x)).Nonempty from ⟨_,mem⟩) upper
    have low := le_csSup (show BddAbove (S (R x)) from ⟨_,upper⟩) mem
    change |sSup (S (R x)) - e - f x| ≤ e
    rw [abs_le]
    constructor <;> linarith

theorem exact_iff_native (R : X → Y) (f : X → ℝ) :
    Fits R f 0 ↔ ∃ g : Set.range R → ℝ, ∀ x, g ⟨R x,x,rfl⟩ = f x := by
  refine Iff.trans ?_ (Obelisk.recovery_iff_constant_on_fibres R f).symm
  rw [fits_iff]
  simp [sub_eq_zero]

def gaps (R : X → Y) (f : X → ℝ) : Set ℝ :=
  {z | ∃ x y, R x = R y ∧ |f x - f y| = z}

/-- The optimum is attained even when the largest separation is only a supremum. -/
theorem sharp_radius [Nonempty X] (R : X → Y) (f : X → ℝ) (hb : BddAbove (gaps R f)) :
    IsLeast {e | Fits R f e} (sSup (gaps R f) / 2) := by
  constructor
  · apply (fits_iff R f _).mpr
    intro x y eq
    have mem : |f x - f y| ∈ gaps R f := ⟨x,y,eq,rfl⟩
    linarith [le_csSup hb mem]
  · intro e he
    obtain ⟨x⟩ := ‹Nonempty X›
    have hn : (gaps R f).Nonempty := ⟨_,x,x,rfl,rfl⟩
    have h : sSup (gaps R f) ≤ 2*e := by
      apply csSup_le hn
      rintro v ⟨u,w,hw,rfl⟩
      exact (fits_iff R f e).mp he u w hw
    linarith

/-- Finite transcripts. One may include independent random seeds in the transcript. -/
theorem two_law_lower_bound {ι : Type} [Fintype ι] (p q g : ι → ℝ) (a b : ℝ)
    (hp : ∀ i, 0 ≤ p i) (hq : ∀ i, 0 ≤ q i) (pa : ∑ i, p i = 1) (qa : ∑ i, q i = 1) :
    |a-b|/2 * (1 - (∑ i, |p i - q i|)/2) ≤
      max (∑ i, p i * |g i-a|) (∑ i, q i * |g i-b|) := by
  have ident : ∀ i, 2 * min (p i) (q i) = p i + q i - |p i - q i| := by
    intro i
    rcases le_total (p i) (q i) with h|h
    · rw [min_eq_left h, abs_of_nonpos (sub_nonpos.mpr h)]
      ring
    · rw [min_eq_right h, abs_of_nonneg (sub_nonneg.mpr h)]
      ring
  have common : 1 - (∑ i, |p i - q i|)/2 = ∑ i, min (p i) (q i) := by
    have h : 2 * ∑ i, min (p i) (q i) = 2 - ∑ i, |p i - q i| := by
      rw [Finset.mul_sum]
      simp_rw [ident]
      rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, pa, qa]
      ring
    linarith
  have lower : (∑ i, min (p i) (q i)) * |a-b| ≤
      (∑ i, p i * |g i-a|) + (∑ i, q i * |g i-b|) := by
    rw [Finset.sum_mul, ← Finset.sum_add_distrib]
    apply Finset.sum_le_sum
    intro i _
    have d := abs_sub_le a (g i) b
    rw [abs_sub_comm a (g i)] at d
    apply le_trans (mul_le_mul_of_nonneg_left d (le_min (hp i) (hq i)))
    rw [mul_add]
    exact add_le_add (mul_le_mul_of_nonneg_right (min_le_left _ _) (abs_nonneg _))
      (mul_le_mul_of_nonneg_right (min_le_right _ _) (abs_nonneg _))
  rw [common]
  have h₁ := le_max_left (∑ i, p i * |g i-a|) (∑ i, q i * |g i-b|)
  have h₂ := le_max_right (∑ i, p i * |g i-a|) (∑ i, q i * |g i-b|)
  linarith

/-- A static description independent of the response parameter cannot uniformly
estimate the initial acceleration 1−λ in the admissible family. -/
theorem undetermined_acceleration {Y : Type} (record : Y) (e : ℝ) :
    ¬ Fits (fun _ : ℝ => record) (fun l => 1-l) e := by
  intro h
  have bad := (fits_iff _ _ e).mp h 0 (2*e + 1) rfl
  linarith [(abs_sub_le_iff.mp bad).1]

#print axioms fits_iff
#print axioms exact_iff_native
#print axioms sharp_radius
#print axioms two_law_lower_bound
#print axioms undetermined_acceleration

end
end Otherness.Sensor
