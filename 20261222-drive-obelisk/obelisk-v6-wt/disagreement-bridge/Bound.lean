import Sharp

/-! Best possible separation for a one-bit output. The proof uses only the
response averaged over opposite directions on each axis. Each ordered pair
of raw signs may be randomized into 0 or 1 in a different way. -/
namespace Anon
open Corner
noncomputable section
set_option autoImplicit false

/-- Conditional probabilities of keeping 1 given the two raw signs. -/
structure Channel where
  pp : Set.Icc (0:ℝ) 1
  pm : Set.Icc (0:ℝ) 1
  mp : Set.Icc (0:ℝ) 1
  mm : Set.Icc (0:ℝ) 1

def out (w : Channel) (x y : ℝ) : ℝ :=
  (w.pp.val*(1+x)*(1+y) + w.pm.val*(1+x)*(1-y) +
   w.mp.val*(1-x)*(1+y) + w.mm.val*(1-x)*(1-y))/4

def coeff (w : Channel) : ℝ := (w.pp.val-w.pm.val-w.mp.val+w.mm.val)/2

theorem even_response (w : Channel) (x y : ℝ) :
    (out w x y + out w (-x) (-y))/2 = out w 0 0 + coeff w*x*y/2 := by
  unfold out coeff
  ring

theorem coeff_bound (w : Channel) : |coeff w| ≤ 1 := by
  unfold coeff
  have h1 := w.pp.property
  have h2 := w.pm.property
  have h3 := w.mp.property
  have h4 := w.mm.property
  simp only [Set.mem_Icc] at h1 h2 h3 h4
  rw [abs_le]
  constructor <;> linarith

def negAxis (j : Axis) : Dir := ⟨fun k => -((axis j).v k), by
  simp only [neg_sq]; exact (axis j).unit⟩

/-- Effective quadratic coefficients are bounded by the corresponding
sampling masses. Arbitrary linear response vanishes on averaging signs. -/
structure Response where
  f : Atom → ℝ
  L : Axis → ℝ
  R : Axis → ℝ
  Cx : Axis → ℝ
  budget : ∑ j, (|L j| + |R j| + |Cx j|) ≤ 1

def evenAt (g : Response) (j : Axis) (c : Corner) :=
  (g.f (c,axis j) + g.f (c,negAxis j))/2

def quadAt (g : Response) (j : Axis) (x y : ℝ) :=
  (g.L j*x^2 + g.R j*y^2 - g.Cx j*x*y)/2

def fits (g : Response) (a b : ℝ) :=
  ∀ j, ∃ u : ℝ,
    evenAt g j A = u + quadAt g j a a ∧
    evenAt g j B = u + quadAt g j b b ∧
    evenAt g j C = u + quadAt g j a b ∧
    evenAt g j I = u + quadAt g j b a

theorem best {a b : ℝ} (ha : 0 < a) (hab : a < b) (g : Response) (hg : fits g a b)
    (h : Forcing.Recovers (avg g.f) (avg inside)) :
    |g.f (I,axis 0) - g.f (A,axis 0)| ≤ (b-a)^2/12 := by
  let u := g.f (A,axis 0)
  let v := g.f (I,axis 0)
  have allA (c : Corner) (hc : c ≠ I) (j : Axis) : evenAt g j c = u := by
    have z : inside (c,axis j) = inside (A,axis 0) := by cases c <;> simp_all [inside]
    have pos := flat h (c,axis j) (A,axis 0) (I,axis 0) z (by cases c <;> simp_all [inside])
    have neg := flat h (c,negAxis j) (A,axis 0) (I,axis 0) z (by cases c <;> simp_all [inside])
    rw [evenAt,pos,neg]
    unfold u
    ring
  have allI (j : Axis) : evenAt g j I = v := by
    have pos := flat h (I,axis j) (I,axis 0) (A,axis 0) rfl (by simp [inside])
    have neg := flat h (I,negAxis j) (I,axis 0) (A,axis 0) rfl (by simp [inside])
    rw [evenAt,pos,neg]
    unfold v
    ring
  have each (j : Axis) :
      4 * |v-u| ≤ (b-a)^2 * (|g.L j| + |g.R j| + |g.Cx j|) := by
    obtain ⟨t,aa,bb,ab,ba⟩ := hg j
    rw [allA A (by simp)] at aa
    rw [allA B (by simp)] at bb
    rw [allA C (by simp)] at ab
    rw [allI] at ba
    unfold quadAt at aa bb ab ba
    have e : g.L j + g.R j = g.Cx j := by
      apply mul_left_cancel₀ (show b^2-a^2 ≠ 0 from ne_of_gt (by nlinarith))
      linear_combination 2 * aa - 2 * bb
    have gain : 4*(v-u) = (b-a)^2 * (g.L j + g.R j + g.Cx j) := by
      rw [e]
      linear_combination 4 * ba + 4 * ab - 4 * aa - 4 * bb
    have val := congrArg abs gain
    rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ)<4),abs_mul,abs_of_nonneg (sq_nonneg (b-a))] at val
    rw [val]
    apply mul_le_mul_of_nonneg_left _ (sq_nonneg _)
    exact (abs_add_le _ _).trans (add_le_add_left (abs_add_le _ _) _)
  have budget := g.budget
  rw [Fin.sum_univ_three] at budget
  have bound := mul_le_mul_of_nonneg_left budget (sq_nonneg (b-a))
  change |v-u| ≤ _
  linarith [each 0,each 1,each 2]

end
end Anon
#print axioms Anon.even_response
#print axioms Anon.coeff_bound
#print axioms Anon.best
