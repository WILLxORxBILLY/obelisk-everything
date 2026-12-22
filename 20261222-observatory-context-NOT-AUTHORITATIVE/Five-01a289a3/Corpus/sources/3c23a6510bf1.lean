import Context

/-!
Numerical part of the return test. For an orthogonal map T take
R = (det T) T. If x and y are the first two returns, s = det T,
c = cos(angle R), then 1-y = 2(1+c)(1-s*x).
The polynomial cuts out cosines of rotations of order at most five.
-/
namespace Forcing.Returns

def Window (x y : ℝ) : Prop := 65/100 ≤ x ∧ x ≤ 68/100 ∧ -2/100 ≤ y ∧ y ≤ 2/100

theorem spanning {x y : ℝ} (w : Window x y) : 0 < (1-y)*(1+y-2*x^2) := by
  obtain ⟨a,b,d,e⟩ := w
  apply mul_pos
  · linarith
  · nlinarith [mul_nonneg (sub_nonneg.mpr b) (show 0 ≤ 68/100+x by linarith)]

def Small (c : ℝ) : Prop :=
  c = 1 ∨ c = -1 ∨ 2*c+1 = 0 ∨ c = 0 ∨ 4*c^2+2*c-1 = 0

theorem bands {x y s c : ℝ} (w : Window x y) (sign : s = 1 ∨ s = -1)
    (ret : 1-y = 2*(1+c)*(1-s*x)) :
    (2/5 ≤ c ∧ c ≤ 3/5) ∨ (-3/4 ≤ c ∧ c ≤ -2/3) := by
  obtain ⟨a,b,d,e⟩ := w
  rcases sign with rfl | rfl
  · left
    have hp : 0 < 1-x := by linarith
    constructor
    · by_contra! hn
      nlinarith [mul_pos (sub_pos.mpr hn) hp]
    · by_contra! hn
      nlinarith [mul_pos (sub_pos.mpr hn) hp]
  · right
    have hp : 0 < 1+x := by linarith
    constructor
    · by_contra! hn
      nlinarith [mul_pos (sub_pos.mpr hn) hp]
    · by_contra! hn
      nlinarith [mul_pos (sub_pos.mpr hn) hp]

theorem exclusion {x y s c : ℝ} (w : Window x y) (sign : s = 1 ∨ s = -1)
    (ret : 1-y = 2*(1+c)*(1-s*x)) : ¬ Small c := by
  rcases bands w sign ret with ⟨l,h⟩ | ⟨l,h⟩
  · have pos : 0 < 4*c^2+2*c-1 := by nlinarith
    rintro (hh|hh|hh|hh|hh) <;> linarith
  · have neg : 4*c^2+2*c-1 < 0 := by
      nlinarith [mul_nonneg (sub_nonneg.mpr l) (sub_nonneg.mpr h)]
    rintro (hh|hh|hh|hh|hh) <;> linarith

/-- Arithmetic step of the pole count for a finite rotation subgroup.
If one stabilizer has size at least six then the corresponding pole
orbit has size two in the three-orbit case. -/
theorem poles {a b c n : ℝ}
    (ha : 2 ≤ a) (hab : a ≤ b) (hbc : b ≤ c) (hc : 6 ≤ c)
    (hn : 0 < n) (count : 1/a + 1/b + 1/c = 1+2/n)
    (gap : b = 2 ∨ 3 ≤ b) : n = 2*c := by
  have hb := ha.trans hab
  rcases gap with rfl | big
  · have ae : a = 2 := by linarith
    rw [ae] at count
    have cp : 0 < c := by linarith
    field_simp at count
    linarith
  · have aa := one_div_le_one_div_of_le (by norm_num : (0:ℝ) < 2) ha
    have bb := one_div_le_one_div_of_le (by norm_num : (0:ℝ) < 3) big
    have cc := one_div_le_one_div_of_le (by norm_num : (0:ℝ) < 6) hc
    linarith [show 0 < 2/n by positivity]

end Forcing.Returns

#print axioms Forcing.Returns.spanning
#print axioms Forcing.Returns.exclusion
#print axioms Forcing.Returns.poles
