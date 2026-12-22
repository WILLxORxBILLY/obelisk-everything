import Obelisk
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
open Finset
noncomputable section
namespace Rigidity
set_option maxHeartbeats 800000
def marginals (_ : Bool) : Nat × Nat := (8,1)
theorem collision :
    ¬ ∃ d : {y // ∃ x, marginals x = y} → Bool,
      ∀ x, d ⟨marginals x,x,rfl⟩ = id x := by
  intro h
  have no := (Obelisk.recovery_iff_constant_on_fibres marginals id).mp h true false rfl
  exact Bool.noConfusion no

theorem repaired :
    ∃ d : {y // ∃ x, (marginals x,x) = y} → Bool,
      ∀ x, d ⟨(marginals x,x),x,rfl⟩ = id x := by
  apply (Obelisk.recovery_iff_constant_on_fibres (fun x => (marginals x,x)) id).mpr
  intro x x' h
  exact congrArg Prod.snd h

-- Two signed samples on a flip orbit. e and e' are projected residuals.
theorem orbit (a b u v t : ℝ) :
    b*((u+v)*a-t*b) - a*((v-u)*b+t*a) = 2*u*a*b-t*(a^2+b^2) := by ring

theorem wrongSign (a b u v t : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) (hu : 0 ≤ u)
    (ht : t ≤ 0) :
    -2*t*a*b ≤ b*|((u+v)*a-t*b)| + a*|((v-u)*b+t*a)| := by
  have h := mul_nonneg (neg_nonneg.mpr ht) (sq_nonneg (a-b))
  have w := mul_nonneg (mul_nonneg hu ha) hb
  linarith [mul_le_mul_of_nonneg_left (le_abs_self ((u+v)*a-t*b)) hb,
    mul_le_mul_of_nonneg_left (neg_le_abs ((v-u)*b+t*a)) ha]

-- A two-radius test kills every third-shell term exactly.
theorem removeThird (first third : ℝ) :
    4/3*(first-third) - 1/6*(2*first-8*third) = first := by ring

theorem combineShells {ι : Type} [Fintype ι] (p q : ι → ℝ) :
    ∑ i, (4/3*(p i-q i) - 1/6*(2*p i-8*q i)) = ∑ i, p i := by
  exact Finset.sum_congr rfl fun i _ => removeThird (p i) (q i)

theorem filterCost (u v : ℝ) (hu : |u| ≤ 2) (hv : |v| ≤ 8) :
    |4/3*u - 1/6*v| ≤ 4 := by
  rw [abs_le] at *
  constructor <;> linarith

theorem remainder (r d s t h : ℝ) (hr : 1 ≤ r) (hd : 0 ≤ d) (hd' : d ≤ 1)
    (h1 : |s| ≤ 48*r*d) (h3 : |h| ≤ 384*r*d^2)
    (ht : |t| ≤ 6*d) : |s-t+h| ≤ 500*r*d := by
  have le := mul_le_mul_of_nonneg_left (show d^2 ≤ d by nlinarith) (show 0 ≤ r by linarith)
  have lt := mul_le_mul_of_nonneg_right hr hd
  rw [abs_le] at *
  constructor <;> linarith

theorem roundCost (x z : ℝ) (hn : |x-z| ≤ 1/2) (hz : |x-z| ≤ |x|) :
    (x-z)^2 ≤ |x|/2 ∧ |z| ≤ 2*|x| := by
  constructor
  · nlinarith [sq_abs (x-z), mul_le_mul_of_nonneg_left hn (abs_nonneg (x-z))]
  · have h := abs_sub_le x 0 (x-z)
    rw [sub_sub_cancel, sub_zero, zero_sub, abs_neg] at h
    linarith

theorem countBase :
    ((33/31:ℝ)*(33/32))^16 * 32 ≤ (137/100:ℝ)^16 ∧
    (137/100:ℝ)^2 ≤ 2*(98/100:ℝ)^2 ∧ (98/100:ℝ)^128 < 1/10 := by
  norm_num

theorem uncertainty (p q e : ℝ) (h : p+q ≤ 1+e) (he : e ≤ 1/10)
    (x y : ℝ) (hx : 1-p ≤ 40*x) (hy : 1-q ≤ 40*y) :
    1/100 ≤ x ∨ 1/100 ≤ y := by
  by_cases b : 1/100 ≤ x
  · exact Or.inl b
  · right; linarith

theorem band (h n w : ℝ) (hh : 0 < h) (hn : 7*h/8 ≤ n)
    (hw : 1/3 ≤ w) : 1/8 ≤ n*w/(2*h) := by
  rw [le_div_iff₀ (by positivity : 0 < 2*h)]
  nlinarith

theorem spectral (b d k a c : ℝ) (hb : 100000 ≤ b) (hk : 1000 ≤ k)
    (hd : 0 ≤ d) (hbk : b ≤ k) (ha : 1/100 ≤ a)
    (hcost : c^2 ≤ 2*b + k^2*d)
    (hflux : b*(a-10*d) ≤ c+1000*k*d) : 1 < k^2*d := by
  by_contra! h
  have hn : 0 ≤ b := by linarith
  have he : 1000*k*d ≤ 1 := by
    nlinarith [mul_le_mul_of_nonneg_right (show 1000*k ≤ k^2 by nlinarith) hd]
  have hp : b*d ≤ 1 := by
    nlinarith [mul_le_mul_of_nonneg_right (show b ≤ 1000*k by linarith) hd]
  have hc : b/200 < c := by nlinarith [mul_le_mul_of_nonneg_left ha hn]
  nlinarith [mul_le_mul_of_nonneg_left hb hn]

theorem physicalGap (k d m β : ℝ) (hk : 1000 ≤ k)
    (h : 1 < k^2*d) (hdef : d^2 = 2*(1-m*β)) :
    m*β < 1 - 1/(2*k^4) := by
  have hk0 : 0 < k := by linarith
  rw [lt_sub_comm, div_lt_iff₀ (by positivity : 0 < 2*k^4)]
  nlinarith [mul_le_mul_of_nonneg_right hdef.le (pow_nonneg hk0.le 4),
    mul_self_lt_mul_self (by norm_num : (0:ℝ) ≤ 1) h]

-- Scalar form of the two-projection inequality from ‖Pψ+Qψ‖².
theorem projection (p q e x y : ℝ) (he : 0 ≤ e)
    (hp : x^2 = p) (hq : y^2 = q)
    (hc : (p+q)^2 ≤ p+q+2*e*x*y) : p+q ≤ 1+e := by
  have h := mul_nonneg he (sq_nonneg (x-y))
  have h1 : (p+q)^2 ≤ (1+e)*(p+q) := by
    nlinarith [congrArg (fun z => e*z) hp, congrArg (fun z => e*z) hq]
  by_contra! h2
  nlinarith [mul_pos (sub_pos.mpr h2) (show 0 < p+q by linarith)]

theorem diagonalEstimate (b d k a c diag flux b₂ r : ℝ)
    (hb : 0 ≤ b) (hd : 0 ≤ d)
    (h1 : a-10*d ≤ diag) (h2 : |flux| ≤ 500*r*d)
    (h3 : |b₂| * r ≤ 2*k) (h4 : b*diag+b₂*flux ≤ c) :
    b*(a-10*d) ≤ c+1000*k*d := by
  have h5 := mul_le_mul_of_nonneg_left h2 (abs_nonneg b₂)
  have h6 := mul_le_mul_of_nonneg_right h3 hd
  have h7 := neg_le_abs (b₂*flux)
  rw [abs_mul] at h7
  linarith [mul_le_mul_of_nonneg_left h1 hb]

theorem jointGap (p q e x y b d k a a' c c' m β : ℝ)
    (he : 0 ≤ e) (he' : e ≤ 1/10)
    (hp : x^2 = p) (hq : y^2 = q)
    (hc : (p+q)^2 ≤ p+q+2*e*x*y)
    (ha : 1-p ≤ 40*a) (ha' : 1-q ≤ 40*a')
    (hb : 100000 ≤ b) (hk : 1000 ≤ k) (hd : 0 ≤ d) (hbk : b ≤ k)
    (hcost : c^2 ≤ 2*b + k^2*d) (hcost' : c'^2 ≤ 2*b + k^2*d)
    (hf : d ≤ 1 → b*(a-10*d) ≤ c+1000*k*d)
    (hf' : d ≤ 1 → b*(a'-10*d) ≤ c'+1000*k*d)
    (hdef : d^2 = 2*(1-m*β)) : m*β < 1 - 1/(2*k^4) := by
  apply physicalGap k d m β hk _ hdef
  by_cases hd1 : d ≤ 1
  · rcases uncertainty p q e (projection p q e x y he hp hq hc) he' a a' ha ha' with h|h
    · exact spectral b d k a c hb hk hd hbk h hcost (hf hd1)
    · exact spectral b d k a' c' hb hk hd hbk h hcost' (hf' hd1)
  · replace hd1 := lt_of_not_ge hd1
    nlinarith [mul_le_mul_of_nonneg_left hd1.le (sq_nonneg k)]

theorem jointExample :
    (0+0:ℝ)^2 ≤ 0+0+2*(1/10)*0*0 ∧ (1:ℝ)-0 ≤ 40*1 ∧
    (100000:ℝ) ≤ 200000 ∧ (1:ℝ)^2 ≤ 2*100000+200000^2*1 ∧
    (100000:ℝ)*(1-10*1) ≤ 1+1000*200000*1 ∧
    (1:ℝ)^2 = 2*(1-1*(1/2)) := by norm_num

theorem entropyComparison (β m L D t c : ℝ) 
    (hu : (β-m)^2 ≤ 4*L^2*D) (hd : D ≤ c*t)
    (ht : β^2 ≤ L^2*(1-t)) (hc : 0 ≤ c) :
    ((1+4*c)*β-m)^2 ≤ 4*c*((1+4*c)*L^2-m^2) := by
  have h : (β-m)^2 ≤ 4*c*(L^2-β^2) := by
    nlinarith [mul_le_mul_of_nonneg_left hd (sq_nonneg L),
      mul_le_mul_of_nonneg_left ht hc]
  nlinarith [mul_le_mul_of_nonneg_left h (show 0 ≤ 1+4*c by linarith)]

theorem negativeSquares (β m : ℝ) (hm : m ≤ 0.798)
    (h : m ≤ β → (β-m)^2 ≤ 4*0.694*(1-β^2)) : β < 0.9932 := by
  by_contra! hn
  have h1 := h (by linarith)
  nlinarith [mul_self_le_mul_self (show (0:ℝ) ≤ 0.9932-0.798 by norm_num)
    (show 0.9932-0.798 ≤ β-m by linarith)]

end Rigidity
#print axioms Rigidity.collision
#print axioms Rigidity.repaired
#print axioms Rigidity.orbit
#print axioms Rigidity.wrongSign
#print axioms Rigidity.removeThird
#print axioms Rigidity.combineShells
#print axioms Rigidity.filterCost
#print axioms Rigidity.remainder
#print axioms Rigidity.roundCost
#print axioms Rigidity.countBase
#print axioms Rigidity.uncertainty
#print axioms Rigidity.band
#print axioms Rigidity.spectral
#print axioms Rigidity.physicalGap
#print axioms Rigidity.projection
#print axioms Rigidity.diagonalEstimate
#print axioms Rigidity.jointGap
#print axioms Rigidity.jointExample
#print axioms Rigidity.entropyComparison
#print axioms Rigidity.negativeSquares
