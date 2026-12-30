import Mathlib

namespace PriceIndex

noncomputable section

def poly (h : ℝ) := 6*h^6+26*h^5-16*h^4-68*h^3+3*h^2+48*h+8
def L (h : ℝ) := 4+8*h+3*h^2/2
def b (h : ℝ) := (h-1)^2 + 1

theorem positive (h : ℝ) (h0 : 0 ≤ h) : 0 < poly h := by
  by_cases hl : h ≤ 19/16
  · let x := 16*h
    let y := 19-16*h
    have hx : 0 ≤ x := by dsimp [x]; positivity
    have hy : 0 ≤ y := by dsimp [y]; linarith
    have he : 16^6*19^6*poly h =
        29608630*x^6+101911776*x^5*y+5737066496*x^4*y^2+
        10620846080*x^3*y^3+6865747968*x^2*y^4+1761607680*x*y^5+134217728*y^6 := by
      dsimp [poly,x,y]
      ring
    have hp : 0 < x ∨ 0 < y := by
      dsimp [x,y]
      by_cases ht : 0 < h
      · left; positivity
      · right; linarith
    have ht : 0 < 16^6*19^6*poly h := by
      rw [he]
      rcases hp with h' | h' <;> positivity
    linarith only [ht]
  · let x := 16*h-19
    have hx : 0 ≤ x := by dsimp [x]; linarith
    have he : 16^6*poly h =
        6*x^6+1100*x^5+67914*x^4+1735016*x^3+15710906*x^2+3986316*x+29608630 := by
      dsimp [poly,x]
      ring
    have ht : 0 < 16^6*poly h := by rw [he]; positivity
    linarith only [ht]

def var (h x y : ℝ) :=
  4*(h+1)^2 + (2*(h+1)^2+6*(h+1)+2)*x +
    (2*(h+1)^2-6*(h+1)+2)*y + (x-y)^2/4
def delta (h x y : ℝ) := 8*(h+1)*(y-x)

theorem spectral (h x y g : ℝ) (h0 : 0 ≤ h) (hx : 0 ≤ x)
    (hy : 0 ≤ y) (hh : y ≤ h^2)
    (hg : g^2 = ((h+2)^2-x)*(h^2-y)) :
    L h ≤ var h x y ∧ 4*(1+g) ≤ var h x y ∧
    4*h*(var h x y-4*(1+g)) ≥ b h*delta h x y ∧
    delta h x y ≤ 8*(h+1)*h^2 := by
  have h₁ : 0 ≤ (2*(h+1)^2+6*(h+1)+2)*x+(x-y)^2/4 := by positivity
  have h₂ : 0 ≤ 2*(h-1/2)^2*y := by positivity
  have h₃ : L h ≤ var h x y := by
    unfold L var
    linear_combination h₁ + h₂ + 5/2 * hh
  have h₄ : (h+2)^2*y ≤ 2*(h+2)*h*(h*(h+2)-g) := by
    linear_combination sq_nonneg (h*(h+2)-g) + mul_nonneg hx (sub_nonneg.mpr hh) + hg
  have h₅ : (h+2)*y ≤ 2*h*(h*(h+2)-g) := by
    apply le_of_mul_le_mul_left _ (by positivity : 0 < h+2)
    linarith only [h₄]
  have h₆ : 8*(h+1)*b h*y ≤ 4*h*(var h x y-4*(1+g)) := by
    unfold var b
    linear_combination 4*h*h₁ + 8*h₅
  have hb : 0 < b h := by unfold b; positivity
  have h₇ : 4*(1+g) ≤ var h x y := by
    rcases h0.eq_or_lt with h'|h'
    · have hz : y = 0 := by rw [← h'] at hh; nlinarith
      rw [← h', hz] at hg
      rw [← h'] at h₃ ⊢
      unfold L at h₃
      nlinarith
    · apply le_of_mul_le_mul_left _ (by positivity : 0 < 4*h)
      linarith only [h₆, show 0 ≤ 8*(h+1)*b h*y by positivity]
  refine ⟨h₃,h₇,?_,?_⟩
  · unfold delta
    linear_combination h₆ + 8*(h+1)*b h*hx
  · unfold delta
    linear_combination 8*(h+1)*hh + 8*(h+1)*hx

theorem product (h V e d : ℝ) (h0 : 1/2 ≤ h) (hV : L h ≤ V)
    (he : 0 ≤ e) (hd : 0 < d) (hb : b h*d ≤ 4*h*e) (hu : d ≤ 8*(h+1)*h^2) :
    2*d ≤ V*e ∧ 4*d ≤ V*(1+e) := by
  have hh : 0 < h := by linarith
  have hL : 0 < L h := by unfold L; positivity
  have bp : 1 ≤ b h := by unfold b; nlinarith
  have hp : 0 < poly h := positive h hh.le
  constructor
  · have h' : 8*h ≤ V := by unfold L at hV; nlinarith
    linarith only [hb,mul_le_mul_of_nonneg_right h' he,mul_le_mul_of_nonneg_right bp hd.le]
  · have h₁ : d*(1+2*(h+1)*h*b h) ≤ (8*(h+1)*h^2)*(1+e) := by
      linear_combination hu + 2*(h+1)*h*hb
    have h₂ : 4*(8*(h+1)*h^2) ≤ L h*(1+2*(h+1)*h*b h) := by
      unfold L b
      unfold poly at hp
      linear_combination hp.le/2
    apply le_of_mul_le_mul_left _ (by positivity : 0 < 8*(h+1)*h^2)
    linear_combination d*h₂ + L h*h₁ + 8*(h+1)*h^2*(1+e)*hV

end
end PriceIndex

namespace PriceIndex
noncomputable section

theorem balanced (p V K g : ℝ) (hp : 0 ≤ p) (hg : 0 ≤ g)
    (hv : 4*(1+g) ≤ V) (hk : 4*(1+g) ≤ K) (cap : p*V ≤ 4/5) :
    p*(11/10+2*g/5) ≤ p^2*K+2/25 ∧
    p*(8/5+4*g/5) ≤ p^2*K+4/25 := by
  have hc : 0 ≤ 1-5*(1+g)*p := by linarith [mul_le_mul_of_nonneg_left hv hp]
  have hu : p ≤ 1/5 := by nlinarith [mul_nonneg hg hp]
  constructor
  · by_cases h : p ≤ 1/10
    · have he : 0 ≤ 2/25-4*p/5 := by linarith
      linear_combination p^2*hk + mul_nonneg hc he + hp/10
    · have he : 0 ≤ 10*p-1 := by linarith
      have he' : 0 ≤ g*p := by positivity
      have hn : (0 : ℝ) ≤ 7/1600 := by norm_num
      linear_combination p^2*hk + 2/5*mul_nonneg he' he + 4*sq_nonneg (p-11/80) + hn
  · linear_combination p^2*hk + 4/5*mul_nonneg hc (sub_nonneg.mpr hu)

theorem moving (p V K A T : ℝ) (hp : 0 ≤ p) (hV : 8 ≤ V)
    (hK : K ≤ V) (cap : p*V ≤ 4/5) (hA : 2/25 ≤ A)
    (hT : 4/5*V*T ≤ 16/25*K+V^2*A) :
    p*T ≤ p^2*K+A := by
  have hV' : 0 < V := by linarith
  have he : 0 ≤ V*A - 4/5*p*K := by
    linarith only [mul_le_mul_of_nonneg_left hK hp,cap,mul_le_mul_of_nonneg_left hA hV'.le,hV]
  apply le_of_mul_le_mul_left _ (by positivity : 0 < 4/5*V)
  linear_combination p*hT + mul_nonneg (sub_nonneg.mpr cap) he

theorem row (p h V K g d : ℝ) (hp : 0 ≤ p) (hh : 0 ≤ h) (hg : 0 ≤ g)
    (hV : L h ≤ V) (hv : 4*(1+g) ≤ V) (hk : K = V-d/2)
    (hb : b h*d ≤ 4*h*(V-4*(1+g))) (hu : d ≤ 8*(h+1)*h^2)
    (cap : p*V ≤ 4/5) :
    p*(11/10+2*g/5) ≤ p^2*K+2/25 ∧
    p*(8/5+4*g/5) ≤ p^2*K+4/25 := by
  by_cases h0 : d ≤ 0
  · exact balanced p V K g hp hg hv (by linarith) cap
  have hd := lt_of_not_ge h0
  by_cases hl : h ≤ 1/2
  · have hb' : 2*h ≤ b h := by unfold b; nlinarith
    have he : 2*h*d ≤ 4*h*(V-4*(1+g)) := le_trans (mul_le_mul_of_nonneg_right hb' hd.le) hb
    rcases hh.eq_or_lt with h'|h'
    · rw [← h'] at hu
      norm_num at hu
      contradiction
    have he' := le_of_mul_le_mul_left (show 2*h*d ≤ 2*h*(2*(V-4*(1+g))) by linarith) (by positivity)
    exact balanced p V K g hp hg hv (by linarith) cap
  · have hl' : 1/2 ≤ h := by linarith
    have hV' : 8 ≤ V := by unfold L at hV; nlinarith
    obtain ⟨h₁,h₂⟩ := product h V (V-4*(1+g)) d hl' hV (sub_nonneg.mpr hv) hd hb hu
    constructor
    · apply moving p V K _ _ hp hV' (by linarith) cap (by norm_num)
      linarith only [h₂,hk]
    · apply moving p V K _ _ hp hV' (by linarith) cap (by norm_num)
      linarith only [h₁,hk]

theorem combined (n G s d M : ℝ) (hn : n ≤ 10) (hg : 0 ≤ G) (hg' : G ≤ 1)
    (r₀ : 11/10+2*G/5 ≤ M+2*n/25)
    (r₁ : 8/5+4*G/5 ≤ M+4*n/25)
    (off : M ≤ s-d/2+G^2/2)
    (global : 3*s/2+d/2 ≥ 17/10)
    (hs : s ≤ 4/5) : n=10 ∧ d=1 ∧ s=4/5 := by
  have h : 3/10+2/25*(1+G)*(10-n) ≤ s-d/2 := by
    linear_combination (1-G)*r₀ + G*r₁ + off + 1/10*mul_nonneg hg (sub_nonneg.mpr hg')
  have he := mul_nonneg hg (sub_nonneg.mpr hn)
  constructor
  · linarith
  constructor <;> linarith

#print axioms positive
#print axioms spectral
#print axioms product
#print axioms balanced
#print axioms moving
#print axioms row
#print axioms combined
end
end PriceIndex

namespace PriceIndex

theorem below (t : ℝ) (ha : -1 ≤ t) (hb : t ≤ 0) : t+t^2*(1-t)/2 ≤ 0 := by
  have hu : 0 ≤ (2-t)*(1+t) := mul_nonneg (by linarith) (by linarith)
  nlinarith only [mul_nonpos_of_nonpos_of_nonneg hb hu]

theorem above (t : ℝ) (ha : 0 ≤ t) (hb : t ≤ 1) : t+t^2*(1-t)/2 ≤ 1 := by
  have hu : 0 ≤ 2-t^2 := by nlinarith
  nlinarith only [mul_nonneg (sub_nonneg.mpr hb) hu]

#print axioms below
#print axioms above
end PriceIndex

namespace PriceIndex

theorem indexBound (s d u M G L : ℝ) (hu : u ≤ 4/5) (hm : 1 ≤ M)
    (hg : 0 ≤ G) (hG : G ≤ M)
    (h₀ : u*(7/8-M/2+G/2) ≤ L)
    (h₁ : u*(1-M+G) ≤ L)
    (off : L ≤ s-d/2+G^2/2)
    (global : 3*s/2+d/2 ≥ 17/10)
    (target : 3*u+M^2=17/5) :
    u ≤ s := by
  have hp : 0 < M := by linarith
  have he : 0 ≤ M^2-u*(M+1/4) := by
    have hl : 0 ≤ M+1/4 := by linarith
    nlinarith [mul_nonneg (sub_nonneg.mpr hu) hl]
  have hb : 0 ≤ G*(M-G)*(M-u) :=
    mul_nonneg (mul_nonneg hg (sub_nonneg.mpr hG)) (by linarith)
  apply le_of_mul_le_mul_left _ (by positivity : 0 < 5*M/2)
  linear_combination (M-G)*h₀ + G*h₁ + M*off + M*global + (M-G)*he/2 + hb/2 + M*target/2

#print axioms indexBound
end PriceIndex
