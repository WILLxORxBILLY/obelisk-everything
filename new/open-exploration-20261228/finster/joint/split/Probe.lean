import Mathlib

/-! Report 22. Scalar implications of the spectral bounds, contact interval,
    and signs of the Bernstein and common-measure averaging tests. -/
namespace Probe

theorem spectral (R M h L g A : ℝ)
    (ht : h^2 ≤ M) (hg : g ≤ M) (hv : M ≤ R) (hl : L ≤ R)
    (ha : 2*M-R ≤ A) (hd : 4*M-3*R ≤ g) :
    let C := 43/50*R-18/25*M
    7/50*g ≤ C ∧ 7/50*h^2 ≤ C ∧ L/2-9/25*A ≤ C ∧
    8/25*L-9/50*g ≤ C ∧ 32/75*h^2-43/150*g ≤ C := by
  dsimp
  constructor
  · linarith
  constructor
  · linarith
  constructor
  · linarith
  constructor <;> linarith

theorem envelope (p m x B w A g : ℝ)
    (gp : 7/50*(1+x)^2 ≤ p) (gm : 7/50*g ≤ m)
    (hm : 7/50*(1-x)^2 ≤ m)
    (hp : 32/75*(1+x)^2-43/150*g ≤ p)
    (lp : 8/25*(2*(1+x)^2-A+2*B)-9/50*g ≤ p)
    (ap : (1+x)^2-43/50*A+B ≤ p)
    (am : (1-x)^2-43/50*A+4*w-B ≤ m) :
    let C := (p+m)/2
    7/50*(1+x)^2 ≤ C ∧
    9/25*(1+x)^2-11/50*A+9/25*B ≤ C ∧
    57/100*(1+x^2)+43/50*x-43/100*A+B/2 ≤ C ∧
    1+x^2-43/50*A+2*w ≤ C := by
  dsimp
  constructor
  · linarith only [gp,gm,hp]
  constructor
  · linarith only [gm,lp,ap]
  constructor
  · linarith only [ap,hm]
  · linarith only [ap,am]

theorem caps (s A : ℝ) (hs : 0 ≤ s)
    (h : 1+2/5*(A+1-s)-43/50*A+6/5*s ≤ 47/50)
    (k : 7/50*(14/5-A/5+8/5*s) ≤ 47/50) :
    1 ≤ A ∧ s ≤ 23/40*(A-1) ∧ s < 49/20+A/8 := by
  constructor
  · linarith
  constructor <;> linarith

theorem contact (x t C : ℝ) (hx : 0 ≤ x) (ht : 0 ≤ t) (hu : t ≤ 2/5)
    (P : 7/50*(1+x)^2 ≤ C)
    (R : 57/100*(1+x^2)+43/50*x-43/100*(1+t) ≤ C)
    (O : 1+x^2-43/50*(1+t) ≤ C) :
    7/50+(1-43/200*t)*x^2 ≤ C ∧
    (x ≤ 2+t/4 → 7/50+(1-81/500*t)*x^2 ≤ C) := by
  have pos : 0 ≤ t*x^2 := by positivity
  have small : x ≤ 2+t/4 → 7/50+(1-81/500*t)*x^2 ≤ C := by
    intro limit
    rcases le_total x (1/4) with low | low
    · linarith only [P,pos,hx,mul_nonneg hx (sub_nonneg.mpr low)]
    rcases le_total x (17/10) with mid | mid
    · linarith only [R,pos,hu,low,mul_nonneg (sub_nonneg.mpr low) (sub_nonneg.mpr mid)]
    rcases le_total x 2 with high | high
    · have h : 0 ≤ t*(x^2-(17/10)^2) := mul_nonneg ht (by nlinarith)
      linarith only [R,h,ht,mul_nonneg hx (sub_nonneg.mpr high)]
    · have h : 0 ≤ t*(81/500*x^2-43/100-43/400*x) :=
        mul_nonneg ht (by nlinarith [sq_nonneg (x-2)])
      linarith only [R,h,mul_nonneg hx (sub_nonneg.mpr limit)]
  refine ⟨?_,small⟩
  rcases le_total x 2 with high | high
  · linarith only [small (by linarith : x ≤ 2+t/4),pos]
  · have h : 0 ≤ t*(x^2-4) := mul_nonneg ht (by nlinarith)
    linarith only [O,h]

theorem growth (t : ℝ) (ht : 0 < t) (hu : t ≤ 2/5) :
    47/50 < 7/50+(1-43/200*t)*(4/5+t/5) ∧
    47/50 < 7/50+(1-81/500*t)*(4/5+17/100*t) := by
  constructor <;> linarith only [ht,mul_nonneg ht.le (sub_nonneg.mpr hu)]

theorem bernstein (a b c v : ℝ) (ha : 0 < a) (hb : 0 < b)
    (hc : 0 < c) (h : 0 ≤ v) (k : v ≤ 1) :
    0 < a*(1-v)^2+2*b*v*(1-v)+c*v^2 := by
  have hn := sub_nonneg.mpr k
  rcases h.eq_or_lt with h0|h0
  · rw [← h0]
    simpa using ha
  · positivity

theorem remote (m f δ : ℝ) (hm : 0 < m) (hf : 0 < f)
    (ht : 1 ≤ m+f) (hd : 47/50*f < 2*m*δ) :
    47/50 < 47/50*m^2+2*m*f*(47/50+δ) := by
  have h : 1 ≤ (m+f)^2 := by nlinarith
  linarith only [h,mul_lt_mul_of_pos_right hd hf]

#print axioms spectral
#print axioms envelope
#print axioms caps
#print axioms contact
#print axioms growth
#print axioms bernstein
#print axioms remote
end Probe
