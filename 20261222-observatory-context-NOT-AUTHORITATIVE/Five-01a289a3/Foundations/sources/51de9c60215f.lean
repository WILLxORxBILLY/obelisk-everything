import Obelisk.Recovery
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
namespace Peak
noncomputable section

theorem darkStep (s : ℝ) (hl : -11/100 ≤ s) (hu : s ≤ 0) :
    -11/100 ≤ (10*s-32)/(s+320) ∧ (10*s-32)/(s+320) ≤ 0 := by
  have hp : 0 < s+320 := by linarith
  rw [le_div_iff₀ hp, div_le_iff₀ hp]
  constructor <;> linarith

theorem darkProb (s : ℝ) (hl : -11/100 ≤ s) (hu : s ≤ 0) :
    3232^2*(1+s^2) ≤ 1/2000 * (207050*((10*s-32)^2+(s+320)^2)) := by
  nlinarith [mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ s+11/100 by linarith) hu]

theorem brightStep (t : ℝ) (hl : -1/250 ≤ t) (hu : t ≤ 0) :
    -1/250 ≤ (10*t-1)/(320+32*t) ∧ (10*t-1)/(320+32*t) ≤ 0 := by
  have hp : 0 < 320+32*t := by linarith
  rw [le_div_iff₀ hp, div_le_iff₀ hp]
  constructor <;> linarith

theorem brightProb (t : ℝ) (hl : -1/250 ≤ t) (hu : t ≤ 0) :
    493/1000 * (207050*(1+t^2)) ≤ (320+32*t)^2+(10*t-1)^2 := by
  nlinarith [mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ t+1/250 by linarith) hu]

theorem ratio (a b : ℝ) (ha : a ≤ 1/2000+1/5000) (hb : 493/1000-1/5000 ≤ b) :
    704*a ≤ b := by linarith

theorem productBound (a b : ℕ → ℝ) (ha : ∀ i, 0 ≤ a i)
    (h : ∀ i, 704*a i ≤ b i) (n : ℕ) :
    704^n * (∏ i ∈ Finset.range n, a i) ≤ ∏ i ∈ Finset.range n, b i := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ,Finset.prod_range_succ,Finset.prod_range_succ,mul_mul_mul_comm]
    exact mul_le_mul ih (h n) (mul_nonneg (by norm_num) (ha n))
      (Finset.prod_nonneg (fun i _ => (mul_nonneg (by norm_num) (ha i)).trans (h i)))

theorem supportGap (d b r : ℝ) (hb : 0 < b)
    (hr : r^2 * b ≤ d) : r ≤ Real.sqrt (d/b) := by
  exact Real.le_sqrt_of_sq_le ((le_div_iff₀ hb).mpr hr)

theorem balance (L X Y F G C J V : ℝ)
    (ident : (X+Y)/2 = 1-F+(C+J-G)/2) (hx : X ≤ L) (hy : Y ≤ L)
    (hf : F ≤ V) : 1-V+(C+J-G)/2 ≤ L := by linarith

theorem forceGain (L X Y F G C J V δ : ℝ)
    (ident : (X+Y)/2 = 1-F+(C+J-G)/2) (hx : X ≤ L) (hy : Y ≤ L)
    (hf : F ≤ V) (cap : L ≤ 1-δ) : 2*(δ-V) ≤ G-C-J := by linarith

theorem noExcess (L V G C J : ℝ) (h : 1-V+(C+J-G)/2 ≤ L)
    (ok : G ≤ C+J) : 1-V ≤ L := by linarith

theorem resetStep (z r : ℝ) (hz : 0 ≤ z) (hr : 0 ≤ r) (small : r ≤ 1/10000) :
    (1024*z+r)/(1-r) ≤ 1025*z+2*r := by
  rw [div_le_iff₀ (by linarith : 0 < 1-r)]
  nlinarith [mul_le_mul_of_nonneg_right small hz]

theorem available (n : ℕ) (z r : ℝ) (h : z ≤ r*(3*1025^n-1))
    (hr : 0 ≤ r) : 1025*z+2*r ≤ r*(3*1025^(n+1)-1) := by
  rw [pow_succ]
  nlinarith

theorem safety (m : ℕ) (r z : ℝ) (hr : 0 < r)
    (set : r*(3*1025^m)=1/5000) (h : z ≤ r*(3*1025^m-1)) :
    z < 1/5000 := by linarith

theorem odds (z r p q : ℝ) (hz : 0 ≤ z) (hr : 0 ≤ r) (hp : 0 < p)
    (small : r ≤ 1/10000) (ratio : q ≤ 1024*p) :
    (z*q/p+r)/(1-r) ≤ 1025*z+2*r := by
  apply le_trans _ (resetStep z r hz hr small)
  apply div_le_div_of_nonneg_right _ (by linarith)
  apply add_le_add_left
  rw [div_le_iff₀ hp]
  nlinarith [mul_le_mul_of_nonneg_left ratio hz]

theorem resetPath (z : ℕ → ℝ) (r : ℝ) (m : ℕ) (hr : 0 < r)
    (set : r*(3*1025^m)=1/5000) (start : z 0 ≤ 2*r)
    (step : ∀ n, n < m → z (n+1) ≤ 1025*z n+2*r) :
    ∀ n, n ≤ m → z n < 1/5000 := by
  have grow (i : ℕ) (hi : i ≤ m) : z i ≤ r*(3*1025^i-1) := by
    induction i with
    | zero => norm_num; linarith
    | succ i ih =>
      exact (step i hi).trans (available i (z i) r (ih (Nat.le_of_succ_le hi)) hr.le)
  intro n h
  apply safety m r (z n) hr set
  apply (grow n h).trans
  have k : (1025:ℝ)^n ≤ 1025^m := pow_le_pow_right₀ (by norm_num) h
  exact mul_le_mul_of_nonneg_left (by linarith) hr.le
end
end Peak
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Peak.darkStep
#print axioms Peak.darkProb
#print axioms Peak.brightStep
#print axioms Peak.brightProb
#print axioms Peak.ratio
#print axioms Peak.productBound
#print axioms Peak.supportGap
#print axioms Peak.balance
#print axioms Peak.forceGain
#print axioms Peak.noExcess
#print axioms Peak.resetStep
#print axioms Peak.available
#print axioms Peak.safety
#print axioms Peak.odds
#print axioms Peak.resetPath
