import Obelisk
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
open Finset Real
noncomputable section
namespace Sector

-- Project a real polynomial by independent sign flips. An involution
-- reversing each nontrivial character suffices.
variable {G W I : Type} [Fintype G] [Fintype W] [Fintype I]

theorem reversed (f : G → ℝ) (flip : Equiv.Perm G)
    (odd : ∀ g, f (flip g) = -f g) : ∑ g, f g = 0 := by
  have h := Equiv.sum_comp flip f
  simp_rw [odd, sum_neg_distrib] at h
  linarith

theorem projector (c : W → ℝ) (χ : W → G → ℝ) (good : W → Prop)
    [DecidablePred good]
    (trivial : ∀ w, good w → ∀ g, χ w g = 1)
    (flip : ∀ w, ¬ good w → ∃ e : Equiv.Perm G, ∀ g, χ w (e g) = -χ w g) :
    (∑ g, ∑ w, c w * χ w g) =
      (Fintype.card G : ℝ) * ∑ w, if good w then c w else 0 := by
  rw [sum_comm, mul_sum]
  refine sum_congr rfl fun w _ => ?_
  rw [← mul_sum]
  by_cases h : good w
  · simp [trivial w h, h, mul_comm]
  · obtain ⟨e, he⟩ := flip w h
    simp [reversed (χ w) e he,h]

-- No positivity of individual histogram coefficients is assumed.
theorem singleType (c : I → ℝ) [Nonempty I] (A L : ℝ)
    (mass : L ≤ A * ∑ i, c i) (pos : 0 ≤ A) :
    ∃ i, L ≤ A * ((Fintype.card I : ℝ) * c i) := by
  obtain ⟨i, _, hi⟩ := exists_max_image univ c univ_nonempty
  refine ⟨i,mass.trans (mul_le_mul_of_nonneg_left ?_ pos)⟩
  simpa using (sum_le_sum (s := univ) (f := c) (g := fun _ => c i) fun j hj => hi j hj)

theorem momentSqueeze (s : G → ℝ) (g : G) (top cost : ℝ)
    (hs : ∀ i, 0 ≤ s i) (witness : top ≤ cost * s g) (hc : 0 ≤ cost) :
    top ≤ cost * ∑ i, s i :=
  witness.trans (mul_le_mul_of_nonneg_left (single_le_sum (f:=s)
    (fun i _ => hs i) (mem_univ g)) hc)

theorem projectionCost (c : I → ℝ) [Nonempty I] (s : G → ℝ) (g : G)
    (top cost : ℝ) (hs : ∀ i, 0 ≤ s i) (witness : top ≤ cost * s g)
    (hc : 0 ≤ cost)
    (identity : ∑ i, s i = (Fintype.card G : ℝ) * ∑ i, c i) :
    ∃ j, top ≤ cost * (Fintype.card G : ℝ) * ((Fintype.card I : ℝ) * c j) := by
  have h := momentSqueeze s g top cost hs witness hc
  rw [identity, ← mul_assoc] at h
  exact singleType c _ _ h (by positivity)

theorem rateCost {t b l x : ℝ} (ht : 0 < t) (hb : 0 < b) (hl : 0 < l)
    (hx : 0 < x) (h : b ^ t ≤ l * x) :
    log b - log l / t ≤ log x / t := by
  have a := log_le_log (by positivity) h
  rw [log_rpow hb,log_mul hl.ne' hx.ne'] at a
  rw [sub_le_iff_le_add, ← add_div, le_div_iff₀ ht]
  linarith

-- Relative entropy bound from any strictly positive exposing response.
theorem supporting (p a b : I → ℝ) (ha : ∀ i, 0 < a i)
    (mass : ∑ i, p i = 1)
    (hd : ∑ i, p i * ((b i-a i)/a i) ≤ 0) :
    ∑ i, (p i/a i) * b i ≤ 1 := by
  have h (i : I) : p i * ((b i-a i)/a i) = (p i/a i)*b i - p i := by
    have := ha i
    field_simp
  simp_rw [h,sum_sub_distrib,mass] at hd
  linarith

theorem klLoss (p a : I → ℝ) (t c b : ℝ) (ht : 0 < t)
    (hc : 0 < c) (hb : 0 < b)
    (coeff : c * exp (t * ∑ i, p i * log (p i/a i)) ≤ b ^ t) :
    ∑ i, p i * log (p i/a i) ≤ log b - log c / t := by
  have h := log_le_log (by positivity) coeff
  rw [log_mul hc.ne' (exp_pos _).ne',log_exp,log_rpow hb] at h
  rw [le_sub_comm, div_le_iff₀ ht]
  linarith

theorem support (p a : I → ℝ) (m : ℝ) (hp : ∀ i, 0 < p i)
    (ha : ∀ i, 0 < a i) (norm : ∑ i, p i = 1)
    (mass : ∑ i, a i = m) (hm : 0 < m) :
    -log m ≤ ∑ i, p i * log (p i/a i) := by
  have h (i : I) : p i * (-log m) - p i * log (p i/a i) ≤ a i/m - p i := by
    have h₁ := hp i
    have h₂ := ha i
    have g := log_le_sub_one_of_pos (show 0 < a i / (p i*m) by positivity)
    rw [log_div h₂.ne' (by positivity), log_mul h₁.ne' hm.ne'] at g
    rw [log_div h₁.ne' h₂.ne']
    have h₃ : p i * (a i / (p i*m)) = a i / m := by field_simp
    linarith [mul_le_mul_of_nonneg_left g h₁.le]
  have t := sum_le_sum (s:=univ) fun i _ => h i
  have eq : ∑ i, a i/m = 1 := by simp only [div_eq_mul_inv, ← sum_mul, mass, mul_inv_cancel₀ hm.ne']
  rw [sum_sub_distrib, ← sum_mul, norm, sum_sub_distrib, eq, norm] at t
  linarith

-- The continuation quotient for a signed parity prefix.
variable {X Y : Type}
def response (mask : X → Y) (sg : X → ℤ) [DecidableEq Y] (x z : X) :=
  if mask x = mask z then sg x * sg z else 0

theorem profile [DecidableEq Y] (mask : X → Y) (sg : X → ℤ)
    (unit : ∀ x, sg x * sg x = 1) (x y : X) :
    response mask sg x = response mask sg y ↔
      (mask x,sg x) = (mask y,sg y) := by
  constructor
  · intro h
    have hz := congrFun h x
    by_cases k : mask y = mask x
    · simp [response,k,unit] at hz
      apply Prod.ext k.symm
      change sg x = sg y
      calc
        sg x = 1 * sg x := by ring
        _ = sg y * sg x * sg x := by rw [← hz]
        _ = sg y := by rw [mul_assoc,unit,mul_one]
    · simp [response,k,unit] at hz
  · intro h
    obtain ⟨a,b⟩ := Prod.mk.inj h
    funext z
    simp [response,a,b]

theorem minimal [DecidableEq Y] (mask : X → Y) (sg : X → ℤ)
    (unit : ∀ x, sg x * sg x = 1) {R : Type} (read : X → R) :
    (∃ d : {r // ∃ x, read x = r} → X → ℤ, ∀ x,
      d ⟨read x,x,rfl⟩ = response mask sg x) ↔
      ∀ x y, read x = read y → (mask x,sg x) = (mask y,sg y) := by
  rw [Obelisk.recovery_iff_constant_on_fibres read (response mask sg)]
  simp only [profile mask sg unit]

theorem exchange {A : Type} [Ring A] (x y : A) (hx : x*x = 1) (hy : y*y = 1)
    (h : x*y = -(y*x)) : x*y*x*y = -1 := by
  calc
    _ = -(y*(x*x)*y) := by rw [h]; simp [mul_assoc]
    _ = _ := by rw [hx,mul_one,hy]

end Sector

namespace Sector

-- A list of the largest s phase cosines receives at most half the response.
theorem phasePrice {b c u v z : ℝ} (hc : 0 ≤ c) (h1 : c ≤ 1)
    (total : u+v ≤ b) (small : 2*u ≤ b) (projection : z ≤ u+c*v) :
    z ≤ b*((1+c)/2) := by
  linarith [mul_le_mul_of_nonneg_left total hc,
    mul_le_mul_of_nonneg_left small (sub_nonneg.mpr h1)]

theorem smallMass {b u : ℝ} (hb : 0 < b) (prod : 1 ≤ Real.exp 1 * b^2)
    (rms : 32 * u^2 ≤ Real.exp 1) (e : Real.exp 1 < 2.8) : 2*u ≤ b := by
  have l : 1 ≤ 2.8*b^2 := prod.trans (mul_le_mul_of_nonneg_right e.le (sq_nonneg b))
  nlinarith

theorem phasePower (x t : ℝ) (hx : 0 < x) (pt : 0 ≤ t) :
    x ^ t ≤ Real.exp (t*(x-1)) := by
  rw [Real.rpow_def_of_pos hx]
  apply Real.exp_le_exp.mpr
  linarith [mul_le_mul_of_nonneg_left (Real.log_le_sub_one_of_pos hx) pt]

theorem selected (s : Finset I) (d : I → ℝ) (a t : ℝ)
    (order : ∀ i ∈ s, d i ≤ a) (size : 0 < (s.card : ℝ)) (pt : 0 ≤ t) :
    Real.exp (-(t*a)/2) ≤ ∏ i ∈ s, Real.exp (-(t*d i)/(2*s.card)) := by
  rw [← Real.exp_sum,Real.exp_le_exp]
  have m : ∑ _i ∈ s, (-(t*a)/(2*(s.card : ℝ))) = -(t*a)/2 := by
    rw [sum_const, nsmul_eq_mul]
    field_simp
  rw [← m]
  refine sum_le_sum fun i hi => div_le_div_of_nonneg_right ?_ (by positivity)
  exact neg_le_neg (mul_le_mul_of_nonneg_left (order i hi) pt)

theorem pressureLower {v p x h : ℝ} (hv : 0 < v) (hp : 0 < p)
    (hx : 0 < x) (hh : 0 < h)
    (estimate : x ^ (2*p*v) ≤ h * (20 / Real.sqrt p) ^ (v/32)) :
    (Real.log p - 2*Real.log 20)/(128*p) - Real.log h/(2*p*v) ≤ -Real.log x := by
  have k := Real.log_le_log (by positivity) estimate
  rw [Real.log_rpow hx,Real.log_mul hh.ne' (by positivity),Real.log_rpow (by positivity),
    Real.log_div (by norm_num) (by positivity),Real.log_sqrt hp.le] at k
  field_simp
  linarith

end Sector

namespace Sector
open Filter Topology

theorem tightOrder (d gap : ℕ → ℝ) (a b : ℝ) (ha : 0 < a)
    (d0 : ∀ n, 0 ≤ d n) (lo : ∀ᶠ n in atTop, a*d n ≤ gap n)
    (hi : ∀ᶠ n in atTop, gap n ≤ b*d n) :
    Tendsto gap atTop (𝓝 0) ↔ Tendsto d atTop (𝓝 0) := by
  constructor
  · intro h
    have g : Tendsto (fun n => gap n / a) atTop (𝓝 0) := by
      simpa using h.div_const a
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds g
      (Eventually.of_forall d0) ?_
    filter_upwards [lo] with n hn
    exact (le_div_iff₀ ha).mpr (by rw [mul_comm]; exact hn)
  · intro h
    have g : Tendsto (fun n => b*d n) atTop (𝓝 0) := by
      simpa using h.const_mul b
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds g ?_ hi
    filter_upwards [lo] with n hn
    exact le_trans (mul_nonneg ha.le (d0 n)) hn

theorem phaseSeparation (s : Bool) :
    (if s then (2:ℤ) else 6) = 2 ↔ s = true := by cases s <;> decide

theorem gaugeLoss {n m g a b : ℝ} (h : m+g ≤ n)
    (price : a ≤ (m+g)*Real.log 2 + b) :
    a ≤ n*Real.log 2 + b := by
  exact price.trans (by gcongr)

end Sector

namespace Sector
-- Divide the exact finite upper loss by the moment length.
theorem priceUpper {p v b c : ℝ} (hp : 0 < p) (hv : 0 < v) (hb : 0 < b)
    (hc : 0 < c) (cost : b ^ (2*p*v) ≤ (2 * Real.exp 1 * (p+1)) ^ v * c) :
    Real.log b - Real.log c/(2*p*v) ≤ (Real.log 2+1+Real.log (p+1))/(2*p) := by
  have h := Real.log_le_log (by positivity) cost
  rw [Real.log_rpow hb,Real.log_mul (by positivity) hc.ne',Real.log_rpow (by positivity),
    Real.log_mul (by positivity) (by positivity),Real.log_mul (by positivity) (by positivity),
    Real.log_exp] at h
  field_simp
  linarith

theorem momentPairs {I G : Type} [Fintype I] [Fintype G] [DecidableEq I]
    (u : I → ℝ) (χ : I → G → ℝ)
    (orth : ∀ i j, ∑ g, χ i g * χ j g = if i = j then (Fintype.card G : ℝ) else 0) :
    ∑ g, (∑ i, u i * χ i g)^2 = (Fintype.card G : ℝ) * ∑ i, (u i)^2 := by
  simp_rw [sq,sum_mul_sum]
  rw [sum_comm, mul_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [sum_comm]
  have hh (j : I) : ∑ g, u i * χ i g * (u j * χ j g) =
      u i * u j * (if i = j then (Fintype.card G : ℝ) else 0) := by
    rw [← orth i j, mul_sum]
    refine sum_congr rfl fun g _ => ?_
    ring
  simp_rw [hh]
  simp [mul_ite, mul_comm]

end Sector
#print axioms Sector.reversed
#print axioms Sector.projector
#print axioms Sector.singleType
#print axioms Sector.momentSqueeze
#print axioms Sector.projectionCost
#print axioms Sector.rateCost
#print axioms Sector.supporting
#print axioms Sector.klLoss
#print axioms Sector.support
#print axioms Sector.profile
#print axioms Sector.minimal
#print axioms Sector.exchange
#print axioms Sector.phasePrice
#print axioms Sector.smallMass
#print axioms Sector.phasePower
#print axioms Sector.selected
#print axioms Sector.pressureLower
#print axioms Sector.tightOrder
#print axioms Sector.phaseSeparation
#print axioms Sector.gaugeLoss
#print axioms Sector.priceUpper
#print axioms Sector.momentPairs
