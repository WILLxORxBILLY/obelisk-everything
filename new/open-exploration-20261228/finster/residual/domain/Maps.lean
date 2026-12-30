import Mathlib

/-! Real scalar identities for the residual-domain atlas. -/
namespace ResidualDomain

noncomputable def cap (w d : ℝ) :=
  ((1-w^2)/2 - d^2 + w*d - |d| * Real.sqrt (1-2*d^2))/2

theorem capFactor (w d : ℝ) (hr : 2*d^2 ≤ 1) :
    4 * cap w d = (Real.sqrt (1-2*d^2)-|d|)^2 - (w-d)^2 := by
  unfold cap
  linear_combination -Real.sq_sqrt (show 0 ≤ 1-2*d^2 by linarith) - sq_abs d

theorem diamond (w d : ℝ) :
    |w-d| + |d| = max |w| |w-2*d| := by
  rcases le_total 0 (w-d) with a|a <;> rcases le_total 0 d with b|b
  · rw [abs_of_nonneg a, abs_of_nonneg b, max_eq_left, abs_of_nonneg (show 0 ≤ w by linarith)]
    · ring
    · rw [abs_of_nonneg (show 0 ≤ w by linarith)]
      exact abs_le.mpr ⟨by linarith, by linarith⟩
  · rw [abs_of_nonneg a, abs_of_nonpos b, max_eq_right, abs_of_nonneg (show 0 ≤ w-2*d by linarith)]
    · ring
    · rw [abs_of_nonneg (show 0 ≤ w-2*d by linarith)]
      exact abs_le.mpr ⟨by linarith, by linarith⟩
  · rw [abs_of_nonpos a, abs_of_nonneg b, max_eq_right, abs_of_nonpos (show w-2*d ≤ 0 by linarith)]
    · ring
    · rw [abs_of_nonpos (show w-2*d ≤ 0 by linarith)]
      exact abs_le.mpr ⟨by linarith, by linarith⟩
  · rw [abs_of_nonpos a, abs_of_nonpos b, max_eq_left, abs_of_nonpos (show w ≤ 0 by linarith)]
    · ring
    · rw [abs_of_nonpos (show w ≤ 0 by linarith)]
      exact abs_le.mpr ⟨by linarith, by linarith⟩

/-- The two ellipses are jointly sufficient, including the corners. -/
theorem projection (w d : ℝ) :
    (3*d^2 ≤ 1 ∧ 0 ≤ cap w d) ↔
    (w^2 + 2*d^2 ≤ 1 ∧ (w-2*d)^2 + 2*d^2 ≤ 1) := by
  let r := Real.sqrt (1-2*d^2)
  have hn : 0 ≤ r := Real.sqrt_nonneg _
  have hsq (hr : 2*d^2 ≤ 1) : r^2 = 1-2*d^2 := Real.sq_sqrt (by linarith)
  have norm (x : ℝ) (hr : 2*d^2 ≤ 1) : |x| ≤ r ↔ x^2 + 2*d^2 ≤ 1 := by
    constructor
    · intro h
      nlinarith [hsq hr, sq_abs x, abs_nonneg x]
    · intro h
      nlinarith [hsq hr, sq_abs x]
  constructor
  · rintro ⟨hd,hc⟩
    have hr : 2*d^2 ≤ 1 := by nlinarith
    have hd' : |d| ≤ r := (norm d hr).mpr (by linarith)
    have h : |w-d| + |d| ≤ r := by
      have hh : (w-d)^2 ≤ (r-|d|)^2 := by linarith [capFactor w d hr]
      nlinarith [sq_abs (w-d)]
    rw [diamond, max_le_iff, norm w hr, norm _ hr] at h
    exact h
  · rintro ⟨hw,he⟩
    have hr : 2*d^2 ≤ 1 := by nlinarith
    rw [← norm w hr] at hw
    rw [← norm _ hr] at he
    have h : |w-d| + |d| ≤ r := by rw [diamond]; exact max_le hw he
    have hd : |d| ≤ r := by linarith [abs_nonneg (w-d)]
    have hu := (norm d hr).mp hd
    have hv : (w-d)^2 ≤ (r-|d|)^2 := by
      nlinarith [sq_abs (w-d), abs_nonneg (w-d)]
    exact ⟨by linarith, by linarith [capFactor w d hr]⟩

theorem ellipseRoots (w d : ℝ) (hw : w^2 ≤ 1) :
    (w-2*d)^2 + 2*d^2 ≤ 1 ↔
    (2*w-Real.sqrt (6-2*w^2))/6 ≤ d ∧ d ≤ (2*w+Real.sqrt (6-2*w^2))/6 := by
  have hr : (Real.sqrt (6-2*w^2))^2 = 6-2*w^2 := Real.sq_sqrt (by linarith)
  have hn := Real.sqrt_nonneg (6-2*w^2)
  constructor
  · intro h
    constructor <;> nlinarith
  · rintro ⟨a,b⟩
    nlinarith [mul_nonneg (sub_nonneg.mpr a) (sub_nonneg.mpr b)]

theorem residual (n b n' b' : ℝ) :
    ¬ ((n ≤ 0 ∧ n' ≤ 0) ∨ (b ≤ 0 ∧ b' ≤ 0)) ↔
    (0 < max n n' ∧ 0 < max b b') := by simp [← not_le]

/-- Normalized quartic, including the repeated lower endpoint. -/
theorem fold (s z x : ℝ) :
    256*(3*(s*(1+x)/4)^4 - s*(s*(1+x)/4)^3 + z)
    = s^4*x^2*(6+8*x+3*x^2) - (s^4-256*z) := by ring

noncomputable def defect (x : ℝ) := x^2*(6+8*x+3*x^2)

theorem monoDefect : StrictMonoOn defect (Set.Ici 0) := by
  intro x hx y _ h
  have hn : 0 ≤ x := hx
  unfold defect
  have a : x^2 < y^2 := by nlinarith
  have b : 6+8*x+3*x^2 ≤ 6+8*y+3*y^2 := by linarith
  exact lt_of_lt_of_le (mul_lt_mul_of_pos_right a (by positivity))
    (mul_le_mul_of_nonneg_left b (sq_nonneg y))

theorem uniqueDefect (t : ℝ) (ht : 0 ≤ t) (ht' : t ≤ 1) :
    ∃! x, x ∈ Set.Icc (0:ℝ) (1/3) ∧ defect x = t := by
  have cont : Continuous defect := by unfold defect; fun_prop
  have mem : t ∈ Set.Icc (defect 0) (defect (1/3)) := by
    norm_num [defect]
    exact ⟨ht, ht'⟩
  obtain ⟨x,hx,he⟩ := intermediate_value_Icc (by norm_num : (0:ℝ) ≤ 1/3)
    cont.continuousOn mem
  exact ⟨x,⟨hx,he⟩,fun y hy => monoDefect.injOn
    (show y ∈ Set.Ici 0 from hy.1.1) hx.1 (hy.2.trans he.symm)⟩

theorem rootBounds (x : ℝ) (hx : 0 ≤ x) (hx' : x ≤ 1/3) :
    6*x^2 ≤ defect x ∧ defect x ≤ 9*x^2 := by
  unfold defect
  rw [mul_comm (6:ℝ), mul_comm (9:ℝ)]
  constructor <;> apply mul_le_mul_of_nonneg_left _ (sq_nonneg x) <;> nlinarith

#print axioms projection
#print axioms ellipseRoots
#print axioms residual
#print axioms fold
#print axioms uniqueDefect
#print axioms rootBounds

noncomputable def clip (a b t : ℝ) := max a (min b t)

theorem clipMem {a b : ℝ} (t : ℝ) (h : a ≤ b) : clip a b t ∈ Set.Icc a b :=
  ⟨le_max_left _ _,max_le h (min_le_left _ _)⟩

theorem clipDist {a b x : ℝ} (t : ℝ) (hx : x ∈ Set.Icc a b) :
    |x-clip a b t| + |clip a b t - t| = |x-t| := by
  obtain ⟨ha,hb⟩ := hx
  unfold clip
  rcases le_total t a with h|h
  · rw [min_eq_right (by linarith : t ≤ b),max_eq_left h,abs_of_nonneg (by linarith : 0 ≤ x-a),
        abs_of_nonneg (by linarith : 0 ≤ a-t),abs_of_nonneg (by linarith : 0 ≤ x-t)]
    ring
  rcases le_total t b with k|k
  · rw [min_eq_right k, max_eq_right h, sub_self, abs_zero, add_zero]
  · rw [min_eq_left k,max_eq_right (by linarith : a ≤ b),abs_of_nonpos (by linarith : x-b ≤ 0),
        abs_of_nonpos (by linarith : b-t ≤ 0),abs_of_nonpos (by linarith : x-t ≤ 0)]
    ring

theorem capClosest {w d w₀ d₀ : ℝ} (hd : 3*d^2 ≤ 1) (hc : 0 ≤ cap w d)
    (hd₀ : |d-d₀|+|d₀| = |d|) (hw₀ : |w₀-d₀| ≤ |w-d₀|) :
    3*d₀^2 ≤ 1 ∧ cap w d ≤ cap w₀ d₀ := by
  have hdd : d₀^2 ≤ d^2 := by
    have hh : |d₀| ≤ |d| := by linarith [abs_nonneg (d-d₀)]
    nlinarith [abs_nonneg d₀, sq_abs d, sq_abs d₀]
  have hr : 2*d^2 ≤ 1 := by nlinarith
  have hr₀ : 2*d₀^2 ≤ 1 := by linarith
  let r := Real.sqrt (1-2*d^2)
  let r₀ := Real.sqrt (1-2*d₀^2)
  have hrr : r ≤ r₀ := Real.sqrt_le_sqrt (by linarith)
  have hd' : |d| ≤ r := by
    have a : r^2 = 1-2*d^2 := Real.sq_sqrt (by linarith)
    have b : 0 ≤ r := Real.sqrt_nonneg _
    nlinarith [sq_abs d]
  have fac : 4*cap w d = (r-|d|)^2 - |w-d|^2 := by rw [sq_abs]; exact capFactor w d hr
  have fac₀ : 4*cap w₀ d₀ = (r₀-|d₀|)^2 - |w₀-d₀|^2 := by rw [sq_abs]; exact capFactor w₀ d₀ hr₀
  have h1 : |w-d| ≤ r-|d| := by nlinarith
  have h2 : |w₀-d₀| ≤ |w-d| + |d-d₀| := hw₀.trans (abs_sub_le _ _ _)
  have h3 : |w₀-d₀|^2 ≤ (|w-d| + |d-d₀|)^2 := by gcongr
  have h4 : (r-|d| + |d-d₀|)^2 ≤ (r₀-|d₀|)^2 := by
    gcongr; linarith [abs_nonneg (d-d₀)]
  exact ⟨by linarith, by nlinarith [mul_le_mul_of_nonneg_right h1 (abs_nonneg (d-d₀))]⟩

/-- Exact intersection of an axis-aligned box in (w,d,m) with the closed domain.
The intervals are already intersected with w,m ≥ 0. -/
theorem boxTest {a b c e l u : ℝ} (hw : a ≤ b) (hd : c ≤ e) (hm : l ≤ u) (hl : 0 ≤ l) :
    (∃ w ∈ Set.Icc a b, ∃ d ∈ Set.Icc c e, ∃ m ∈ Set.Icc l u,
      3*d^2 ≤ 1 ∧ m ≤ cap w d) ↔
    3*(clip c e 0)^2 ≤ 1 ∧ l ≤ cap (clip a b (clip c e 0)) (clip c e 0) := by
  constructor
  · rintro ⟨w,hw',d,hd',m,hm',h1,h2⟩
    have hd₀ := clipDist 0 hd'
    simp only [sub_zero] at hd₀
    have hw₀ := clipDist (clip c e 0) hw'
    have p := capClosest h1 (hl.trans (hm'.1.trans h2)) hd₀
      (show |clip a b (clip c e 0)-clip c e 0| ≤ |w-clip c e 0| by
        linarith [abs_nonneg (w-clip a b (clip c e 0))])
    exact ⟨p.1, hm'.1.trans (h2.trans p.2)⟩
  · intro h
    exact ⟨_,clipMem _ hw,_,clipMem _ hd,l,⟨le_rfl,hm⟩,h⟩

#print axioms boxTest
end ResidualDomain
