import Obelisk
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
open Finset Real
noncomputable section
namespace Pairing

def phi (a x : ℝ) := (a+|x|)*log (1+|x|/a)

theorem nonneg {a x : ℝ} (ha : 0 < a) : 0 ≤ phi a x := by
  apply mul_nonneg (by positivity)
  exact log_nonneg (by have : 0 ≤ |x|/a := by positivity
                       linarith)

theorem cap {a x : ℝ} (ha : 0 < a) (hx : |x| ≤ 1) :
    phi a x ≤ (1 + log (1+1/a))*|x| := by
  have e := log_le_sub_one_of_pos (show 0 < 1+|x|/a by positivity)
  have g := mul_le_mul_of_nonneg_left e ha.le
  rw [add_sub_cancel_left, mul_div_cancel₀ _ ha.ne'] at g
  have z := log_le_log (show 0 < 1+|x|/a by positivity)
    (add_le_add_right (div_le_div_of_nonneg_right hx ha.le) 1)
  unfold phi
  linarith [mul_le_mul_of_nonneg_left z (abs_nonneg x)]

theorem smallExp (h : ℝ) (p : |h| ≤ 0.12) : exp h ≤ 1+h+h^2 := by
  have b := (abs_le.mp (Real.exp_bound (show |h| ≤ 1 by linarith) (by decide : 0 < 3))).2
  norm_num [Finset.sum_range_succ,Nat.factorial] at b
  rw [pow_succ |h| 2,sq_abs] at b
  linarith [mul_le_mul_of_nonneg_left p (sq_nonneg h),sq_nonneg h]

theorem tangent {a x y h : ℝ} (ha : 0 < a) (hh : |h| ≤ 0.12) :
    phi a x + (1+log (1+|x|/a)+h)*(|y|-|x|) - h^2*(a+|x|) ≤ phi a y := by
  have e := log_le_sub_one_of_pos (show 0 < (a+|x|)*exp h/(a+|y|) by positivity)
  rw [log_div (by positivity) (by positivity), log_mul (by positivity) (by positivity),log_exp] at e
  have g := mul_le_mul_of_nonneg_right e (show 0 ≤ a+|y| by positivity)
  rw [sub_mul,sub_mul,div_mul_cancel₀ _ (by positivity)] at g
  have aux (t : ℝ) : log (1+|t|/a) = log (a+|t|) - log a := by
    rw [← log_div (by positivity) ha.ne', add_div,div_self ha.ne']
  unfold phi
  rw [aux,aux]
  linarith [mul_le_mul_of_nonneg_left (smallExp h hh) (show 0 ≤ a+|x| by positivity)]

def slope (a x : ℝ) := if 0 ≤ x then 1+log (1+|x|/a) else -(1+log (1+|x|/a))

theorem signedTangent {a x y h : ℝ} (ha : 0 < a) (hh : |h| ≤ 0.12) :
    phi a x + (slope a x+h)*(y-x) - h^2*(a+|x|) ≤ phi a y := by
  have l : 0 ≤ log (1+|x|/a) :=
    log_nonneg (le_add_of_nonneg_right (by positivity))
  have h1 := abs_le.mp hh
  unfold slope
  split
  next hx =>
    have z := tangent (x:=x) (y:=y) ha hh
    have g := mul_le_mul_of_nonneg_left (le_abs_self y)
      (show 0 ≤ 1+log (1+|x|/a)+h by linarith)
    rw [abs_of_nonneg hx] at z g ⊢
    linarith
  next hx =>
    have z := tangent (x:=x) (y:=y) (h:= -h) ha (by rwa [abs_neg])
    have g := mul_le_mul_of_nonneg_left (neg_le_abs y)
      (show 0 ≤ 1+log (1+|x|/a)+ -h by linarith)
    rw [abs_of_neg (lt_of_not_ge hx)] at z g ⊢
    linarith

theorem binaryGain {a h p x u v : ℝ} (ha : 0 < a) (hh : |h| ≤ 0.12)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (mean : p*u+(1-p)*v = x) :
    phi a x + h*|p*u-(1-p)*v-(2*p-1)*x| - h^2*(a+|x|) ≤
      p*phi a u+(1-p)*phi a v := by
  have gain (t : ℝ) (ht : |t| ≤ 0.12) :
      phi a x + t*(p*u-(1-p)*v-(2*p-1)*x) - t^2*(a+|x|) ≤
        p*phi a u+(1-p)*phi a v := by
    have m := mul_le_mul_of_nonneg_left (signedTangent (x:=x) (y:=u) ha ht) hp
    have n := mul_le_mul_of_nonneg_left
      (signedTangent (x:=x) (y:=v) (h:= -t) ha (by rwa [abs_neg])) (sub_nonneg.mpr hp')
    linarith [congrArg (fun z => slope a x * z) mean]
  rcases le_total 0 (p*u-(1-p)*v-(2*p-1)*x) with h0|h0
  · rw [abs_of_nonneg h0]
    exact gain h hh
  · rw [abs_of_nonpos h0]
    linarith [gain (-h) (by rwa [abs_neg])]
end Pairing
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms Pairing.nonneg
#print axioms Pairing.cap
#print axioms Pairing.smallExp
#print axioms Pairing.tangent
#print axioms Pairing.signedTangent
#print axioms Pairing.binaryGain

namespace Pairing

theorem accumulate {p v : ℕ → ℝ} {L h cost : ℝ} (t : ℕ)
    (initial : 0 ≤ p 0) (bound : p t ≤ L)
    (step : ∀ i < t, p i + h * v i ≤ p (i+1) + cost) :
    h * ∑ i ∈ range t, v i ≤ L + (t:ℝ)*cost := by
  have f (n : ℕ) (hn : n ≤ t) : p 0 + h * ∑ i ∈ range n, v i ≤ p n + (n:ℝ)*cost := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [sum_range_succ,Nat.cast_succ]
      linarith [ih (Nat.le_of_succ_le hn), step n hn]
  linarith [f t le_rfl]

theorem relativeStep {h a Λ L d t v : ℝ} (p : 0 < h) (n : 0 < t)
    (budget : h*t*v ≤ L*Λ*a + t*(2*h^2*Λ*a + d*L*Λ*a)) :
    v ≤ (2*h + L*(1/t+d)/h)*Λ*a := by
  apply le_of_mul_le_mul_left _ (mul_pos p n)
  apply budget.trans
  apply le_of_eq
  field_simp
  ring

theorem telescope {d e : ℕ → ℝ} (q : ℕ) (b : ℝ) (hb : 0 < b)
    (init : d 0 = 0) (step : ∀ i < q, d (i+1) ≤ b*d i + e i*b^(i+1)) :
    d q ≤ (∑ i ∈ range q, e i)*b^q := by
  induction q with
  | zero => simp [init]
  | succ q ih =>
    have hq := ih (fun i h => step i (Nat.lt_succ_of_lt h))
    rw [sum_range_succ,pow_succ]
    have h := step q q.lt_succ_self
    rw [pow_succ] at h
    linarith [mul_le_mul_of_nonneg_left hq hb.le]

theorem absorb {Λ d : ℝ} (hd : d < 1) (h : Λ ≤ 1 + d*Λ) :
    Λ ≤ 1/(1-d) := by
  rw [le_div_iff₀ (by linarith : 0 < 1-d)]
  linarith

theorem rootBarrier {b a Λ r s : ℝ} (p : 0 < a) (m : 0 < Λ)
    (gain : Λ ≤ (b/a+r/a+s)*Λ) (gap : b+r+a*s < a) : False := by
  have w : b/a+r/a+s < 1 := by
    rw [← add_div,← lt_sub_iff_add_lt,div_lt_iff₀ p]
    linarith
  linarith [mul_lt_mul_of_pos_right w m]

theorem pairedRecurrence {a b c d u x y z : ℝ}
    (step : a ≤ b*c + x + y) (tail : c ≤ d) (hb : 0 ≤ b)
    (pin : x ≤ u) (bad : y ≤ z) :
    a ≤ b*d + u + z := by
  linarith [mul_le_mul_of_nonneg_left tail hb]


theorem swapMiddle {A : Type} [Ring A] (a b c d : A) (h : b*c = -(c*b)) :
    a*b*c*d = -(a*c*b*d) := by
  rw [mul_assoc a b c,h,mul_neg,neg_mul,mul_assoc a c b]

theorem reorderLast {A : Type} [Ring A] (a b c d : A) (h : c*d = -(d*c))
    (g : b*d = d*b) : a*b*c*d = -(a*d*b*c) := by
  rw [mul_assoc (a*b) c d,h,mul_neg,← mul_assoc, mul_assoc a b d,g,← mul_assoc]

theorem fibre {X Y Z : Type} (read : X → Y) (target : X → Z) {x y : X}
    (e : read x = read y) (h : target x ≠ target y) :
    ¬ ∃ f : {z // ∃ a, read a = z} → Z, ∀ a, f ⟨read a,a,rfl⟩ = target a := by
  intro dec
  exact h ((Obelisk.recovery_iff_constant_on_fibres read target).mp dec x y e)

end Pairing
#print axioms Pairing.accumulate
#print axioms Pairing.relativeStep
#print axioms Pairing.telescope
#print axioms Pairing.absorb
#print axioms Pairing.rootBarrier
#print axioms Pairing.pairedRecurrence
#print axioms Pairing.swapMiddle
#print axioms Pairing.reorderLast
#print axioms Pairing.fibre

namespace Pairing
theorem simultaneous {q : ℕ} {b Λ u loss R : ℝ} (hb : 0 < b)
    (hu : 0 ≤ u) (hl : 0 ≤ loss) (hr : loss + q*u < 1)
    (D : ℕ → ℝ) (zero : D 0 = 0)
    (recurs : ∀ i < q, D (i+1) ≤ b*D i + Λ*u*b^(i+1))
    (compare : R ≤ loss*Λ*b^q + D q)
    (mass : Λ ≤ 1 + (loss + q*u)*Λ) :
    R ≤ ((loss + q*u)/(1-(loss+q*u)))*b^q := by
  have h := telescope (d:=D) (e:=fun _ => Λ*u) q b hb zero recurs
  rw [sum_const,card_range,nsmul_eq_mul] at h
  have w := absorb hr mass
  have z := mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left w (show 0 ≤ loss + q*u by positivity)) (pow_nonneg hb.le q)
  rw [← mul_div_assoc, mul_one] at z
  apply le_trans _ z
  linarith

theorem pairError {x y a b : ℝ} (hx : |x| ≤ 1) (hb : |b| ≤ 1) :
    |x*y-a*b| ≤ |y-b|+|x-a| := by
  rw [show x*y-a*b = x*(y-b)+(x-a)*b by ring]
  refine (abs_add_le _ _).trans ?_
  rw [abs_mul,abs_mul]
  exact add_le_add (mul_le_of_le_one_left (abs_nonneg _) hx)
    (mul_le_of_le_one_right (abs_nonneg _) hb)

theorem mixtureCollision :
    ¬ ∃ f : {z // ∃ _x : Bool, (0:ℕ) = z} → Bool, ∀ x : Bool,
        f ⟨0,x,rfl⟩ = x := by
  exact fibre (fun _ : Bool => (0:ℕ)) id (x:=true) (y:=false) rfl (by decide)

theorem signedLoss {I : Type} [Fintype I] (x : I → ℝ) :
    2 * ∑ i, max (-x i) 0 = (∑ i, |x i|) - ∑ i, x i := by
  rw [mul_sum, ← sum_sub_distrib]
  refine sum_congr rfl fun i _ => ?_
  rcases le_total (x i) 0 with hx | hx
  · rw [abs_of_nonpos hx, max_eq_left (neg_nonneg.mpr hx)]
    ring
  · rw [abs_of_nonneg hx, max_eq_right (neg_nonpos.mpr hx)]
    ring
end Pairing
#print axioms Pairing.simultaneous
#print axioms Pairing.pairError
#print axioms Pairing.mixtureCollision
#print axioms Pairing.signedLoss

namespace Pairing
theorem productObstruction {F B C R : ℝ} (f : C ≤ F)
    (c : R ≤ B) : |F-R| ≥ C-B := by
  linarith [le_abs_self (F-R)]

theorem history {I : Type} [Fintype I] (weights inc debt : I → ℝ) (h : ℝ)
    (hw : ∀ i, 0 ≤ weights i)
    (step : ∀ i, h * inc i ≤ debt i) :
    h * ∑ i, weights i * inc i ≤ ∑ i, weights i * debt i := by
  rw [mul_sum]
  refine sum_le_sum fun i _ => ?_
  rw [mul_left_comm]
  exact mul_le_mul_of_nonneg_left (step i) (hw i)

theorem normalizedCovariance {L Λ h a v u w n d : ℝ} (p : 0 < h) (t : 0 < n)
    (init : 0 ≤ u) (last : w ≤ L*Λ*a)
    (gain : u + h*n*v ≤ w + n*(2*h^2*Λ*a + d*L*Λ*a)) :
    v ≤ (2*h + L*(1/n+d)/h)*Λ*a := by
  apply relativeStep p t
  linarith
end Pairing
#print axioms Pairing.productObstruction
#print axioms Pairing.history
#print axioms Pairing.normalizedCovariance

namespace Pairing
def Vanish (x : ℕ → ℝ) : Prop := ∀ ε : ℝ, 0 < ε → ∃ n, ∀ i ≥ n, x i < ε
def Grow (x : ℕ → ℝ) : Prop := ∀ K : ℝ, 0 < K → ∃ n, ∀ i ≥ n, K < x i

theorem threshold {R Q : ℕ → ℝ} {c C : ℝ}
    (hc : 0 < c) (hC : 0 < C)
    (lower : ∀ i, c ≤ R i * (1+Q i)^2)
    (upper : ∀ i, R i * Q i ≤ C)
    (p : ∀ i, 0 ≤ Q i) :
    Vanish R ↔ Grow Q := by
  constructor
  · intro v K hK
    obtain ⟨n, hn⟩ := v (c/(1+K)^2) (by positivity)
    refine ⟨n, fun i hi => ?_⟩
    by_contra! bad
    have w : (1+Q i)^2 ≤ (1+K)^2 := pow_le_pow_left₀ (by linarith [p i]) (by linarith) 2
    have a := mul_lt_mul_of_pos_right (hn i hi) (show 0 < (1+Q i)^2 by
      have := p i
      positivity)
    have d := mul_le_mul_of_nonneg_left w (show 0 ≤ c/(1+K)^2 by positivity)
    rw [div_mul_cancel₀ _ (by positivity)] at d
    linarith [lower i]
  · intro v ε hε
    obtain ⟨n, hn⟩ := v (C/ε) (by positivity)
    refine ⟨n, fun i hi => ?_⟩
    have e := hn i hi
    have t := (div_lt_iff₀ hε).mp e
    exact lt_of_mul_lt_mul_right (by linarith [upper i] : R i * Q i < ε * Q i) (p i)

theorem ratioLower {s u q c C : ℝ} (hu : 0 < u) (hq : 0 ≤ q)
    (hc : 0 < c) (hC : 0 < C)
    (small : c ≤ s*(1+q)) (large : u ≤ C*(1+q)) :
    c/C ≤ s/u*(1+q)^2 := by
  rw [div_mul_eq_mul_div,div_le_div_iff₀ hC hu]
  have h := mul_le_mul_of_nonneg_right small (show 0 ≤ C*(1+q) by positivity)
  linarith [mul_le_mul_of_nonneg_left large hc.le]

theorem ratioUpper {s u q c C : ℝ} (hu : 0 < u) (hq : 0 ≤ q)
    (hc : 0 < c) (hC : 0 < C)
    (small : s ≤ C) (large : c*q ≤ u) :
    s/u*q ≤ C/c := by
  rw [div_mul_eq_mul_div,div_le_div_iff₀ hu hc]
  linarith [mul_le_mul_of_nonneg_right small (mul_nonneg hq hc.le),
    mul_le_mul_of_nonneg_left large hC.le]

theorem halfCollision {I : Type} [Fintype I] (p : I → ℝ) (h : ∑ i, p i = 1) :
    1 ≤ (Fintype.card I:ℝ) * ∑ i, (p i)^2 := by
  have hs : 0 ≤ ∑ i, ∑ j, (p i - p j)^2 :=
    sum_nonneg fun _ _ => sum_nonneg fun _ _ => sq_nonneg _
  simp_rw [sub_sq, sum_add_distrib, sum_sub_distrib, ← mul_sum, sum_const,
    card_univ, nsmul_eq_mul,h] at hs
  simp_rw [mul_one, ← mul_sum, h] at hs
  linarith

end Pairing
#print axioms Pairing.threshold
#print axioms Pairing.ratioLower
#print axioms Pairing.ratioUpper
#print axioms Pairing.halfCollision

namespace Pairing

theorem chordMean (a : ℝ) : (a - a + a + a - a + a)/6 = a/3 := by ring

theorem signSwap {A : Type} [Ring A] (p a b u v : A)
    (ab : a*b = -(b*a)) (au : a*u = u*a) (bu : b*u = u*b) :
    p*a*u*b*v + p*b*u*a*v = 0 := by
  have e : p*a*u*b = -(p*b*u*a) := by
    rw [mul_assoc p a u,au,mul_assoc p b u,bu,← mul_assoc,← mul_assoc,
      mul_assoc (p*u) a b,ab,mul_neg,mul_assoc (p*u) b a]
  rw [e,neg_mul,neg_add_cancel]

theorem isolatedAverage {I : Type} [Fintype I] (w : I → ℝ)
    (flip : I ≃ I) (cancel : ∀ i, w (flip i) = -w i) :
    ∑ i, w i = 0 := by
  have h := Equiv.sum_comp flip w
  simp_rw [cancel, sum_neg_distrib] at h
  linarith

theorem occupancy {I : Type} [Fintype I] (prob x : I → ℝ) (z : ℝ) (k : ℕ)
    (pos : ∀ i, 0 ≤ prob i)
    (hlo : ∀ i, x i ≤ 1) (hz : z ≤ 1) :
    (∑ i, if x i ≤ z then prob i else 0)*(1-z)^k ≤
      ∑ i, prob i*(1-x i)^k := by
  rw [sum_mul]
  refine sum_le_sum fun i _ => ?_
  split
  next hi =>
    exact mul_le_mul_of_nonneg_left
      (pow_le_pow_left₀ (sub_nonneg.mpr hz) (by linarith) k) (pos i)
  next =>
    rw [zero_mul]
    exact mul_nonneg (pos i) (pow_nonneg (sub_nonneg.mpr (hlo i)) k)

theorem attachedPair {v c p t : ℝ} 
    (many : c ≤ p*t) (bad : v ≤ p*t/2) (hc : 0 < c) :
    0 < p*t-v := by linarith

end Pairing
#print axioms Pairing.chordMean
#print axioms Pairing.signSwap
#print axioms Pairing.isolatedAverage
#print axioms Pairing.occupancy
#print axioms Pairing.attachedPair

namespace Pairing
theorem throughList {A : Type} [Ring A] (a : A) (xs : List A)
    (h : ∀ x ∈ xs, a*x = x*a) : a*xs.prod = xs.prod*a := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [List.prod_cons,← mul_assoc,h x (by simp),mul_assoc,
      ih (fun y hy => h y (by simp [hy])),mul_assoc]

theorem segmentSwap {A : Type} [Ring A] (p u v : List A) (a b : A)
    (h : a*b = -(b*a)) (ha : ∀ x ∈ u, a*x=x*a) (hb : ∀ x ∈ u, b*x=x*b) :
    (p ++ [a] ++ u ++ [b] ++ v).prod + (p ++ [b] ++ u ++ [a] ++ v).prod = 0 := by
  simp only [List.prod_append,List.prod_cons,List.prod_nil,mul_one]
  exact signSwap _ _ _ _ _ h (throughList _ _ ha) (throughList _ _ hb)

theorem swapRatio {U S plus minus : ℝ}
    (hp : 0 < U) (count : U = plus + minus) (diff : S = plus-minus) :
    minus/U = (1-S/U)/2 := by
  field_simp
  linarith

theorem lowerGrowth {I : Type} [Fintype I] (p a : I → ℝ)
    (hp : ∀ i, 0 ≤ p i) (ha : ∀ i, a i = 1 ∨ a i = -1) :
    (∑ i, p i * |a i|) = ∑ i, p i ∧ |∑ i, p i * a i| ≤ ∑ i, p i := by
  have h (i : I) : |a i| = 1 := by rcases ha i with e|e <;> simp [e]
  constructor
  · simp [h]
  · apply (abs_sum_le_sum_abs _ _).trans
    refine sum_le_sum fun i _ => ?_
    rw [abs_mul,abs_of_nonneg (hp i),h,mul_one]

theorem normalizedThreshold {s u q : ℕ → ℝ} {c C : ℝ} (hc : 0 < c) (hC : 0 < C)
    (hu : ∀ i, 0 < u i) (hq : ∀ i, 0 ≤ q i)
    (sl : ∀ i, c ≤ s i * (1+q i)) (su : ∀ i, s i ≤ C)
    (ul : ∀ i, c*q i ≤ u i) (uu : ∀ i, u i ≤ C*(1+q i)) :
    Vanish (fun i => s i/u i) ↔ Grow q := by
  apply threshold (div_pos hc hC) (div_pos hC hc) _ _ hq
  · exact fun i => ratioLower (hu i) (hq i) hc hC (sl i) (uu i)
  · exact fun i => ratioUpper (hu i) (hq i) hc hC (su i) (ul i)
end Pairing
#print axioms Pairing.throughList
#print axioms Pairing.segmentSwap
#print axioms Pairing.swapRatio
#print axioms Pairing.lowerGrowth
#print axioms Pairing.normalizedThreshold
