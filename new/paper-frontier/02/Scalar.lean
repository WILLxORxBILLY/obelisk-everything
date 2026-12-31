import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/- The scalar implication of K1b. The measure-theoretic estimates are
   explicit hypotheses, with the same normalization as Tail.md. -/
noncomputable section
namespace Frontier
open Real

def hb (p : ℝ) := -(p * log p) - (1-p) * log (1-p)

lemma relative (x y : ℝ) (hx : 0 ≤ x) (hy : 0 < y) :
    x * log y - x * log x ≤ y - x := by
  rcases hx.eq_or_lt with h|h
  · rw [← h]
    simpa using hy.le
  have W := mul_le_mul_of_nonneg_left (log_le_sub_one_of_pos (div_pos hy h)) h.le
  rw [log_div hy.ne' h.ne', mul_sub, mul_sub, mul_div_cancel₀ _ h.ne'] at W
  linarith only [W]

theorem dual (p s : ℝ) (hp : 0 ≤ p) (hu : p ≤ 1) :
    hb p ≤ s*p + log (1+exp (-s)) := by
  have d : 0 < 1 + exp (-s) := by positivity
  have h := relative p _ hp (div_pos (exp_pos (-s)) d)
  have k := relative (1-p) _ (by linarith) (div_pos zero_lt_one d)
  rw [log_div (exp_pos _).ne' d.ne', log_exp] at h
  rw [log_div one_ne_zero d.ne', log_one] at k
  have z : exp (-s)/(1+exp (-s)) + 1/(1+exp (-s)) = 1 := by
    rw [← add_div, add_comm (exp (-s)), div_self d.ne']
  unfold hb
  linarith only [h,k,z]

lemma weakDual (p s : ℝ) (hp : 0 ≤ p) (hu : p ≤ 1) :
    hb p ≤ s*p + exp (-s) := by
  linarith only [dual p s hp hu, log_le_sub_one_of_pos (show 0 < 1+exp (-s) by positivity)]

lemma smallTail (p q A B l u : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (hq : 0 ≤ q) (hq' : q ≤ 1) (hu : 0 < u) (hlu : u ≤ l)
    (hab : A ≤ B)
    (h : l * (p*A-hb p) + u*(q*B-hb q) ≤ 0) :
    p ≤ 4 * exp (-A) := by
  have hl : 0 < l := lt_of_lt_of_le hu hlu
  have a := weakDual p (A-1) hp hp'
  rw [show -(A-1) = 1 + -A by ring, exp_add] at a
  have c := mul_le_mul_of_nonneg_right exp_one_lt_three.le (exp_pos (-A)).le
  have d := exp_le_exp.mpr (neg_le_neg hab)
  have b := weakDual q B hq hq'
  have i : p*A-hb p ≥ p-3*exp (-A) := by linarith only [a,c]
  have j : q*B-hb q ≥ -exp (-A) := by linarith only [b,d]
  apply le_of_mul_le_mul_left _ hl
  linarith only [mul_le_mul_of_nonneg_left i hl.le, mul_le_mul_of_nonneg_left j hu.le,
    h, mul_le_mul_of_nonneg_right hlu (exp_pos (-A)).le]

/-- The two premises beyond conditioning are the double split with the
    narrow pair lifted, and the single split with a localized seam cost.
    G is the Shannon target minus the rearranged circular entropy. -/
theorem scalar (m u p q G : ℝ) (hu : 0 < u) (hu' : u ≤ 1/2)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hq : 0 ≤ q) (hq' : q ≤ 1)
    (condition : G ≤ log 2/2)
    (doubleSplit :
      G ≤ (1-u)*hb p + u*hb q - p*(u*(m-log 2)-hb u/2) -
        q*((1-u)*(m-log 2)-hb u/2))
    (strip : ∀ x : ℝ, exp x ≤ 1/4 → ∃ v : ℝ, 0 ≤ v ∧ v ≤ 1 ∧
      G ≤ 2*p*exp x*log 2 + u*hb v - v*((1-u)*(m+x)-hb u/2)) :
    G ≤ 12*exp (-m) := by
  have hL : log 2 ≤ 7/10 := by linarith only [log_two_lt_d9]
  have hpos : 0 < log 2 := log_pos (by norm_num)
  by_cases hm : m < 2
  · have aux : exp (-2) = 1 / (exp 1 * exp 1) := by
      rw [exp_neg, one_div, show (2:ℝ) = 1 + 1 by norm_num, exp_add]
    have a : (1:ℝ)/9 ≤ exp (-2) := by
      rw [aux]
      exact one_div_le_one_div_of_le (by positivity)
        ((mul_self_le_mul_self (exp_pos 1).le exp_one_lt_three.le).trans (by norm_num))
    linarith only [a, condition, hL, exp_le_exp.mpr (neg_le_neg hm.le)]
  by_cases g : G ≤ 0
  · exact g.trans (by positivity)
  let L := log 2
  let c := hb u / 2
  let l := 1-u
  have hul : u ≤ l := by unfold l; linarith
  have hl := lt_of_lt_of_le hu hul
  have sum : l + u = 1 := by unfold l; ring
  have u1 : u ≤ 1 := by linarith
  have hc : c ≤ L/2 := by
    have a := dual u 0 hu.le u1
    rw [neg_zero, exp_zero, zero_mul, zero_add, one_add_one_eq_two] at a
    exact div_le_div_of_nonneg_right a (by norm_num)
  let A := (u*(m-L)-c)/l
  let B := (l*(m-L)-c)/u
  have ha : l*A = u*(m-L)-c := mul_div_cancel₀ _ hl.ne'
  have hb' : u*B = l*(m-L)-c := mul_div_cancel₀ _ hu.ne'
  have hab : A ≤ B := by
    change _ / l ≤ _ / u
    apply (div_le_div_iff₀ hl hu).mpr
    have h : 0 ≤ m-L-c := by change L ≤ 7/10 at hL; linarith
    have e := mul_nonneg (sub_nonneg.mpr hul) h
    unfold l at e ⊢
    linarith only [e]
  have hpA : p ≤ 4 * exp (-A) := by
    apply smallTail p q A B l u hp hp' hq hq' hu hul hab
    change G ≤ l*hb p + u*hb q - p*(u*(m-L)-c) - q*(l*(m-L)-c) at doubleSplit
    linarith only [doubleSplit,not_le.mp g,congrArg (fun z : ℝ => p*z) ha,
      congrArg (fun z : ℝ => q*z) hb']
  let T := 3*L-A
  let x := c-l*m-u*T
  have cut : x ≤ -(L+L) := by
    have h : 0 ≤ m-((2-u)*L+c) := by
      change L ≤ 7/10 at hL
      change 0 < L at hpos
      linarith only [not_lt.mp hm,hc,hL,mul_pos hu hpos]
    have f : l*(x+(L+L)) = -(l-u)*(m-((2-u)*L+c)) := by
      unfold x T
      unfold l at ha ⊢
      linarith only [congrArg (fun z : ℝ => u*z) ha]
    apply le_of_mul_le_mul_left _ hl
    linarith only [f,mul_nonneg (sub_nonneg.mpr hul) h]
  have eL : exp L = 2 := exp_log (by norm_num)
  have ex : exp x ≤ 1/4 := by
    apply (exp_le_exp.mpr cut).trans
    rw [exp_neg,exp_add,eL]
    norm_num
  obtain ⟨v,hv,hv',hvG⟩ := strip x ex
  let z := T+x
  have hT : 2*p ≤ exp T := by
    unfold T
    rw [sub_eq_add_neg,exp_add,show 3*L = L+L+L by ring,exp_add,exp_add,eL]
    linarith only [hpA]
  have eq : l*(m+x)-c = u*(-z) := by
    unfold z x
    unfold l
    ring
  change G ≤ 2*p*exp x*L + u*hb v - v*(l*(m+x)-c) at hvG
  rw [eq] at hvG
  have d := weakDual v (-z) hv hv'
  rw [neg_neg] at d
  have hz : G ≤ (L+u)*exp z := by
    have le : 2*p*exp x ≤ exp z := by
      unfold z
      rw [exp_add]
      exact mul_le_mul_of_nonneg_right hT (exp_pos _).le
    linarith only [hvG,mul_le_mul_of_nonneg_left d hu.le,
      mul_le_mul_of_nonneg_right le hpos.le]
  have zd : z = 3*L+(2*c-2*L*u)+(-m) := by
    unfold z x T
    unfold l at ha ⊢
    linarith only [ha]
  have co : exp (2*c-2*L*u) ≤ 5/4 := by
    have a := dual u (L+L) hu.le u1
    rw [exp_neg,exp_add,eL,show (1:ℝ)+(2*2)⁻¹=5/4 by norm_num] at a
    rw [← exp_log (show (0:ℝ)<5/4 by norm_num),exp_le_exp]
    unfold c
    linarith only [a]
  rw [zd,exp_add,exp_add,show 3*L = L+L+L by ring,exp_add,exp_add,eL] at hz
  apply hz.trans
  rw [← mul_assoc]
  apply mul_le_mul_of_nonneg_right _ (exp_pos _).le
  have w : L+u ≤ 12/10 := by change L ≤ 7/10 at hL; linarith
  have small := mul_le_mul_of_nonneg_left co (show 0 ≤ L+u by exact (add_pos hpos hu).le)
  linarith only [small,w]

#print axioms Frontier.dual
#print axioms Frontier.smallTail
#print axioms Frontier.scalar
end Frontier
