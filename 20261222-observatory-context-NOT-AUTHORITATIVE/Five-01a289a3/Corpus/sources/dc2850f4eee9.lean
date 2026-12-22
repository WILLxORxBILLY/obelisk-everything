import Obelisk.Recovery
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

namespace Horizon
noncomputable section
open Filter
def eta : ℝ := 1023/1025
def q (x : ℝ) := (1-eta^2)/(1-eta^2*x^2)
def qmax := q (8/17)
def threshold : ℝ := 235469025/946611076

theorem threshold_eq : qmax + 4*threshold = 1 := by
  norm_num [qmax,q,eta,threshold]

theorem cone (t : ℝ) (lo : -(1/4) ≤ t) (hi : t ≤ 1/4) :
    |2*t/(1+t^2)| ≤ 8/17 := by
  have a : 0 < 1+t^2 := by positivity
  rw [abs_le,le_div_iff₀ a,div_le_iff₀ a]
  constructor <;> nlinarith

theorem weight (x : ℝ) (h : |x| ≤ 8/17) : q x ≤ qmax := by
  have h' := abs_le.mp h
  have a : x^2 ≤ (8/17:ℝ)^2 := by nlinarith [h'.1,h'.2]
  unfold qmax q eta
  apply div_le_div_of_nonneg_left (by norm_num) (by linarith) (by linarith)

theorem backwards (x : ℝ) (h : |x| ≤ 8/17) :
    (1-eta^2)/(2*(1-eta*x)) + (1-eta^2)/(2*(1+eta*x)) = q x := by
  obtain ⟨l,r⟩ := abs_le.mp h
  have a : 0 < 1-eta*x := by unfold eta; linarith
  have b : 0 < 1+eta*x := by unfold eta; linarith
  have c : 0 < 1-eta^2*x^2 := by nlinarith [mul_pos a b]
  unfold q
  simp only [← mul_pow]
  have d : 0 < 1-(eta*x)^2 := by rw [mul_pow]; exact c
  field_simp
  ring

-- Sum of products of upper likelihoods on the inverse tree.
def tree {X : Type} (p : X → Fin 4 → ℝ) (next : X → Fin 4 → X)
    (e : ℝ) : ℕ → X → ℝ
  | 0, _ => 1
  | n+1, x => ∑ i, (p x i + e)*tree p next e n (next x i)

theorem treeBound {X : Type} (p : X → Fin 4 → ℝ) (next : X → Fin 4 → X)
    (e : ℝ) (he : 0 ≤ e) (hp : ∀ x i, 0 ≤ p x i) (cap : ∀ x, ∑ i, p x i ≤ qmax)
    (n : ℕ) (x : X) : tree p next e n x ≤ (qmax+4*e)^n := by
  induction n generalizing x with
  | zero => simp [tree]
  | succ n ih =>
    rw [tree,pow_succ']
    have a : 0 ≤ qmax := by norm_num [qmax,q,eta]
    calc
      _ ≤ ∑ i, (p x i + e)*(qmax+4*e)^n :=
        Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (ih _) (add_nonneg (hp _ _) he)
      _ ≤ _ := by
        rw [← Finset.sum_mul,Finset.sum_add_distrib]
        apply mul_le_mul_of_nonneg_right _ (by positivity)
        simpa using add_le_add_left (cap x) (4*e)

theorem vanishes (e : ℝ) (he : 0 ≤ e) (small : e < threshold) :
    Tendsto (fun n : ℕ => (qmax+4*e)^n) atTop (nhds 0) := by
  have a : 0 ≤ qmax := by norm_num [qmax,q,eta]
  exact tendsto_pow_atTop_nhds_zero_of_lt_one (by linarith) (by linarith [threshold_eq])

-- Exact full-rank root at a finite depth, prior to a causal tree of tests.
def radius (n : ℕ) : ℝ := ((1024:ℝ)^n-1)/(1024^n+1)
theorem finiteSlack (n : ℕ) : radius n < 1 := by
  unfold radius
  rw [div_lt_iff₀ (by positivity)]
  linarith

theorem stretch (n : ℕ) (a b : ℝ) (_hb : 0 < b) (ha : a ≤ 1024^n*b) :
    (a-b) ≤ radius n * (a+b) := by
  unfold radius
  rw [div_mul_eq_mul_div,le_div_iff₀ (by positivity)]
  nlinarith

theorem collision {X Y : Type} (f : X → Y) (p : X → ℝ)
    (x y : X) (eq : f x = f y) (gap : p y < p x) :
    ¬ ∃ d : {z // ∃ x, f x = z} → ℝ, ∀ x, d ⟨f x,x,rfl⟩ = p x := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => gap.ne (h x y eq).symm

theorem approx {X Y : Type} (f : X → Y) (p : X → ℝ) (d : Y → ℝ) (e : ℝ)
    (fit : ∀ x, |d (f x) - p x| ≤ e) (x y : X) (eq : f x = f y) :
    p x - p y ≤ 2*e := by
  have h := (abs_le.mp (fit x)).1
  rw [eq] at h
  linarith [(abs_le.mp (fit y)).2]

theorem binaryBudget (p e : ℝ) (lo : 0 < p) (hi : p < 1)
    (a : ℝ) (bound : p ≤ a) (ha : a ≤ 1/2) (heq : e = 1-p) :
    p*Real.log p + e*Real.log e ≥ a*Real.log a + (1-a)*Real.log (1-a) := by
  subst e
  have u (x y : ℝ) (hx : 0 < x) (hy : 0 < y) :
      x*Real.log y - x*Real.log x ≤ y-x := by
    have h := mul_le_mul_of_nonneg_left (Real.log_le_sub_one_of_pos (div_pos hy hx)) hx.le
    rw [Real.log_div hy.ne' hx.ne',mul_sub,mul_sub,mul_div_cancel₀ _ hx.ne'] at h
    linarith
  have a1 := u p a lo (by linarith)
  have a2 := u (1-p) (1-a) (by linarith) (by linarith)
  have lg := Real.log_le_log (show 0 < a by linarith) (show a ≤ 1-a by linarith)
  nlinarith [mul_le_mul_of_nonneg_left lg (sub_nonneg.mpr bound)]
-- q records a singular-value imbalance squared, a the moment.
theorem robust (m q a e : ℝ) (small : 8*e ≤ a) (hq : 0 ≤ q)
    (seed : a ≤ m + 6*e) (trace : a ≤ m*(1-q)+4*e*(1+q/2)) :
    a - 4*e ≤ m := by
  have u : 2*e ≤ m := by linarith
  nlinarith [mul_le_mul_of_nonneg_right u hq]

theorem harmonicBudget (s t e a : ℝ) (hs : 0 < s) (ht : 0 < t) (he : 0 ≤ e)
    (trace : a*(1/s+1/t)/2 ≤ 1 + 2*e*Real.sqrt (2*((1/s)^2+(1/t)^2))) :
    a ≤ ((s+t)/2)*(1-((s-t)/(s+t))^2) + 4*e*(1+((s-t)/(s+t))^2/2) := by
  let d := (s-t)/(s+t)
  have p : 0 < 1/s+1/t := by positivity
  have eq : (2*((1/s)^2+(1/t)^2)) = (1/s+1/t)^2*(1+d^2) := by
    dsimp [d]
    field_simp
    ring
  have aux : Real.sqrt (1+d^2) ≤ 1+d^2/2 := by
    have q := Real.sq_sqrt (show 0 ≤ 1+d^2 by positivity)
    nlinarith [sq_nonneg (d^2),sq_nonneg d]
  rw [eq,Real.sqrt_mul (sq_nonneg _),Real.sqrt_sq p.le] at trace
  have scale : (s+t)/2*(1-d^2)*(1/s+1/t)=2 := by
    dsimp [d]
    field_simp
    ring
  apply le_of_mul_le_mul_right _ p
  change a * _ ≤ ((s+t)/2*(1-d^2)+4*e*(1+d^2/2)) * _
  linarith [mul_le_mul_of_nonneg_left aux (mul_nonneg he p.le)]

end
end Horizon
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Horizon.threshold_eq
#print axioms Horizon.cone
#print axioms Horizon.weight
#print axioms Horizon.backwards
#print axioms Horizon.treeBound
#print axioms Horizon.vanishes
#print axioms Horizon.finiteSlack
#print axioms Horizon.stretch
#print axioms Horizon.collision
#print axioms Horizon.approx
#print axioms Horizon.binaryBudget
#print axioms Horizon.robust
#print axioms Horizon.harmonicBudget

theorem Horizon.repair {X Y Z : Type} (f : X → Y) (p : X → ℝ) (bit : X → Bool)
    (sep : ∀ x y, f x = f y → bit x = bit y → p x = p y)
    (g : X → Z) (x y : X) (eq : f x = f y) (gap : p y < p x)
    (hg : ∀ a b, (f a,g a) = (f b,g b) → p a = p b) :
    g x ≠ g y ∧ ∃ d : {z // ∃ a, (f a,bit a) = z} → ℝ,
      ∀ a, d ⟨(f a,bit a),a,rfl⟩ = p a := by
  constructor
  · exact fun h => gap.ne (hg x y (Prod.ext eq h)).symm
  · apply (Obelisk.recovery_iff_constant_on_fibres (fun a => (f a, bit a)) p).mpr
    intro a b h
    exact sep a b (congrArg Prod.fst h) (congrArg Prod.snd h)
#print axioms Horizon.repair
