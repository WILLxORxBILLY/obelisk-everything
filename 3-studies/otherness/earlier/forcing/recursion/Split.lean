import Mathlib.Algebra.Field.Subfield.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
Operations on one axis are the projective classes [a:b] of a + ib.
Squaring [1:t] gives [1-t²:2t]. The map [z] ↦ [(a+ib) conjugate(z)]
has matrix [[a,b],[b,-a]]. A fixed operation is a real eigenline.
All membership statements below refer to the chosen real subfield.
-/
namespace Obelisk.Recursion.Split

def HasHalf (K : Subfield ℝ) (a b : ℝ) : Prop :=
  ∃ t ∈ K, b * (1 - t^2) = 2 * a * t

def FixedLine (K : Subfield ℝ) (a b : ℝ) : Prop :=
  ∃ t ∈ K, ∃ r ∈ K, r ≠ 0 ∧ a + b * t = r ∧ b - a * t = r * t

def Pythagorean (K : Subfield ℝ) : Prop :=
  ∀ a ∈ K, ∀ b ∈ K, Real.sqrt (a^2 + b^2) ∈ K

def SlopeClosure (K : Subfield ℝ) : Prop :=
  ∀ x ∈ K, Real.sqrt (1 + x^2) ∈ K

variable {K : Subfield ℝ} {a b t : ℝ}

private theorem square_of_half (h : b * (1 - t^2) = 2 * a * t) :
    (a + b*t)^2 = a^2 + b^2 := by
  linear_combination -b * h

/-- The scale of the fixed line squares to the sum of squares. -/
theorem fixed_iff_half (ha : a ∈ K) (hb : b ∈ K) (hne : a ≠ 0 ∨ b ≠ 0) :
    FixedLine K a b ↔ HasHalf K a b := by
  constructor
  · rintro ⟨s,hs,r,_,_,rfl,h⟩
    exact ⟨s,hs,by linear_combination h⟩
  · rintro ⟨s,hs,h⟩
    refine ⟨s,hs,a+b*s,K.add_mem ha (K.mul_mem hb hs),?_,rfl,by linear_combination h⟩
    intro he
    have heq := square_of_half h
    rw [he,zero_pow (by decide : 2 ≠ 0)] at heq
    rcases hne with ha'|hb'
    · linarith [sq_pos_of_ne_zero ha', sq_nonneg b]
    · linarith [sq_pos_of_ne_zero hb', sq_nonneg a]

/-- A nonzero target has a half exactly when it can be normalized in K. -/
theorem half_iff_sqrt (ha : a ∈ K) (hb : b ∈ K) :
    HasHalf K a b ↔ Real.sqrt (a^2 + b^2) ∈ K := by
  constructor
  · rintro ⟨s,hs,h⟩
    have hr := K.add_mem ha (K.mul_mem hb hs)
    rw [← square_of_half h,Real.sqrt_sq_eq_abs]
    rcases abs_choice (a+b*s) with e|e
    · rw [e]; exact hr
    · rw [e]; exact K.neg_mem hr
  · intro hr
    by_cases h : b = 0
    · exact ⟨0,K.zero_mem,by simp [h]⟩
    let r := Real.sqrt (a^2 + b^2)
    let s := (r-a)/b
    have he : a + b*s = r := by
      dsimp [s]
      rw [mul_div_cancel₀ _ h]
      ring
    have hs : (a + b*s)^2 = a^2 + b^2 := by
      rw [he]
      exact Real.sq_sqrt (add_nonneg (sq_nonneg a) (sq_nonneg b))
    refine ⟨s,K.div_mem (K.sub_mem hr ha) hb,?_⟩
    apply mul_left_cancel₀ h
    linear_combination -hs

theorem fixed_iff_sqrt (ha : a ∈ K) (hb : b ∈ K) (hne : a ≠ 0 ∨ b ≠ 0) :
    FixedLine K a b ↔ Real.sqrt (a^2 + b^2) ∈ K :=
  (fixed_iff_half ha hb hne).trans (half_iff_sqrt ha hb)

theorem slope_iff_pythagorean (K : Subfield ℝ) :
    SlopeClosure K ↔ Pythagorean K := by
  constructor
  · intro h a ha b hb
    apply (half_iff_sqrt ha hb).mp
    by_cases z : a = 0
    · exact ⟨1,K.one_mem,by simp [z]⟩
    have hq := K.div_mem hb ha
    have hs := (half_iff_sqrt K.one_mem hq).mpr (by simpa only [one_pow] using h _ hq)
    obtain ⟨s,hm,he⟩ := hs
    refine ⟨s,hm,?_⟩
    have hu : a*(b/a) = b := mul_div_cancel₀ _ z
    linear_combination a * he - (1-s^2) * hu
  · intro h x hx
    simpa only [one_pow] using h 1 K.one_mem x hx

theorem all_fixed_iff_pythagorean (K : Subfield ℝ) :
    (∀ a ∈ K, ∀ b ∈ K, a ≠ 0 ∨ b ≠ 0 → FixedLine K a b) ↔ Pythagorean K := by
  constructor
  · intro h
    apply (slope_iff_pythagorean K).mp
    intro x hx
    have hn : (1 : ℝ) ≠ 0 ∨ x ≠ 0 := Or.inl one_ne_zero
    simpa only [one_pow] using
      (fixed_iff_sqrt K.one_mem hx hn).mp (h 1 K.one_mem x hx hn)
  · intro h a ha b hb hn
    exact (fixed_iff_sqrt ha hb hn).mpr (h _ ha _ hb)

theorem all_halves_iff_pythagorean (K : Subfield ℝ) :
    (∀ a ∈ K, ∀ b ∈ K, a ≠ 0 ∨ b ≠ 0 → HasHalf K a b) ↔ Pythagorean K := by
  rw [← all_fixed_iff_pythagorean]
  exact forall_congr' fun _ => forall_congr' fun ha => forall_congr' fun _ =>
    forall_congr' fun hb => forall_congr' fun hn => (fixed_iff_half ha hb hn).symm

end Obelisk.Recursion.Split
#print axioms Obelisk.Recursion.Split.fixed_iff_half
#print axioms Obelisk.Recursion.Split.half_iff_sqrt
#print axioms Obelisk.Recursion.Split.fixed_iff_sqrt
#print axioms Obelisk.Recursion.Split.slope_iff_pythagorean
#print axioms Obelisk.Recursion.Split.all_fixed_iff_pythagorean
#print axioms Obelisk.Recursion.Split.all_halves_iff_pythagorean

