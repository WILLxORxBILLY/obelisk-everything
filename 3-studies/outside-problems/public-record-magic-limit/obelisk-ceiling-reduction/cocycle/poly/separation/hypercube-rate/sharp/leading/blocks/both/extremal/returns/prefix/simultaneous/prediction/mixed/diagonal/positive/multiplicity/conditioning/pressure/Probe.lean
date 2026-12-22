import Obelisk
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
open Finset
noncomputable section
namespace Pressure
variable {I J : Type} [Fintype I] [Fintype J]

/-- A directed field can use a completion. The added even part
cancels exactly upon summing both orientations of a flip. -/
theorem complete (flip : I ≃ I) (field desired edge : I → ℝ)
    (sym : ∀ i, edge (flip i) = edge i)
    (odd : ∀ i, field i + field (flip i) = 2*desired i) :
    ∑ i, field i * edge i = ∑ i, desired i * edge i := by
  have re := Equiv.sum_comp flip (fun i => field i * edge i)
  have term (i : I) : field i * edge i + field (flip i) * edge (flip i) =
      2*(desired i * edge i) := by rw [sym, ← add_mul, odd, mul_assoc]
  have z := sum_congr (s₁:=univ) rfl (fun i _ => term i)
  rw [sum_add_distrib, ← mul_sum] at z
  linarith

theorem peak (x : ℝ) : x ≤ Real.exp (x-1) := by
  linarith [Real.add_one_le_exp (x-1)]

/-- h is log(q/p), L is the logarithmic mean of 1 and exp(h). -/
theorem logMeanYoung {h L y : ℝ} (pos : 0 ≤ L) (hy : 0 ≤ y)
    (id : h*L = Real.exp h - 1)
    (low : h ≤ 0 → L ≤ 1)
    (high : 0 ≤ h → L ≤ Real.exp h) :
    y*L ≤ Real.exp h + Real.exp (y-1) := by
  rcases le_total h 0 with l | l
  · nlinarith [mul_le_mul_of_nonneg_left (low l) hy, peak y, Real.exp_pos h]
  by_cases w : y ≤ h
  · linarith [mul_le_mul_of_nonneg_right w pos, Real.exp_pos (y-1)]
  have a := mul_le_mul_of_nonneg_left (high l) (sub_nonneg.mpr (le_of_not_ge w))
  have b := mul_le_mul_of_nonneg_right (peak (y-h)) (Real.exp_pos h).le
  rw [← Real.exp_add, show y-h-1+h = y-1 by ring] at b
  linarith

theorem genuineMean {h L : ℝ} (id : h*L = Real.exp h - 1)
    (eq : h = 0 → L = 1) :
    (h ≤ 0 → L ≤ 1) ∧ (0 ≤ h → L ≤ Real.exp h) := by
  constructor
  · intro u
    rcases u.eq_or_lt with e|e
    · exact (eq e).le
    · nlinarith [Real.add_one_le_exp h]
  · intro u
    rcases u.eq_or_lt with e|e
    · simp [eq e.symm, e.symm]
    · have hh := mul_le_mul_of_nonneg_right (Real.add_one_le_exp (-h)) (Real.exp_pos h).le
      rw [← Real.exp_add, neg_add_cancel, Real.exp_zero] at hh
      nlinarith

theorem directed {p q L x h : ℝ} (hp : 0 ≤ p) (hq : q = p*Real.exp h)
    (pos : 0 ≤ L) (id : h*L = Real.exp h - 1)
    (eq : h = 0 → L = 1) :
    x^2 * (p*L) ≤ 5/2 * (q + p*Real.exp ((2/5)*x^2-1)) := by
  have w := genuineMean id eq
  have z := logMeanYoung (y:=(2/5)*x^2) pos (by positivity) id w.1 w.2
  rw [hq]
  linarith [mul_le_mul_of_nonneg_left z hp]

theorem fieldBudget (cost tail flip : I → ℝ) (m : ℝ) (hm : 0 ≤ m)
    (one : ∀ i, cost i ≤ 5/2 * (flip i + tail i))
    (mass : ∑ i, flip i = m)
    (mgf : ∑ i, tail i ≤ (27/32)*m) :
    ∑ i, cost i ≤ (14/3)*m := by
  have h := sum_le_sum (s:=univ) fun i _ => one i
  rw [← mul_sum,sum_add_distrib,mass] at h
  linarith

theorem csBudget {a b c d e : ℝ}
    (ha : a^2 ≤ 2*d) (hb : b^2 ≤ (28/3)*c) (he : e = a+b) :
    e^2 ≤ (34/3)*(c+d) := by
  rw [he]
  nlinarith [sq_nonneg (14*a-3*b)]

theorem pressureRate {r x A d P l : ℝ}
    (hr : 1 ≤ r) (hx : x ≤ 1) (hA : 0 ≤ A) (hc : A ≤ 1)
    (energy : A*x^2 ≤ d)
    (gibbs : P = l-d-2*r*(1-x)) :
    P ≤ l-A := by
  nlinarith [mul_nonneg hA (sq_nonneg (1-x)),
    mul_nonneg (show 0 ≤ r-A by linarith) (sub_nonneg.mpr hx)]

theorem pressureSum (x : I → ℝ) (a b : ℝ) (s : Finset I)
    (h : ∀ i ∈ s, a ≤ x i) (hb : 0 ≤ b) :
    (s.card:ℝ)*Real.exp (b*(a-1)) ≤ ∑ i, Real.exp (b*(x i-1)) := by
  have u := sum_le_sum (s:=s) fun i hi => Real.exp_le_exp.mpr
    (mul_le_mul_of_nonneg_left (sub_le_sub_right (h i hi) 1) hb)
  rw [sum_const,nsmul_eq_mul] at u
  exact u.trans (sum_le_sum_of_subset_of_nonneg (subset_univ _)
    (fun i _ _ => (Real.exp_pos _).le))

omit [Fintype I] in
theorem spectralBin (d : I → ℝ) (s : Finset I) (a b : ℝ)
    (lo : ∀ i ∈ s, a ≤ d i) (hi : ∀ i ∈ s, d i ≤ b) :
    (s.card:ℝ)*Real.exp (-b) ≤ ∑ i ∈ s, Real.exp (-d i) ∧
    ∑ i ∈ s, Real.exp (-d i) ≤ (s.card:ℝ)*Real.exp (-a) := by
  have l := sum_le_sum (s:=s) fun i hi' => Real.exp_le_exp.mpr (neg_le_neg (hi i hi'))
  have u := sum_le_sum (s:=s) fun i hi' => Real.exp_le_exp.mpr (neg_le_neg (lo i hi'))
  rw [sum_const,nsmul_eq_mul] at l u
  exact ⟨l,u⟩
theorem repair {X Y : Type} (f : X → Y) (x y : X) (s : X → Bool)
    (same : f x = f y) (diff : s x ≠ s y) :
    (¬ ∃ g : {v // ∃ z, f z = v} → Bool, ∀ z, g ⟨f z,z,rfl⟩ = s z) ∧
    (∃ g : {v // ∃ z, (f z,s z) = v} → Bool, ∀ z, g ⟨(f z,s z),z,rfl⟩ = s z) := by
  constructor
  · intro h
    exact diff ((Obelisk.recovery_iff_constant_on_fibres f s).mp h x y same)
  · exact ⟨fun z => z.val.2, fun _ => rfl⟩


theorem paidCS (a b : I → ℝ) {c d : ℝ} (h : ∑ i, a i ^ 2 ≤ c) (k : ∑ i, b i ^ 2 ≤ d) :
    (∑ i, a i * b i)^2 ≤ c*d := by
  have z : 0 ≤ ∑ i, a i^2 := by positivity
  exact (sum_mul_sq_le_sq_mul_sq univ a b).trans
    (mul_le_mul h k (by positivity) (z.trans h))

theorem entropicEnergy (predictor overlap noise scaled : I → ℝ)
    {c d e : ℝ} (hp : ∑ i, predictor i^2 ≤ 2*d)
    (ho : ∑ i, overlap i^2 ≤ 1) (hn : ∑ i, noise i^2 ≤ 14/3)
    (hs : ∑ i, scaled i^2 ≤ 2*c)
    (link : e = (∑ i, predictor i * overlap i) + ∑ i, noise i * scaled i) :
    e^2 ≤ (34/3)*(c+d) := by
  apply csBudget _ _ link
  · simpa using paidCS _ _ hp ho
  · linarith [paidCS _ _ hn hs]

theorem extensive {r E u c d L P : ℝ} (hr : 1 ≤ r) (h : E ≤ 1)
    (scale : u^2 ≤ 1)
    (budget : (u*E)^2 ≤ (34/3)*(c+d))
    (variational : P = L-(c+d)-2*r*(1-E)) :
    P ≤ L-(3/34)*u^2 := by
  apply pressureRate hr h (by positivity) (by linarith) _ variational
  rw [mul_pow] at budget
  linarith

theorem pointwise (x y v : ℝ) (hx : 0 < x) (hv : v^2 ≤ x*y) :
    (v / Real.sqrt x)^2 ≤ y := by
  rw [div_pow,Real.sq_sqrt hx.le,div_le_iff₀ hx,mul_comm y]
  exact hv

theorem filterDeviation (exact approx : I → ℝ) (e : ℝ)
    (h : ∀ i, |exact i - approx i| ≤ e) :
    |(∑ i, exact i) - ∑ i, approx i| ≤ (Fintype.card I : ℝ)*e := by
  rw [← sum_sub_distrib]
  have a := sum_le_sum (s:=univ) fun i _ => h i
  rw [sum_const,card_univ,nsmul_eq_mul] at a
  exact (abs_sum_le_sum_abs _ _).trans a



theorem halfRow {h x L p q : ℝ} (hp : 0 ≤ p) (hq : q = p*Real.exp h)
    (pos : 0 ≤ L) (id : h*L = Real.exp h - 1)
    (eq : h = 0 → L = 1) :
    x^2 * (p*L) ≤ 5/4 * (q + p*Real.exp ((4/5)*x^2-1)) := by
  have w := genuineMean id eq
  have z := logMeanYoung (y:=(4/5)*x^2) pos (by positivity) id w.1 w.2
  rw [hq]
  linarith [mul_le_mul_of_nonneg_left z hp]

theorem halfBudget (cost tail flip : I → ℝ) (m : ℝ) (hm : 0 ≤ m)
    (one : ∀ i, cost i ≤ 5/4 * (flip i + tail i))
    (mass : ∑ i, flip i = m)
    (mgf : ∑ i, tail i ≤ (27/32)*m) :
    ∑ i, cost i ≤ (7/3)*m := by
  have h := sum_le_sum (s:=univ) fun i _ => one i
  rw [← mul_sum,sum_add_distrib,mass] at h
  linarith

theorem sweepEnergy (predictor overlap noise scaled : I → ℝ)
    {c d e : ℝ} (hp : ∑ i, predictor i^2 ≤ 2*d)
    (ho : ∑ i, overlap i^2 ≤ 1) (hn : ∑ i, noise i^2 ≤ 7/3)
    (hs : ∑ i, scaled i^2 ≤ 2*c)
    (link : e = (∑ i, predictor i * overlap i) + ∑ i, noise i * scaled i) :
    e^2 ≤ (20/3)*(c+d) := by
  let a := ∑ i, predictor i * overlap i
  let b := ∑ i, noise i * scaled i
  have h : a^2 ≤ 2*d := by simpa [a] using paidCS _ _ hp ho
  have u : b^2 ≤ (7/3)*(2*c) := paidCS _ _ hn hs
  change e = a+b at link
  rw [link]
  nlinarith [sq_nonneg (7*a-3*b)]

theorem sweepRate {r E u c d L P : ℝ} (hr : 1 ≤ r) (h : E ≤ 1)
    (scale : u^2 ≤ 1)
    (budget : (u*E)^2 ≤ (20/3)*(c+d))
    (variational : P = L-(c+d)-2*r*(1-E)) :
    P ≤ L-(3/20)*u^2 := by
  apply pressureRate hr h (by positivity) (by linarith) _ variational
  rw [mul_pow] at budget
  linarith

theorem rowRecurrence (t a : ℝ) (u : ℕ)
    (h : a = (1-(1-2*t)^u)/2) :
    (1-t)*a+t*(1-a) = (1-(1-2*t)^(u+1))/2 := by
  rw [h,pow_succ]
  ring

theorem rowSize (t : ℝ) (u : ℕ) (h : 2*t ≤ 1) :
    (1-(1-2*t)^u)/2 ≤ 1/2 := by
  linarith [pow_nonneg (show 0 ≤ 1-2*t by linarith) u]

theorem binMax (weight : I → ℝ) (j : I) (non : ∀ i, 0 ≤ weight i)
    (big : ∀ i, weight i ≤ weight j) :
    weight j ≤ ∑ i, weight i ∧
    ∑ i, weight i ≤ (Fintype.card I:ℝ)*weight j := by
  constructor
  · exact single_le_sum (f:=weight) (fun i _ => non i) (mem_univ j)
  · simpa using sum_le_sum (s:=univ) (fun i _ => big i)

theorem tightYoung {h L y : ℝ} (hL : 0 ≤ L) (hy : 0 ≤ y)
    (id : h*L = Real.exp h - 1)
    (trap : 4*L ≤ (1 + Real.exp (h/2))^2) :
    y*L ≤ Real.exp h + (Real.exp y - 1)/4 := by
  have sq : Real.exp (h/2)^2 = Real.exp h := by
    rw [sq, ← Real.exp_add, show h/2+h/2=h by ring]
  rcases le_total y 2 with small | big
  · have u := mul_le_mul_of_nonneg_left trap hy
    have t := mul_le_mul_of_nonneg_right small (Real.exp_pos h).le
    rw [← sq] at t ⊢
    linarith [sq_nonneg (y-2*Real.exp (h/2)), Real.quadratic_le_exp_of_nonneg hy]
  by_cases z : y ≤ h
  · linarith [mul_le_mul_of_nonneg_right z hL, Real.one_le_exp hy]
  have ar : 2*L ≤ 1+Real.exp h := by
    nlinarith [sq_nonneg (1-Real.exp (h/2))]
  have u := mul_le_mul_of_nonneg_left ar (sub_nonneg.mpr (le_of_not_ge z))
  have e : 8/3 ≤ Real.exp 1 := by linarith [Real.exp_one_gt_d9]
  have v := mul_le_mul_of_nonneg_right (peak (y-h)) (Real.exp_pos h).le
  rw [← Real.exp_add, show y-h-1+h=y-1 by ring] at v
  have w := mul_le_mul_of_nonneg_right e (Real.exp_pos (y-1)).le
  rw [← Real.exp_add, show 1+(y-1)=y by ring] at w
  have e2 : 8 ≤ Real.exp (9/4) := by
    rw [show (9:ℝ)/4=1+1+1/4 by norm_num,Real.exp_add,Real.exp_add]
    have t := mul_self_le_mul_self (by norm_num : (0:ℝ) ≤ 8/3) e
    linarith [mul_le_mul t (show (5:ℝ)/4 ≤ Real.exp (1/4) by
      linarith [Real.add_one_le_exp (1/4)]) (by norm_num) (by positivity)]
  have w2 := mul_le_mul e2 (Real.add_one_le_exp (y-9/4)) (by linarith) (by positivity)
  rw [← Real.exp_add, show 9/4+(y-9/4)=y by ring] at w2
  rcases le_total 0 h with a|a
  · linarith
  · have hh := mul_le_mul_of_nonneg_left ar hy
    linarith [mul_le_mul_of_nonneg_left (Real.exp_le_one_iff.mpr a)
      (show 0 ≤ y-2 by linarith)]

theorem tightBudget (cost tail flip mass : I → ℝ) (m : ℝ)
    (one : ∀ i, cost i ≤ 4/3 * (flip i + (tail i-mass i)*(1/4)))
    (norm : ∑ i, flip i = m) (norm' : ∑ i, mass i = m)
    (mgf : ∑ i, tail i ≤ 2*m) :
    ∑ i, cost i ≤ (5/3)*m := by
  have h := sum_le_sum (s:=univ) fun i _ => one i
  rw [← mul_sum,sum_add_distrib,← sum_mul,sum_sub_distrib,norm,norm'] at h
  linarith

theorem tightEnergy (predictor overlap noise scaled : I → ℝ)
    {c d e : ℝ} (hp : ∑ i, predictor i^2 ≤ 2*d)
    (ho : ∑ i, overlap i^2 ≤ 1) (hn : ∑ i, noise i^2 ≤ 5/3)
    (hs : ∑ i, scaled i^2 ≤ 2*c)
    (link : e = (∑ i, predictor i * overlap i) + ∑ i, noise i * scaled i) :
    e^2 ≤ (16/3)*(c+d) := by
  let a := ∑ i, predictor i * overlap i
  let b := ∑ i, noise i * scaled i
  have h : a^2 ≤ 2*d := by simpa [a] using paidCS _ _ hp ho
  have u : b^2 ≤ (5/3)*(2*c) := paidCS _ _ hn hs
  change e = a+b at link
  rw [link]
  nlinarith [sq_nonneg (5*a-3*b)]

theorem tightRate {r E u c d L P : ℝ} (hr : 1 ≤ r) (h : E ≤ 1)
    (scale : u^2 ≤ 1)
    (budget : (u*E)^2 ≤ (16/3)*(c+d))
    (variational : P = L-(c+d)-2*r*(1-E)) :
    P ≤ L-(3/16)*u^2 := by
  apply pressureRate hr h (by positivity) (by linarith) _ variational
  rw [mul_pow] at budget
  linarith


/-- All nonnegative deficits are covered by active windows,
or by a region of total thermal weight at most one. -/
theorem mesh [DecidableEq J] (weight : I → ℝ) (cell : I → J)
    (a : J → ℝ) (U : ℝ)
    (upper : ∀ i, weight i ≤ Real.exp (-a (cell i)))
    (counts : ∀ j, ((univ.filter fun i => cell i = j).card : ℝ) ≤ Real.exp (a j + U))
    :
    (∑ i, weight i) ≤ (Fintype.card J : ℝ) * Real.exp U := by
  have one (j : J) : ∑ i ∈ univ.filter (fun i => cell i = j), weight i ≤ Real.exp U := by
    have h := sum_le_sum (s:=univ.filter fun i => cell i = j) (fun i hi =>
      show weight i ≤ Real.exp (-a j) from (by
        have eq := (mem_filter.mp hi).2
        simpa [eq] using upper i))
    rw [sum_const,nsmul_eq_mul] at h
    apply h.trans
    have z := mul_le_mul_of_nonneg_right (counts j) (Real.exp_pos (-a j)).le
    rw [← Real.exp_add, show a j+U+ -a j = U by ring] at z
    exact z
  have t := sum_le_sum (s:=univ) (fun j _ => one j)
  rw [sum_const,card_univ,nsmul_eq_mul, sum_fiberwise _ cell] at t
  exact t

theorem hiddenSquare (x h : ℝ) (hx : 0 < x) (hh : 0 < h) (tiny : h < x) :
    ∃ z : ℝ, x-h < z ∧ z < x+h ∧ (x-h)^2 + (x+h)^2 = 2*z^2 := by
  refine ⟨Real.sqrt (x^2+h^2), ?_, ?_, ?_⟩
  all_goals
    have q := Real.sq_sqrt (show 0 ≤ x^2+h^2 by positivity)
    have t := Real.sqrt_nonneg (x^2+h^2)
    nlinarith [mul_pos hx hh]

theorem hiddenGain (d w k : ℝ)
    (mass : 1/4 ≤ k * Real.exp (-d))
    {z : ℝ} (hz : z ≤ d-w) :
    Real.exp w / 4 ≤ k * Real.exp (-z) := by
  have hk : 0 ≤ k := by
    by_contra! h
    linarith [mul_neg_of_neg_of_pos h (Real.exp_pos (-d))]
  have u := mul_le_mul_of_nonneg_right mass (Real.exp_pos w).le
  rw [mul_assoc, ← Real.exp_add] at u
  linarith [mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr
    (show -d+w ≤ -z by linarith)) hk]

end Pressure
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms Pressure.complete
#print axioms Pressure.peak
#print axioms Pressure.logMeanYoung
#print axioms Pressure.genuineMean
#print axioms Pressure.directed
#print axioms Pressure.fieldBudget
#print axioms Pressure.csBudget
#print axioms Pressure.pressureRate
#print axioms Pressure.pressureSum
#print axioms Pressure.spectralBin
#print axioms Pressure.repair
#print axioms Pressure.paidCS
#print axioms Pressure.entropicEnergy
#print axioms Pressure.extensive
#print axioms Pressure.pointwise
#print axioms Pressure.filterDeviation
#print axioms Pressure.halfRow
#print axioms Pressure.halfBudget
#print axioms Pressure.sweepEnergy
#print axioms Pressure.sweepRate
#print axioms Pressure.rowRecurrence
#print axioms Pressure.rowSize
#print axioms Pressure.binMax
#print axioms Pressure.tightYoung
#print axioms Pressure.tightBudget
#print axioms Pressure.tightEnergy
#print axioms Pressure.tightRate
#print axioms Pressure.mesh
#print axioms Pressure.hiddenSquare
#print axioms Pressure.hiddenGain
