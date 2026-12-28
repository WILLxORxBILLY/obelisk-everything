import Obelisk
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
open Finset
noncomputable section
namespace Gap
variable {I J : Type} [Fintype I] [Fintype J]

theorem split (H : ℝ) (bit block : I → ℝ) :
    H - ∑ i, (bit i - block i) = (H - ∑ i, bit i) + ∑ i, block i := by
  rw [sum_sub_distrib]
  ring

theorem obstruction (H S : ℝ) (bit block : I → ℝ)
    (chain : ∑ i, (bit i - block i) ≤ H - S) :
    S ≤ (H - ∑ i, bit i) + ∑ i, block i := by
  rw [← split]
  linarith

omit [Fintype I] in
theorem localRecord (p : J → ℝ) (u : J → I → ℝ) (i : I)
    (a : ℝ) (marg : ∑ j, p j * u j i = a) (x : ℝ) :
    ∑ j, p j * (u j i * x) = a*x := by
  simp_rw [← mul_assoc]
  rw [← sum_mul,marg]

/-- A Hilbert-space Gram matrix may be used as g. Only pairwise
uncorrelated centered signs enter the second moment. -/
theorem gram (p : J → ℝ) (u : J → I → ℝ) (g : I → I → ℝ)
    [DecidableEq I] (v : ℝ)
    (mom : ∀ i h, ∑ j, p j * (u j i * u j h) = if h = i then v else 0) :
    (∑ j, p j * ∑ i, ∑ h, (u j i * u j h) * g i h) =
      v * ∑ i, g i i := by
  simp only [mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro i _
  rw [sum_comm]
  have w (h : I) : (∑ j, p j * (u j i * u j h * g i h)) =
      (if h = i then v else 0) * g i h := by
    rw [← mom, sum_mul]
    simp only [mul_assoc]
  simp_rw [w]
  simp

theorem concentration (p loss residual : I → ℝ)
    (h : ∀ i, 0 ≤ p i) (a : ℝ)
    (test : ∀ i, a * loss i ≤ residual i)
    (cap : ℝ) (avg : ∑ i, p i * residual i ≤ cap) :
    a * ∑ i, p i * loss i ≤ cap := by
  rw [mul_sum]
  refine le_trans (sum_le_sum ?_) avg
  intro i _
  rw [mul_left_comm]
  exact mul_le_mul_of_nonneg_left (test i) (h i)

theorem residualBound (p row : I → ℝ) (v t : ℝ)
    (hp : ∀ i, 0 ≤ p i) (hv : 0 ≤ v)
    (b : ∀ i, row i ≤ t) (mass : ∑ i, p i = 1) :
    v * ∑ i, p i * row i ≤ v*t := by
  have w := sum_le_sum (s:=univ) fun i _ => mul_le_mul_of_nonneg_left (b i) (hp i)
  rw [← sum_mul,mass,one_mul] at w
  exact mul_le_mul_of_nonneg_left w hv

theorem shell (a b p : ℝ) (h : 0 ≤ p)
    (out : b ≤ 1-3*p ∨ 1-p ≤ b) (c : a = 1-2*p) :
    p^2 ≤ (b-a)^2 := by
  rcases out with l | l
  · have j : p ≤ a-b := by linarith
    nlinarith [pow_le_pow_left₀ h j 2]
  · have j : p ≤ b-a := by linarith
    exact pow_le_pow_left₀ h j 2

theorem sourceBound (a b t : ℝ) (ha : 0 < a)
    (_hb : 0 < b) (hta : a ≤ b) (ht : 0 ≤ t) :
    -t*Real.log b ≤ -t*Real.log a :=
  mul_le_mul_of_nonpos_left (Real.log_le_log ha hta) (by linarith)

theorem logRank (p : I → ℝ) (hp : ∀ i, 0 < p i)
    (hs : ∑ i, p i = 1) (a : ℝ) (ha : 0 < a)
    (n : (Fintype.card I:ℝ) ≤ a) :
    ∑ i, -(p i * Real.log (p i)) ≤ Real.log a := by
  have b (i : I) : -(p i * Real.log (p i)) ≤
      a⁻¹ - p i + p i * Real.log a := by
    have t := mul_le_mul_of_nonneg_left
      (Real.log_le_sub_one_of_pos (div_pos (inv_pos.mpr ha) (hp i))) (hp i).le
    rw [Real.log_div (inv_pos.mpr ha).ne' (hp i).ne', Real.log_inv,
        mul_sub (p i) (_ / _), mul_div_cancel₀ _ (hp i).ne'] at t
    linarith
  have k := sum_le_sum (s:=univ) fun i _ => b i
  rw [sum_add_distrib,sum_sub_distrib,sum_const,card_univ,nsmul_eq_mul,
    ← sum_mul,hs,one_mul] at k
  have t := mul_le_mul_of_nonneg_right n (inv_pos.mpr ha).le
  rw [mul_inv_cancel₀ ha.ne'] at t
  linarith

theorem ambiguity {g s t e : ℝ} (record : s ≤ g) (large : e ≤ s)
    (small : t ≤ e/2) : e/2 ≤ g-t := by linarith

theorem perturb {h k a b x y : ℝ} (hx : h-k ≤ x)
    (hy : b-a ≤ y) : (h-a)-(k-b) ≤ x+y := by linarith

theorem entropyHalf {a b t : ℝ} (h : t ≤ a+b) : t/2 ≤ a ∨ t/2 ≤ b := by
  by_cases w : t/2 ≤ a
  · exact Or.inl w
  · exact Or.inr (by linarith)
theorem repair {X Y : Type} (f : X → Y) (x y : X) (s : X → Bool)
    (same : f x = f y) (diff : s x ≠ s y) :
    (¬ ∃ g : {v // ∃ z, f z = v} → Bool, ∀ z, g ⟨f z,z,rfl⟩ = s z) ∧
    (∃ g : {v // ∃ z, (f z,s z) = v} → Bool, ∀ z, g ⟨(f z,s z),z,rfl⟩ = s z) := by
  constructor
  · intro h
    exact diff ((Obelisk.recovery_iff_constant_on_fibres f s).mp h x y same)
  · exact ⟨fun z => z.val.2, fun _ => rfl⟩


theorem collisionGap {H b s M h v : ℝ} (chain : b ≤ H)
    (hh : 0 ≤ h)
    (small : M*v*h ≤ H/2)
    (variance : H/2 ≤ b → M*v ≤ s) (q : ℝ) (mix : s*h ≤ q) (hq : 0 ≤ q) :
    M*v*h ≤ H-b+q := by
  by_cases u : H/2 ≤ b
  · linarith [mul_le_mul_of_nonneg_right (variance u) hh]
  · linarith

theorem blockDet {x y p z : ℝ} (h : z^2 ≤ x*y) :
    4*p*(1-p)*x*y ≤ x*y - ((1-2*p)*z)^2 := by
  nlinarith [mul_nonneg (sq_nonneg (1-2*p)) (sub_nonneg.mpr h)]

theorem phaseMean {x y p : ℝ} :
    (1-p)*(x*y) + p*((-x)*y) = (1-2*p)*(x*y) := by ring

theorem phaseVariance {p : ℝ} :
    (1-p)*(1-(1-2*p))^2+p*(-1-(1-2*p))^2 = 4*p*(1-p) := by ring

theorem rankCharge {n t : ℕ} (h : t ≤ n) :
    (2:ℕ)^t ≤ 2^n := Nat.pow_le_pow_right (by decide) h


/-- A fractional cover conserves any additive sequence of charges. -/
theorem cover (w : J → ℝ) (a : J → I → ℝ) (d : I → ℝ)
    (unit : ∀ i, ∑ j, w j * a j i = 1) :
    ∑ j, w j * (∑ i, a j i * d i) = ∑ i, d i := by
  simp only [mul_sum]
  rw [sum_comm]
  apply sum_congr rfl
  intro i _
  simp_rw [← mul_assoc, ← sum_mul, unit, one_mul]

theorem sandwich (w : J → ℝ) (a : J → I → ℝ)
    (d f : I → ℝ) (b : J → ℝ) (H : ℝ) (pos : ∀ j, 0 ≤ w j)
    (unit : ∀ i, ∑ j, w j * a j i = 1)
    (lo : ∀ j, ∑ i, a j i * d i ≤ b j)
    (hi : ∀ j, b j ≤ ∑ i, a j i * f i) :
    H - ∑ i, f i ≤ H - ∑ j, w j * b j ∧
    H - ∑ j, w j * b j ≤ H - ∑ i, d i := by
  have u := sum_le_sum (s:=univ) fun j _ => mul_le_mul_of_nonneg_left (lo j) (pos j)
  have v := sum_le_sum (s:=univ) fun j _ => mul_le_mul_of_nonneg_left (hi j) (pos j)
  rw [cover w a d unit] at u
  rw [cover w a f unit] at v
  constructor <;> linarith

theorem starOrder {x y s t H : ℝ} (gap : 0.012 ≤ (16/5:ℝ)*(x-y))
    (upper : y ≥ t-0.001231) (lower : x ≤ s+0.001231) :
    0.004 < (H - 16/5*(H-s)) - (H - 16/5*(H-t)) := by linarith

theorem sparseTail (p q f poly err : I → ℝ) (hp : ∀ i, 0 ≤ p i)
    (hq : ∀ i, 0 ≤ q i) (polyEq : ∑ i, p i * poly i = ∑ i, q i * poly i)
    (tailEq : ∑ i, p i * err i = ∑ i, q i * err i)
    (bound : ∀ i, |f i - poly i| ≤ err i) :
    (∑ i, p i * f i) - (∑ i, q i * f i) ≤ 2 * ∑ i, p i * err i := by
  have u := sum_le_sum (s:=univ) fun i _ =>
    mul_le_mul_of_nonneg_left (abs_le.mp (bound i)).2 (hp i)
  have v := sum_le_sum (s:=univ) fun i _ =>
    mul_le_mul_of_nonneg_left (abs_le.mp (bound i)).1 (hq i)
  simp only [mul_sub, mul_neg, sum_sub_distrib, sum_neg_distrib] at u v
  linarith

theorem invertibleTest {a b : ℝ} (ha : 0 ≤ a) (hb : b < 1) (test : a ≤ b*a) :
    a = 0 := by nlinarith

theorem slice {n r t e : ℝ} (hn : 0 < n)
    (mass : e ≤ n*r) (cap : r ≤ t) : e ≤ n*t :=
  mass.trans (mul_le_mul_of_nonneg_left cap hn.le)


theorem tangentLoss {x d : ℝ} (hx : 0 < x) (u : x ≤ 1)
    (w : 1-x ≤ d) (hd : d < 1) : x-1-Real.log x ≤ d^2 / (1-d) := by
  have h := Real.log_le_sub_one_of_pos (inv_pos.mpr hx)
  rw [Real.log_inv] at h
  have f : x-1-Real.log x ≤ (1-x)^2/x := by
    rw [le_div_iff₀ hx]
    nlinarith [mul_le_mul_of_nonneg_right h hx.le, inv_mul_cancel₀ hx.ne']
  refine f.trans ?_
  rw [div_le_div_iff₀ hx (by linarith : 0 < 1-d)]
  exact mul_le_mul (pow_le_pow_left₀ (sub_nonneg.mpr u) w 2)
    (by linarith) (by linarith) (sq_nonneg _)

theorem exponentialMajorant {x d : ℝ} (k : ℕ) (u : x ≤ 1) (hd : d < 1) :
    Real.exp ((2*(k:ℝ))*(x-1)) ≤
      Real.exp (2*k*(d^2/(1-d)))*(max x 0)^(2*k) + Real.exp (-(2*(k:ℝ))*d) := by
  by_cases w : 1-x ≤ d
  · have hx : 0 < x := by linarith
    have b := mul_le_mul_of_nonneg_left (tangentLoss hx u w hd)
      (show 0 ≤ 2*(k:ℝ) by positivity)
    have j : (2*(k:ℝ))*(x-1) ≤ 2*k*(d^2/(1-d))+((2*k:ℕ):ℝ)*Real.log x := by
      push_cast
      linarith
    have h := Real.exp_le_exp.mpr j
    rw [Real.exp_add,Real.exp_nat_mul,Real.exp_log hx] at h
    rw [max_eq_left hx.le]
    exact h.trans (le_add_of_nonneg_right (Real.exp_pos _).le)
  · have j : (2*(k:ℝ))*(x-1) ≤ -(2*(k:ℝ))*d := by
      nlinarith [mul_nonneg (Nat.cast_nonneg (α:=ℝ) k) (sub_nonneg.mpr (le_of_not_ge w))]
    exact (Real.exp_le_exp.mpr j).trans
      (le_add_of_nonneg_left (mul_nonneg (Real.exp_pos _).le (pow_nonneg (le_max_right _ _) _)))

theorem spectralSum (x : I → ℝ) (k : ℕ) (u : ∀ i, x i ≤ 1)
    {d : ℝ} (hd : d < 1) :
    (∑ i, Real.exp ((2*(k:ℝ))*(x i-1))) ≤
    Real.exp (2*k*(d^2/(1-d)))*(∑ i, (max (x i) 0)^(2*k)) +
    (Fintype.card I:ℝ)*Real.exp (-(2*(k:ℝ))*d) := by
  have h := sum_le_sum (s:=univ) fun i _ => exponentialMajorant k (u i) hd
  rwa [sum_add_distrib, ← mul_sum, sum_const, card_univ, nsmul_eq_mul] at h

theorem completion {S W P E F K A T : ℝ} (hK : 0 ≤ K)
    (energy : E ≤ F) (pressure : P ≤ W+A)
    (variational : T ≤ P + K*(1-F)) (exact : W + K*(1-E) ≤ S) :
    T ≤ S+A := by
  linarith [mul_le_mul_of_nonneg_left energy hK]

theorem momentTail {p a b : ℝ} (ha : 0 < a) (hb : 0 ≤ b)
    (half : b ≤ a/2) (n : ℕ) (mass : p*a^n ≤ b^n) : p ≤ (1/2:ℝ)^n := by
  apply le_of_mul_le_mul_right _ (pow_pos ha n)
  rw [← mul_pow,one_div,inv_mul_eq_div]
  exact mass.trans (pow_le_pow_left₀ hb half n)

end Gap
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.BinarySign.compiled_action
#print axioms Gap.split
#print axioms Gap.obstruction
#print axioms Gap.localRecord
#print axioms Gap.gram
#print axioms Gap.concentration
#print axioms Gap.residualBound
#print axioms Gap.shell
#print axioms Gap.sourceBound
#print axioms Gap.logRank
#print axioms Gap.ambiguity
#print axioms Gap.perturb
#print axioms Gap.entropyHalf
#print axioms Gap.repair
#print axioms Gap.collisionGap
#print axioms Gap.blockDet
#print axioms Gap.phaseMean
#print axioms Gap.phaseVariance
#print axioms Gap.rankCharge
#print axioms Gap.cover
#print axioms Gap.sandwich
#print axioms Gap.starOrder
#print axioms Gap.sparseTail
#print axioms Gap.invertibleTest
#print axioms Gap.slice
#print axioms Gap.tangentLoss
#print axioms Gap.exponentialMajorant
#print axioms Gap.spectralSum
#print axioms Gap.completion
#print axioms Gap.momentTail
