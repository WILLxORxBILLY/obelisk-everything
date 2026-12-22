import Obelisk
import Mathlib.Analysis.Convex.Mul
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.Convex.SpecificFunctions.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
open Finset
noncomputable section
namespace Conditional
variable {I : Type} [Fintype I]

theorem jordanBound (x y : ℝ) (m : ℕ) :
    ((x+y)/2)^(2*m) ≤ (x^(2*m)+y^(2*m))/2 := by
  have h : ConvexOn ℝ Set.univ (fun x : ℝ => x^(2*m)) := Even.convexOn_pow (even_two_mul m)
  exact by
    have z := h.2 (Set.mem_univ x) (Set.mem_univ y)
      (show (0:ℝ) ≤ 1/2 by norm_num) (show (0:ℝ) ≤ 1/2 by norm_num)
      (by norm_num)
    simp only [smul_eq_mul] at z
    rw [show (1:ℝ)/2*x+1/2*y=(x+y)/2 by ring] at z
    linarith

theorem totalBound (q : I → I → ℝ) (x : I → ℝ) (m : ℕ)
    (pos : ∀ i j, 0 ≤ q i j) (symm : ∀ i j, q i j = q j i) :
    (∑ i, ∑ j, q i j * ((x i+x j)/2)^(2*m)) ≤
    ∑ i, ∑ j, q i j * x i^(2*m) := by
  have s : (∑ i, ∑ j, q i j * x j^(2*m)) = ∑ i, ∑ j, q i j * x i^(2*m) := by
    rw [sum_comm]
    exact sum_congr rfl fun i _ => sum_congr rfl fun j _ => by rw [symm]
  have z := sum_le_sum (s:=univ) fun i _ => sum_le_sum (s:=univ) fun j _ =>
    show 2*(q i j * ((x i+x j)/2)^(2*m)) ≤
      q i j*x i^(2*m) + q i j*x j^(2*m) by
        linarith [mul_le_mul_of_nonneg_left (jordanBound (x i) (x j) m) (pos i j)]
  simp_rw [← mul_sum, sum_add_distrib] at z
  linarith

theorem strictPair {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (h : a ≠ b)
    {m k : ℕ} (hm : m ≠ 0) (hk : k ≠ 0) :
    0 < (a^m-b^m)*(a^k-b^k) := by
  rcases lt_or_gt_of_ne h with l|l
  · exact mul_pos_of_neg_of_neg (sub_neg.mpr (pow_lt_pow_left₀ l ha hm))
      (sub_neg.mpr (pow_lt_pow_left₀ l ha hk))
  · exact mul_pos (sub_pos.mpr (pow_lt_pow_left₀ l hb hm))
      (sub_pos.mpr (pow_lt_pow_left₀ l hb hk))

theorem lossIdentity (q : I → I → ℝ) (a b : I → ℝ)
    (s : ∀ i j, q i j = q j i) (rows : ∀ i, ∑ j, q i j = 1) :
    ∑ i, ∑ j, q i j*((a i-a j)*(b i-b j)) =
      2*((∑ i, a i*b i) - ∑ i, ∑ j, q i j * (a i*b j)) := by
  have f (i j : I) : q i j*((a i-a j)*(b i-b j)) =
      (q i j*(a i*b i) - q i j*(a i*b j)) +
      (q j i*(a j*b j) - q j i*(a j*b i)) := by rw [s]; ring
  simp_rw [f,sum_add_distrib]
  rw [sum_comm (f:=fun i j => q j i*(a j*b j) - q j i*(a j*b i))]
  simp_rw [sum_sub_distrib,← sum_mul,rows,one_mul]
  ring

theorem peakSupport (q : I → I → ℝ) (x : I → ℝ) (k m : ℕ)
    (hk : k ≠ 0) (hm : m ≠ 0)
    (p : ∀ i j, 0 ≤ q i j) (s : ∀ i j, q i j = q j i)
    (rows : ∀ i, ∑ j, q i j = 1) (hx : ∀ i, 0 ≤ x i)
    (peak : (∑ i, x i^k*x i^m) ≤ ∑ i, ∑ j, q i j * (x i^k*x j^m)) :
    ∀ i j, q i j ≠ 0 → x i = x j := by
  let f (i j : I) := q i j*((x i^k-x j^k)*(x i^m-x j^m))
  have nn (i j : I) : 0 ≤ f i j := by
    by_cases e : x i = x j
    · simp [f,e]
    exact mul_nonneg (p i j) (strictPair (hx i) (hx j) e hk hm).le
  have z : ∑ i, ∑ j, f i j ≤ 0 := by
    unfold f
    rw [lossIdentity q (fun i => x i^k) (fun i => x i^m) s rows]
    linarith
  intro i j h
  by_contra e
  have a : 0 < f i j := mul_pos (lt_of_le_of_ne (p i j) (Ne.symm h))
    (strictPair (hx i) (hx j) e hk hm)
  have b := single_le_sum (f:=f i) (fun j _ => nn i j) (mem_univ j)
  have c := single_le_sum (f:=fun i => ∑ j, f i j)
    (fun i _ => sum_nonneg fun j _ => nn i j) (mem_univ i)
  exact (not_lt_of_ge z) ((a.trans_le b).trans_le c)

theorem farConnected {E : Type} (far : E → E → Prop)
    (common : ∀ x y, ∃ z, far x z ∧ far y z)
    (bit : E → Bool) (rigid : ∀ x y, far x y → bit x = bit y) :
    ∀ x y, bit x = bit y := by
  intro x y
  obtain ⟨z,h,k⟩ := common x y
  exact (rigid x z h).trans (rigid y z k).symm

theorem enough (r : ℕ) (h : 5 ≤ r) : 4*r-2 < 2^(r-1) ∨ r=5 := by
  induction r, h using Nat.le_induction with
  | base => right; rfl
  | succ r hr ih =>
    left
    by_cases e : r=5
    · subst r; decide
    rw [show r+1-1 = r-1+1 by omega,pow_succ]
    omega

theorem averageBudget (f : I → ℝ) (s : Finset I) (t : ℝ)
    (pos : ∀ i, 0 ≤ f i) (high : ∀ i ∈ s, t ≤ f i) :
    (s.card:ℝ)*t ≤ ∑ i, f i := by
  have h := sum_le_sum (s:=s) fun i hi => high i hi
  rw [sum_const,nsmul_eq_mul] at h
  exact h.trans (sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun i _ _ => pos i))

omit [Fintype I] in
theorem profile {G : Type} [AddGroup G] (p : G → ℝ) (peak : ∀ x, p x = p 0 → x=0)
    (read : G → I) (dec : ∃ f : {y // ∃ x, read x = y} → G → ℝ,
      ∀ x, f ⟨read x,x,rfl⟩ = fun y => p (x-y)) :
    Function.Injective read := by
  have h := (Obelisk.recovery_iff_constant_on_fibres read (fun x y => p (x-y))).mp dec
  intro a b hab
  have z := congrFun (h a b hab) b
  rw [sub_self] at z
  exact sub_eq_zero.mp (peak _ z)

theorem commonCount (r : ℕ) (hr : 5 ≤ r) :
    2*(2*r^2-3*r+2) < 2^(r-1)*r := by
  by_cases e : r=5
  · subst r; decide
  have t := enough r hr
  have a : 4*r-2 < 2^(r-1) := t.resolve_right e
  have b := Nat.mul_lt_mul_of_pos_right a (show 0<r by omega)
  rw [Nat.sub_mul] at b
  have c : 3*r ≤ 2*r^2 := by nlinarith
  rw [Nat.mul_add,Nat.mul_sub]
  nlinarith [Nat.sub_add_cancel (show 2*(3*r) ≤ 2*(2*r^2) by omega),
    Nat.sub_add_cancel (show 2*r ≤ 4*r*r by nlinarith)]

theorem exactBlock (ampl : I → ℝ) (scale : ℝ)
    (norm : ∑ i, ampl i ^ 2 = 1) :
    ∑ i, (scale * ampl i)^2 = scale^2 := by
  simp_rw [mul_pow, ← mul_sum, norm, mul_one]

theorem scaledBudget {a b e u v : ℝ}
    (err : |a-b| ≤ e) (non : 0 ≤ a) (lo : u ≤ b-e) (hi : b+e ≤ v)
    (nn : 0 ≤ u) : u^2 ≤ a^2 ∧ a^2 ≤ v^2 := by
  obtain ⟨x,y⟩ := abs_le.mp err
  exact ⟨pow_le_pow_left₀ nn (by linarith) _, pow_le_pow_left₀ non (by linarith) _⟩

end Conditional
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms Conditional.jordanBound
#print axioms Conditional.totalBound
#print axioms Conditional.strictPair
#print axioms Conditional.lossIdentity
#print axioms Conditional.peakSupport
#print axioms Conditional.farConnected
#print axioms Conditional.enough
#print axioms Conditional.averageBudget
#print axioms Conditional.profile

#print axioms Conditional.commonCount
#print axioms Conditional.exactBlock
#print axioms Conditional.scaledBudget

namespace Conditional
open Finset
variable {I : Type} [Fintype I]

theorem exchange (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) (a b : ℕ) :
    x^a*y^b + y^a*x^b ≤ x^(a+b) + y^(a+b) := by
  rw [pow_add,pow_add]
  rcases le_total x y with l|l
  · nlinarith [mul_nonneg (sub_nonneg.mpr (pow_le_pow_left₀ hx l a))
      (sub_nonneg.mpr (pow_le_pow_left₀ hx l b))]
  · nlinarith [mul_nonneg (sub_nonneg.mpr (pow_le_pow_left₀ hy l a))
      (sub_nonneg.mpr (pow_le_pow_left₀ hy l b))]

theorem twoSided (q : I → I → ℝ) (x : I → ℝ) (a b s : ℕ) (C : ℝ)
    (pos : ∀ i j, 0 ≤ q i j) (symm : ∀ i j, q i j = q j i)
    (hx : ∀ i, 0 ≤ x i) (cost : ∀ i, ∑ j, q i j * x j^s ≤ C) :
    (∑ i, ∑ j, q i j * (x i^(s+a)*x j^(s+b))) ≤
    C * ∑ i, x i^(s+(a+b)) := by
  let f (i j : I) := q i j * (x i^(s+a)*x j^(s+b))
  let g (i j : I) := (q i j * x j^s) * x i^(s+(a+b))
  have h (i j : I) : f i j + f j i ≤ g i j + g j i := by
    have t := mul_le_mul_of_nonneg_left (exchange _ _ (hx i) (hx j) a b)
      (show 0 ≤ q i j*x i^s*x j^s from mul_nonneg (mul_nonneg (pos i j) (pow_nonneg (hx i) s)) (pow_nonneg (hx j) s))
    unfold f g
    rw [symm j i]
    simp only [pow_add] at t ⊢
    linarith
  have z := sum_le_sum (s:=univ) fun i _ => sum_le_sum (s:=univ) fun j _ => h i j
  simp only [sum_add_distrib] at z
  rw [sum_comm (f:=fun i j => f j i),sum_comm (f:=fun i j => g j i)] at z
  have bnd : (∑ i, ∑ j, g i j) ≤ C * ∑ i, x i^(s+(a+b)) := by
    rw [mul_sum]
    apply sum_le_sum
    intro i _
    unfold g
    rw [← sum_mul]
    exact mul_le_mul_of_nonneg_right (cost _) (pow_nonneg (hx _) _)
  change (∑ i, ∑ j, f i j) ≤ _
  linarith

theorem fourierCut (q χ : I → ℝ) (pos : ∀ i, 0 ≤ q i)
    (unit : ∀ i, |χ i| ≤ 1) : |∑ i, χ i * q i| ≤ ∑ i, q i := by
  apply (abs_sum_le_sum_abs _ _).trans
  apply sum_le_sum
  intro i _
  rw [abs_mul,abs_of_nonneg (pos i)]
  exact mul_le_of_le_one_left (pos i) (unit i)
end Conditional
#print axioms Conditional.exchange
#print axioms Conditional.twoSided
#print axioms Conditional.fourierCut

namespace Conditional

theorem persist (w : ℕ → ℝ) (h0 : w 0 = 1) (p : ∀ j, 0 < w j)
    (cv : ∀ j, (w (j+1))^2 ≤ w j * w (j+2)) (c : ℝ) (hc : 0 ≤ c)
    (first : c ≤ w 1) (m : ℕ) : c^m ≤ w m := by
  have step (j : ℕ) : c * w j ≤ w (j+1) := by
    induction j with
    | zero => simpa [h0] using first
    | succ j ih =>
      apply le_of_mul_le_mul_left _ (p j)
      calc
        w j * (c * w (j+1)) = (c * w j) * w (j+1) := by ring
        _ ≤ w (j+1) * w (j+1) := mul_le_mul_of_nonneg_right ih (p _).le
        _ ≤ w j * w (j+2) := by simpa only [sq] using cv j
  induction m with
  | zero => simp [h0]
  | succ m ih =>
    rw [pow_succ']
    exact (mul_le_mul_of_nonneg_left ih hc).trans (step m)

theorem switched (w : ℕ → ℝ) (h0 : w 0 = 1) (p : ∀ j, 0 < w j)
    (cv : ∀ j, (w (j+1))^2 ≤ w j * w (j+2))
    (base loss v : ℝ) (hv : v^2 = w 1) (h : base - loss ≤ v)
    (m : ℕ) : (max 0 (base-loss))^(2*m) ≤ w m := by
  rw [pow_mul]
  apply persist w h0 p cv _ (sq_nonneg _)
  rcases le_total (base-loss) 0 with z|z
  · rw [max_eq_left z,zero_pow (by decide : 2 ≠ 0)]
    exact (p _).le
  rw [max_eq_right z,← hv]
  exact pow_le_pow_left₀ z h _
end Conditional
#print axioms Conditional.persist
#print axioms Conditional.switched
