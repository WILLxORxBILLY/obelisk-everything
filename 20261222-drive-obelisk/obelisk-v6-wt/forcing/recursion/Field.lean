import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
Same-axis controls represented by nonzero projective pairs [u:v].
Multiplication is complex multiplication modulo a common real scale.
A finite candidate [1:t] squares to [1-t²:2t].  The only excluded
candidate [0:1] squares to the identity, already covered by t = 0.
-/
namespace Obelisk.Recursion

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Projective equality of the doubled pair with the target. -/
def HalfAt (u v t : K) : Prop := (1 - t^2)*v = 2*t*u

/-- Fixed by the exchange [z] ↦ [u+iv] [z]⁻¹. The guard rules out the pole. -/
def FixedAt (u v t : K) : Prop := u + v*t ≠ 0 ∧ (v - u*t)/(u + v*t) = t

/-- The doubled pair is never the zero pair. -/
theorem square_valid (t : K) : 1 - t^2 ≠ 0 ∨ 2*t ≠ 0 := by
  by_cases ht : t = 0
  · simp [ht]
  · exact Or.inr (mul_ne_zero two_ne_zero ht)

theorem fixed_iff_half {u v : K} (h : u ≠ 0 ∨ v ≠ 0) (t : K) :
    FixedAt u v t ↔ HalfAt u v t := by
  have e : HalfAt u v t ↔ v - u*t = t*(u + v*t) := by
    unfold HalfAt
    constructor <;> intro p <;> linear_combination p
  rw [e]
  constructor
  · rintro ⟨hne,he⟩
    exact (div_eq_iff hne).mp he
  intro he
  have hne : u + v*t ≠ 0 := by
    intro hz
    rw [hz,mul_zero] at he
    have he' : v*(1+t^2) = 0 := by linear_combination he + t * hz
    have hv : v = 0 := (mul_eq_zero.mp he').resolve_right (by nlinarith [sq_nonneg t])
    have hu : u = 0 := by simpa [hv] using hz
    exact h.elim (fun k => k hu) (fun k => k hv)
  exact ⟨hne, (div_eq_iff hne).mpr he⟩

theorem half_iff_norm {u v : K} (hv : v ≠ 0) (t : K) :
    HalfAt u v t ↔ (u + v*t)^2 = u^2 + v^2 := by
  unfold HalfAt
  constructor
  · intro he
    linear_combination -v * he
  · intro he
    apply mul_left_cancel₀ hv
    linear_combination -he

/-- For a nonzero target this decides availability of a projective half.
The v=0 case includes the identity and always has t=0 as a witness. -/
theorem half_exists_iff (u v : K) :
    (∃ t : K, HalfAt u v t) ↔ ∃ w : K, w^2 = u^2 + v^2 := by
  by_cases hv : v = 0
  · subst v
    exact iff_of_true ⟨0, by simp [HalfAt]⟩ ⟨u, by simp⟩
  constructor
  · rintro ⟨t,ht⟩
    exact ⟨u + v*t, (half_iff_norm hv t).mp ht⟩
  · rintro ⟨w,hw⟩
    refine ⟨(w-u)/v, (half_iff_norm hv _).mpr ?_⟩
    rw [mul_div_cancel₀ _ hv, add_sub_cancel, hw]

/-- The field condition for all nonzero targets is Pythagorean closure. -/
theorem all_fixed_iff :
    (∀ u v : K, u ≠ 0 ∨ v ≠ 0 → ∃ t : K, FixedAt u v t) ↔
    (∀ u v : K, ∃ w : K, w^2 = u^2 + v^2) := by
  constructor
  · intro h u v
    by_cases ne : u ≠ 0 ∨ v ≠ 0
    · obtain ⟨t,ht⟩ := h u v ne
      exact (half_exists_iff u v).mp ⟨t, (fixed_iff_half ne t).mp ht⟩
    push Not at ne
    exact ⟨0, by simp [ne.1,ne.2]⟩
  · intro h u v ne
    obtain ⟨t,ht⟩ := (half_exists_iff u v).mpr (h u v)
    exact ⟨t, (fixed_iff_half ne t).mpr ht⟩

theorem quarter_fixed_iff (t : K) :
    FixedAt 1 1 t ↔ (t+1)^2 = 2 := by
  rw [fixed_iff_half (Or.inl one_ne_zero), half_iff_norm one_ne_zero]
  rw [one_mul, add_comm (1:K) t]
  norm_num

theorem rational_no_half : ¬ ∃ t : ℚ, HalfAt 1 1 t := by
  rw [half_exists_iff]
  rintro ⟨w,hw⟩
  have e : (w : ℝ)^2 = (Real.sqrt 2)^2 := by
    rw [Real.sq_sqrt (by norm_num)]
    norm_num at hw
    exact_mod_cast hw
  rcases sq_eq_sq_iff_eq_or_eq_neg.mp e with h | h
  · exact irrational_sqrt_two.ne_rat w h.symm
  · exact irrational_sqrt_two.ne_rat (-w) (by rw [Rat.cast_neg,h,neg_neg])

theorem rational_no_fixed : ¬ ∃ t : ℚ, FixedAt 1 1 t := by
  rintro ⟨t,ht⟩
  exact rational_no_half ⟨t,(fixed_iff_half (Or.inl one_ne_zero) t).mp ht⟩

theorem real_fixed : FixedAt 1 1 (Real.sqrt 2 - 1) := by
  rw [quarter_fixed_iff,sub_add_cancel]
  exact Real.sq_sqrt (by norm_num)

theorem real_all_fixed (u v : ℝ) (h : u ≠ 0 ∨ v ≠ 0) : ∃ t : ℝ, FixedAt u v t :=
  all_fixed_iff.mpr (fun a b => ⟨Real.sqrt (a^2+b^2),
    Real.sq_sqrt (add_nonneg (sq_nonneg a) (sq_nonneg b))⟩) u v h

end Obelisk.Recursion
#print axioms Obelisk.Recursion.square_valid
#print axioms Obelisk.Recursion.fixed_iff_half
#print axioms Obelisk.Recursion.half_iff_norm
#print axioms Obelisk.Recursion.half_exists_iff
#print axioms Obelisk.Recursion.all_fixed_iff
#print axioms Obelisk.Recursion.quarter_fixed_iff
#print axioms Obelisk.Recursion.rational_no_half
#print axioms Obelisk.Recursion.rational_no_fixed
#print axioms Obelisk.Recursion.real_fixed
#print axioms Obelisk.Recursion.real_all_fixed
