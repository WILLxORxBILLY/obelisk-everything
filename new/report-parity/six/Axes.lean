import Mathlib

/-!
Arithmetic for two finite binary axes with sizes m,n (including zero).
The centre has mass c. Each nonzero point on the first axis has mass x,
and on the second has mass y. The common cross-gap mass is 2xy. These
arithmetic statements take the two axial mass formulae as hypotheses.
-/
set_option autoImplicit false
namespace Axes

/-- A normalized nonnegative solution with a positive common gap mass. -/
def Feasible (m n c x y : ℝ) : Prop :=
  0 ≤ c ∧ 0 ≤ x ∧ 0 ≤ y ∧ 0 < 2*x*y ∧
  c + (m-1)*x + (n-1)*y = 1 ∧
  2*c*x + (m-2)*x^2 = 2*x*y ∧
  2*c*y + (n-2)*y^2 = 2*x*y

variable {m n c x y : ℝ}

/-- The scalar equations have one candidate. Its centre must be nonnegative. -/
theorem feasible_iff (hm : 2 ≤ m) (hn : 2 ≤ n) :
    Feasible m n c x y ↔
    m*n ≤ 2*(m+n) ∧ x = 2/(3*m) ∧ y = 2/(3*n) ∧ c = x+y-1/3 := by
  have pm : 0 < m := by linarith
  have pn : 0 < n := by linarith
  have pos : 0 < 3*m*n := by positivity
  have centre : 3*m*n*(2/(3*m) + 2/(3*n) - 1/3) = 2*(m+n) - m*n := by
    field_simp
    ring
  constructor
  · rintro ⟨hc,_,_,hxy,unit,eqx,eqy⟩
    have nx : x ≠ 0 := by intro hx; rw [hx] at hxy; linarith
    have ny : y ≠ 0 := by intro hy; rw [hy] at hxy; linarith
    have ex : 2*c + (m-2)*x = 2*y := by apply mul_right_cancel₀ nx; linarith
    have ey : 2*c + (n-2)*y = 2*x := by apply mul_right_cancel₀ ny; linarith
    have vx : x = 2/(3*m) := by apply (eq_div_iff (by positivity)).mpr; linarith
    have vy : y = 2/(3*n) := by apply (eq_div_iff (by positivity)).mpr; linarith
    have vc : c = x+y-1/3 := by linarith
    refine ⟨?_,vx,vy,vc⟩
    rw [vc,vx,vy] at hc
    exact sub_nonneg.mp (centre ▸ mul_nonneg pos.le hc)
  · rintro ⟨cap,vx,vy,vc⟩
    have ex : x*(3*m) = 2 := (eq_div_iff (by positivity)).mp vx
    have ey : y*(3*n) = 2 := (eq_div_iff (by positivity)).mp vy
    have px : 0 < x := by rw [vx]; positivity
    have py : 0 < y := by rw [vy]; positivity
    refine ⟨?_,px.le,py.le,by positivity,?_,?_,?_⟩
    · rw [vc,vx,vy,← mul_nonneg_iff_of_pos_left pos,centre]
      exact sub_nonneg.mpr cap
    · linarith
    · have eq : 2*c + (m-2)*x = 2*y := by linarith
      linear_combination x * eq
    · have eq : 2*c + (n-2)*y = 2*x := by linarith
      linear_combination y * eq

theorem existence_iff (hm : 2 ≤ m) (hn : 2 ≤ n) :
    (∃ c x y, Feasible m n c x y) ↔ m*n ≤ 2*(m+n) := by
  constructor
  · rintro ⟨_,_,_,h⟩
    exact ((feasible_iff hm hn).mp h).1
  · intro cap
    exact ⟨_,_,_,(feasible_iff hm hn).mpr ⟨cap,rfl,rfl,rfl⟩⟩

/-- A positive-dimensional binary axis has size 2 or at least 4.
If both sizes are at least 4, the bound forces equality at (4,4). -/
theorem binary_sizes {a b : ℕ} (ha : 0 < a) (hb : 0 < b) :
    (2:ℝ)^a * 2^b ≤ 2*(2^a + 2^b) ↔ a = 1 ∨ b = 1 ∨ (a = 2 ∧ b = 2) := by
  constructor
  · intro cap
    by_cases left : a = 1
    · exact .inl left
    by_cases right : b = 1
    · exact .inr (.inl right)
    have lower (k : ℕ) (h : 2 ≤ k) : (4:ℝ) ≤ 2^k :=
      (show (4:ℝ) = 2^2 by norm_num).trans_le (pow_le_pow_right₀ (by norm_num) h)
    have la := lower a (by omega)
    have lb := lower b (by omega)
    have prod := mul_nonneg (sub_nonneg.mpr la) (sub_nonneg.mpr lb)
    have ea : (2:ℝ)^a = 2^2 := by linarith
    have eb : (2:ℝ)^b = 2^2 := by linarith
    have inj : Function.Injective (fun k : ℕ => (2:ℝ)^k) :=
      (pow_right_strictMono₀ (by norm_num : (1:ℝ) < 2)).injective
    exact .inr (.inr ⟨inj ea,inj eb⟩)
  · rintro (rfl | rfl | ⟨rfl,rfl⟩) <;> linarith

theorem binary_existence {a b : ℕ} (ha : 0 < a) (hb : 0 < b) :
    (∃ c x y, Feasible (2^a) (2^b) c x y) ↔
      a = 1 ∨ b = 1 ∨ (a = 2 ∧ b = 2) := by
  have lower (k : ℕ) (h : 0 < k) : (2:ℝ) ≤ 2^k :=
    (show (2:ℝ) = 2^1 by norm_num).trans_le (pow_le_pow_right₀ (by norm_num) h)
  exact (existence_iff (lower a ha) (lower b hb)).trans (binary_sizes ha hb)

/-- Only the two-by-two binary dimensions can have a zero centre. -/
theorem centre_zero_iff {a b : ℕ} (ha : 0 < a) (hb : 0 < b)
    (h : Feasible (2^a) (2^b) c x y) : c = 0 ↔ a = 2 ∧ b = 2 := by
  have ⟨_,_,_,pos,_,eqx,eqy⟩ := h
  constructor
  · intro zero
    have cases := (binary_existence ha hb).mp ⟨c,x,y,h⟩
    rcases cases with rfl | rfl | full
    · rw [zero] at eqx
      exfalso
      linarith
    · rw [zero] at eqy
      exfalso
      linarith
    · exact full
  · rintro ⟨rfl,rfl⟩
    obtain ⟨_,vx,vy,vc⟩ := (feasible_iff (m := 2^2) (n := 2^2) (by norm_num) (by norm_num)).mp h
    norm_num at vx vy
    linarith

#print axioms feasible_iff
#print axioms existence_iff
#print axioms binary_sizes
#print axioms binary_existence
#print axioms centre_zero_iff
end Axes
