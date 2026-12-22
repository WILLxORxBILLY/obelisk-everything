import Obelisk.Recovery
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

namespace Reuse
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

theorem narrow (x : ℝ) (h : |x| ≤ (1/10+5/96)/(1-5/960)) :
    |2*x/(1+x^2)| ≤ 1/3 := by
  obtain ⟨l,r⟩ := abs_le.mp h
  have h' : 0 < 1+x^2 := by positivity
  rw [abs_le,le_div_iff₀ h',div_le_iff₀ h']
  constructor <;> nlinarith [sq_nonneg x]

theorem kernel (a l e : ℝ) (ha : 0 ≤ a) (hl : 0 ≤ l) (he : 0 ≤ e)
    (lo : 141/100*a ≤ l+71/100*e) (hi : l ≤ 2/3*a+e) :
    2*a^2+l^2 ≤ 18*e^2 := by
  have u : a ≤ 7/3*e := by linarith
  have v : l ≤ 23/9*e := by linarith
  nlinarith [mul_self_le_mul_self ha u,mul_self_le_mul_self hl v,sq_nonneg e]

theorem tail (t d e : ℝ) (rank : t ≤ d) (bound : d ≤ 18*(e+e)) :
    t ≤ 36*e := by linarith

theorem uniform (n : ℕ) (e : ℝ) (he : 0 ≤ e) (small : e < threshold) :
    0 ≤ (qmax+4*e)^n ∧ qmax+4*e < 1 := by
  have u : 0 ≤ qmax := by norm_num [qmax,q,eta]
  exact ⟨pow_nonneg (by linarith) n, by linarith [threshold_eq]⟩

theorem posterior (p k e : ℝ) (hk : 1 ≤ k) (hp : 0 ≤ p) (he' : e < 1) :
    k*p/(1-p+k*p) ≤ e ↔ p ≤ e/(k*(1-e)+e) := by
  have h : 0 < 1-p+k*p := by nlinarith
  have u : 0 < k*(1-e)+e := by nlinarith
  rw [div_le_iff₀ h,le_div_iff₀ u]
  constructor <;> intro a <;> linarith

theorem dilute (d r : ℝ) (hd : 0 < d) (hr : 0 < r) :
    Real.log (d*r) - (Real.log d + Real.log r) = 0 := by
  rw [Real.log_mul hd.ne' hr.ne',sub_self]

theorem purityCollision {Y : Type} (f : Bool → Y) (same : f false = f true)
    (u : Bool → ℝ) (hu : u true < u false) :
    ¬ ∃ d : {y // ∃ x, f x = y} → ℝ, ∀ x, d ⟨f x,x,rfl⟩ = u x := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact fun h => hu.ne (h _ _ same).symm

theorem repair {Y Z : Type} (f : Bool → Y) (same : f false = f true)
    (u : Bool → ℝ) (hu : u true < u false) (g : Bool → Z) :
    (∃ d : {y // ∃ x, (f x,g x) = y} → ℝ, ∀ x, d ⟨(f x,g x),x,rfl⟩ = u x)
      ↔ g false ≠ g true := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · exact fun h e => hu.ne (h false true (Prod.ext same e)).symm
  · intro h a b e
    have he := congrArg Prod.snd e
    cases a <;> cases b
    · rfl
    · exact (h he).elim
    · exact (h he.symm).elim
    · rfl

theorem twoFrames (a l p m e f t : ℝ)
    (ha : 0 ≤ a) (hl : 0 ≤ l) (hp : 0 ≤ p) (hm : 0 ≤ m)
    (ht : 0 ≤ t)
    (total : e^2+f^2 = t^2)
    (par : p^2 + m^2 = 2*l^2)
    (plus : p ≤ 2/3*a+Real.sqrt 2*e)
    (minus : m ≤ 2/3*a+Real.sqrt 2*f)
    (left : Real.sqrt 2*a ≤ l+e)
    (right : Real.sqrt 2*a ≤ l+f) :
    2*a^2+l^2 ≤ 18*t^2 := by
  have sq := Real.sq_sqrt (show (0:ℝ) ≤ 2 by norm_num)
  have pos := Real.sqrt_nonneg (2:ℝ)
  have root : 141/100 ≤ Real.sqrt 2 := by nlinarith
  have sum : e+f ≤ Real.sqrt 2*t := by
    have aux : (Real.sqrt 2*t)^2 = 2*t^2 := by rw [mul_pow,sq]
    nlinarith [sq_nonneg (e-f),mul_nonneg pos ht]
  have sm : Real.sqrt 2*(e+f) ≤ 2*t := by
    have u := mul_le_mul_of_nonneg_left sum pos
    rwa [← mul_assoc,← pow_two,sq] at u
  apply kernel a l t ha hl ht
  · have upper : Real.sqrt 2 ≤ 142/100 := by nlinarith
    linarith [mul_le_mul_of_nonneg_right root ha, mul_le_mul_of_nonneg_right upper ht]
  · have up : l^2 ≤ (2/3*a+t)^2 := by
      have h := mul_self_le_mul_self hp plus
      have g := mul_self_le_mul_self hm minus
      rw [← pow_two,← pow_two,add_sq,mul_pow (Real.sqrt 2),sq] at h g
      nlinarith [mul_le_mul_of_nonneg_left sm ha]
    nlinarith [mul_nonneg ha ht]

theorem kernelSum {ι : Type} [Fintype ι] (mass err : ι → ℝ)
    (h : ∀ i, mass i ≤ 18*err i) (q : ℝ) (hq : ∑ i, err i ≤ 2*q) :
    ∑ i, mass i ≤ 36*q := by
  have u := Finset.sum_le_sum (s := Finset.univ) (fun i _ => h i)
  rw [← Finset.mul_sum] at u
  linarith
end
end Reuse
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Reuse.threshold_eq
#print axioms Reuse.cone
#print axioms Reuse.weight
#print axioms Reuse.backwards
#print axioms Reuse.treeBound
#print axioms Reuse.narrow
#print axioms Reuse.kernel
#print axioms Reuse.tail
#print axioms Reuse.uniform
#print axioms Reuse.posterior
#print axioms Reuse.dilute
#print axioms Reuse.purityCollision
#print axioms Reuse.repair
#print axioms Reuse.twoFrames
#print axioms Reuse.kernelSum

theorem Reuse.sharpKernel (a l p m e f : ℝ) (ha : 0 ≤ a) (hl : 0 ≤ l)
    (par : p^2+m^2 = 2*l^2)
    (h : 2*a^2+l^2 ≤ e+2*a*(p/3+m))
    (g : 2*a^2+l^2 ≤ f+2*a*(m/3+p)) :
    2*a^2+l^2 ≤ 9*(e+f) := by
  have b : p+m ≤ 2*l := by nlinarith [sq_nonneg (p-m)]
  nlinarith [mul_le_mul_of_nonneg_left b ha,sq_nonneg (17*l-24*a),sq_nonneg a]
#print axioms Reuse.sharpKernel
