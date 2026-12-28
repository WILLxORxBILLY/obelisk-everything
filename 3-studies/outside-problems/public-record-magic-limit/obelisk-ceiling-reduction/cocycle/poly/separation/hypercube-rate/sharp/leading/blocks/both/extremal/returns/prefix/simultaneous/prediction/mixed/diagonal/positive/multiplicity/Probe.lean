import Obelisk
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
open Finset
noncomputable section
namespace Multiplicity
variable {I : Type} [Fintype I]

/-- Constant-site coherence cost, using a quadratic lower bound. -/
theorem pay {w x p : ℝ} (h : 0 ≤ p) :
    p*w*x ≤ p*(x^2/2)+p*(w^2/2) := by
  nlinarith [mul_nonneg h (sq_nonneg (w-x))]

/-- For the sharper cosh transfer, combine local variational inequalities
with the two entropy budgets. All terms here are in nats. -/
theorem transfer (energy cost field : I → ℝ) (d c h : ℝ)
    (budget : ∑ i, cost i ≤ c)
    (tilt : ∑ i, field i ≤ d+h)
    (one : ∀ i, energy i ≤ cost i + field i) :
    ∑ i, energy i ≤ d+c+h := by
  have t := sum_le_sum (s:=univ) fun i _ => one i
  rw [sum_add_distrib] at t
  linarith

/-- Scalar log-sum variational inequality, with normalized masses. -/
theorem logSum (p q : I → ℝ)
    (pos : ∀ i, 0 < p i) (pos' : ∀ i, 0 < q i)
    (u : ∑ i, p i = 1) (v : ∑ i, q i = 1) :
    ∑ i, p i * Real.log (q i / p i) ≤ 0 := by
  have b (i : I) : p i * Real.log (q i / p i) ≤ q i - p i := by
    have t := mul_le_mul_of_nonneg_left
      (Real.log_le_sub_one_of_pos (div_pos (pos' i) (pos i))) (pos i).le
    rwa [mul_sub,mul_one,mul_div_cancel₀ _ (pos i).ne'] at t
  have t := sum_le_sum (s:=univ) fun i _ => b i
  rwa [sum_sub_distrib,u,v,sub_self] at t

theorem gaussian {x y : ℝ} : x*y - x^2/2 - y^2/2 ≤ 0 := by
  nlinarith [sq_nonneg (x-y)]

/-- The pressure bound for the cap-controlled sign matrices. -/
theorem normCost {energy cap c field : ℝ}
    (h : energy^2 ≤ 2*c*field) (hc : 0 ≤ c) (g : field ≤ cap^2) :
    energy^2 ≤ 2*c*cap^2 := h.trans (by gcongr)

/-- Power-to-Gibbs conversion on the positive half. -/
theorem oneLevel (k : ℕ) {t x : ℝ} (hx : 0 < x) (h : x ≤ 1)
    (ht : t ≤ 2*(k:ℝ)) :
    x^(2*k) ≤ Real.exp (-t)*Real.exp (t*x) := by
  have a := Real.log_le_sub_one_of_pos hx
  have u : ((2*k:ℕ):ℝ)*Real.log x ≤ -t+t*x := by
    push_cast
    nlinarith [mul_le_mul_of_nonneg_left a (show 0 ≤ 2*(k:ℝ) by positivity),
      mul_nonneg (sub_nonneg.mpr ht) (sub_nonneg.mpr h)]
  have z := Real.exp_le_exp.mpr u
  rwa [Real.exp_nat_mul,Real.exp_log hx,Real.exp_add] at z

theorem tracePower (x : I → ℝ) (k : ℕ) {t cap : ℝ}
    (ht : t ≤ 2*(k:ℝ)) (hx : ∀ i, 0 < x i) (hb : ∀ i, x i ≤ 1)
    (g : ∑ i, Real.exp (t*x i) ≤ cap) :
    2 * ∑ i, x i^(2*k) ≤ 2 * (Real.exp (-t)*cap) := by
  have u := sum_le_sum (s:=univ) fun i _ => oneLevel k (hx i) (hb i) ht
  rw [← mul_sum] at u
  exact mul_le_mul_of_nonneg_left (u.trans
    (mul_le_mul_of_nonneg_left g (Real.exp_pos _).le)) (by norm_num)

/-- A trial lower level combined with relative Frobenius error. -/
theorem relative {x y e : ℝ} (hx : 1 ≤ x) (hy : 0 ≤ y)
    (he : 0 ≤ e) (h : e < 1) (a : x-y ≤ e) (b : y-x ≤ e) :
    (1-e)^2*x^2 ≤ y^2 ∧ y^2 ≤ (1+e)^2*x^2 := by
  have u : (1-e)*x ≤ y := by nlinarith
  have v : y ≤ (1+e)*x := by nlinarith
  have hx0 : 0 ≤ x := by linarith
  rw [← mul_pow,← mul_pow]
  exact ⟨pow_le_pow_left₀ (by positivity) u _,pow_le_pow_left₀ hy v _⟩

/-- Exclude any other eigenvalue from a symmetric pair of outer intervals. -/
theorem outside (x : I → ℝ) (s : Finset I) (p q : I) (m : ℝ) (n : ℕ)
    (hp : p ∉ s) (hq : q ∉ s) (dif : p ≠ q) (h : ∀ i, 0 ≤ x i)
    (hm : 0 ≤ m) (eq : x p = x q) (bound : ∑ i, x i^n < (∑ i ∈ s, x i^n)+2*m^n) :
    x p < m := by
  classical
  by_contra! e
  have sub := sum_le_sum_of_subset_of_nonneg (subset_univ (insert p (insert q s)))
    (f:=fun i => x i^n) (fun i _ _ => pow_nonneg (h i) n)
  rw [sum_insert (by simp [dif,hp]),sum_insert hq,eq] at sub
  rw [eq] at e
  linarith [pow_le_pow_left₀ hm e n]

theorem later {p z : ℝ} (h : 0 ≤ p) (t : p ≤ z) (n m : ℕ) :
    p^(n+m) ≤ p^n * z^m := by
  rw [pow_add]
  exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ h t m) (pow_nonneg h n)

theorem threshold {f : ℕ → ℝ} (h : Antitone f) (k : ℕ)
    (a : 3 < f k) (b : f (k+1) < 3) (j : ℕ) :
    f j < 3 ↔ k+1 ≤ j := by
  constructor
  · intro w
    by_contra! t
    linarith [h (Nat.le_of_lt_succ t)]
  · intro t
    exact lt_of_le_of_lt (h t) b
theorem repair {X Y : Type} (f : X → Y) (x y : X) (s : X → Bool)
    (same : f x = f y) (diff : s x ≠ s y) :
    (¬ ∃ g : {v // ∃ z, f z = v} → Bool, ∀ z, g ⟨f z,z,rfl⟩ = s z) ∧
    (∃ g : {v // ∃ z, (f z,s z) = v} → Bool, ∀ z, g ⟨(f z,s z),z,rfl⟩ = s z) := by
  constructor
  · intro h
    exact diff ((Obelisk.recovery_iff_constant_on_fibres f s).mp h x y same)
  · exact ⟨fun z => z.val.2, fun _ => rfl⟩

/-- Reweighting the whole diagonal distribution by exp(field). -/
theorem tilted (p f : I → ℝ) (u : ∀ i, 0 < p i) (v : ∑ i, p i = 1)
    {Z : ℝ} (z : 0 < Z) (a : ∑ i, Real.exp (f i) = Z) :
    ∑ i, p i * f i ≤ (∑ i, p i * Real.log (p i)) + Real.log Z := by
  let q := fun i => Real.exp (f i)/Z
  have w : ∑ i, q i = 1 := by
    unfold q
    simp only [div_eq_mul_inv, ← sum_mul, a, mul_inv_cancel₀ z.ne']
  have h := logSum p q u (fun i => div_pos (Real.exp_pos _) z) v w
  have b (i : I) : p i * Real.log (q i / p i) =
      p i * f i - p i * Real.log Z - p i * Real.log (p i) := by
    unfold q
    rw [Real.log_div (div_pos (Real.exp_pos _) z).ne' (u i).ne',
        Real.log_div (Real.exp_pos _).ne' z.ne', Real.log_exp,mul_sub,mul_sub]
  simp_rw [b] at h
  rw [sum_sub_distrib,sum_sub_distrib,← sum_mul,v,one_mul] at h
  linarith

theorem pressure (p f : I → ℝ) (u : ∀ i, 0 < p i) (v : ∑ i, p i = 1)
    {Z e c h : ℝ} (z : 0 < Z) (a : ∑ i, Real.exp (f i) = Z)
    (localCost : e ≤ c + ∑ i, p i * f i)
    (chain : h + c ≤ -(∑ i, p i * Real.log (p i))) :
    e + h ≤ Real.log Z := by linarith [tilted p f u v z a]

/-- Dominance at one even power propagates to every later power. -/
theorem propagate (w : I → ℝ) (u : I → ℝ) (n : ℕ)
    (hw : ∀ i, 0 ≤ w i) (hu : ∀ i, 0 ≤ u i) (a : ℝ)
    (ha : 0 ≤ a) (hu' : ∀ i, u i ≤ a)
    (b : ℝ) (budget : ∑ i, w i * u i^n ≤ b * a^n) (m : ℕ) :
    ∑ i, w i * u i^(n+m) ≤ b * a^(n+m) := by
  calc
    _ ≤ ∑ i, (w i * u i^n) * a^m := by
      apply sum_le_sum
      intro i _
      rw [mul_assoc]
      exact mul_le_mul_of_nonneg_left (later (hu i) (hu' i) n m) (hw i)
    _ ≤ _ := by
      rw [← sum_mul,pow_add,← mul_assoc]
      exact mul_le_mul_of_nonneg_right budget (pow_nonneg ha m)

/-- The first pair has score s, the second covers the shortfall. -/
theorem fourPairs {s a b c d t : ℝ} (_hs : 0 ≤ s) (ht : s ≤ 0.1651)
    (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d) (ht' : 0 ≤ t)
    (r : c ≤ 0.26*b) (g : t ≤ 0.002*b) :
    s*(a+b+c+d+t) ≤ s*a+0.1917*b+0.1069*c+0.1836*d := by
  have j := mul_le_mul_of_nonneg_right ht (show 0 ≤ b+c+d+t by positivity)
  linarith

theorem productIntegrand (m h : I → ℝ) (u F variance mean : ℝ)
    (hF : 0 ≤ F) (hv : variance ≤ 1)
    (hm : mean^2 ≤ ∑ i, m i ^ 2)
    (ht : ∀ i, m i ^ 2 ≤ u * (h i * m i)) :
    F * (variance + mean^2) ≤ F + u * (F * ∑ i, h i * m i) := by
  have a := sum_le_sum (s:=univ) fun i _ => ht i
  rw [← mul_sum] at a
  have b := mul_le_mul_of_nonneg_left (add_le_add hv (hm.trans a)) hF
  linarith

theorem entropyCost {e d c A : ℝ} (hc : 0 ≤ c) (hd : c ≤ d)
    (h : e^2 ≤ 2*c*A) (g : A ≤ 1) : e^2/2 ≤ d := by
  nlinarith

end Multiplicity
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms Multiplicity.pay
#print axioms Multiplicity.transfer
#print axioms Multiplicity.logSum
#print axioms Multiplicity.gaussian
#print axioms Multiplicity.normCost
#print axioms Multiplicity.oneLevel
#print axioms Multiplicity.tracePower
#print axioms Multiplicity.relative
#print axioms Multiplicity.outside
#print axioms Multiplicity.later
#print axioms Multiplicity.threshold
#print axioms Multiplicity.repair
#print axioms Multiplicity.tilted
#print axioms Multiplicity.pressure
#print axioms Multiplicity.propagate
#print axioms Multiplicity.fourPairs
#print axioms Multiplicity.productIntegrand
#print axioms Multiplicity.entropyCost
